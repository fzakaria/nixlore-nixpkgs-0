From: "Tyce Herrman" <Tyce.Herrman@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stylelint-language-server: init at 1.1.1
Date: Mon, 24 Aug 2026 18:32:59 +0000
Message-ID: <556149.patch.69511225e47b@nixpkgs.nixlore.dev>
In-Reply-To: <556149@nixpkgs.nixlore.dev>
References: <556149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556149/commits/69511225e47bb60d9166b5aed9fd6504288ce233
X-GitHub-Login: TyceHerrman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenAI Codex (GPT-5)
---
 .../st/stylelint-language-server/package.nix  | 87 +++++++++++++++++++
 1 file changed, 87 insertions(+)
 create mode 100644 pkgs/by-name/st/stylelint-language-server/package.nix

diff --git a/pkgs/by-name/st/stylelint-language-server/package.nix b/pkgs/by-name/st/stylelint-language-server/package.nix
new file mode 100644
index 000000000000..41300e21dee2
--- /dev/null
+++ b/pkgs/by-name/st/stylelint-language-server/package.nix
@@ -0,0 +1,87 @@
+{
+  buildNpmPackage,
+  fetchFromGitHub,
+  lib,
+  makeWrapper,
+  nix-update-script,
+  nodejs,
+  runCommand,
+  stylelint-language-server,
+}:
+
+buildNpmPackage (finalAttrs: {
+  pname = "stylelint-language-server";
+  version = "1.1.1";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "stylelint";
+    repo = "vscode-stylelint";
+    tag = "@stylelint/language-server@${finalAttrs.version}";
+    hash = "sha256-QRFc//mG7e0G7A7ZmwQzakU7RvegTPaJ6pGzvan2mwQ=";
+  };
+
+  npmWorkspace = "packages/language-server";
+  npmDepsFetcherVersion = 2;
+  npmDepsHash = "sha256-+h7+c4zrS3UlssAYvcovkHEsyfJsBXruZFAEDv1Xro0=";
+
+  npmInstallFlags = [
+    "--workspace=packages/language-server"
+    "--include-workspace-root=false"
+  ];
+
+  npmPruneFlags = [
+    "--workspace=packages/language-server"
+    "--include-workspace-root=false"
+  ];
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  installPhase = ''
+    runHook preInstall
+
+    npm prune --omit=dev --workspace=packages/language-server --include-workspace-root=false
+
+    mkdir -p $out/bin $out/lib/stylelint-language-server/packages
+    cp -r node_modules $out/lib/stylelint-language-server
+    cp -r packages/language-server $out/lib/stylelint-language-server/packages
+
+    makeWrapper ${nodejs}/bin/node $out/bin/stylelint-language-server \
+      --add-flags "$out/lib/stylelint-language-server/packages/language-server/bin/stylelint-language-server.mjs"
+
+    runHook postInstall
+  '';
+
+  passthru = {
+    updateScript = nix-update-script {
+      extraArgs = [
+        "--use-github-releases"
+        "--version-regex"
+        "@stylelint/language-server@(.*)"
+      ];
+    };
+
+    tests.smoke = runCommand "stylelint-language-server-smoke-test" { } ''
+      INIT_REQUEST='{"jsonrpc":"2.0","id":1,"method":"initialize","params":{"processId":null,"rootUri":"file:///tmp","workspaceFolders":[{"uri":"file:///tmp","name":"test"}],"capabilities":{}}}'
+      CONTENT_LENGTH=''${#INIT_REQUEST}
+
+      RESPONSE=$(
+        {
+          printf "Content-Length: %d\\r\\n\\r\\n%s" "$CONTENT_LENGTH" "$INIT_REQUEST"
+          sleep 1
+        } | timeout 3 ${lib.getExe stylelint-language-server} --stdio 2>&1 | head -c 1000
+      ) || true
+
+      echo "$RESPONSE" | grep -q '"capabilities"'
+      touch $out
+    '';
+  };
+
+  meta = {
+    description = "Official Stylelint language server";
+    homepage = "https://github.com/stylelint/vscode-stylelint";
+    license = lib.licenses.mit;
+    mainProgram = "stylelint-language-server";
+    maintainers = with lib.maintainers; [ tyceherrman ];
+  };
+})
