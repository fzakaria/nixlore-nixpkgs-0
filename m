From: "Jose Storopoli" <jose@storopoli.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] grok-cli: init at 0.0.29
Date: Sun, 21 Sep 2025 13:46:52 +0000
Message-ID: <444972.patch.63dff054503a@nixpkgs.nixlore.dev>
In-Reply-To: <444972@nixpkgs.nixlore.dev>
References: <444972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444972/commits/63dff054503ab26b767c21f453aa76a4f6a01df9
X-GitHub-Login: storopoli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/grok-cli/package.nix | 90 ++++++++++++++++++++++++++++
 pkgs/by-name/gr/grok-cli/pin.json    |  8 +++
 2 files changed, 98 insertions(+)
 create mode 100644 pkgs/by-name/gr/grok-cli/package.nix
 create mode 100644 pkgs/by-name/gr/grok-cli/pin.json

diff --git a/pkgs/by-name/gr/grok-cli/package.nix b/pkgs/by-name/gr/grok-cli/package.nix
new file mode 100644
index 000000000000..0e98e60dde10
--- /dev/null
+++ b/pkgs/by-name/gr/grok-cli/package.nix
@@ -0,0 +1,90 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  bun,
+  makeBinaryWrapper,
+}:
+
+let
+  pin = lib.importJSON ./pin.json;
+  src = fetchFromGitHub {
+    owner = "superagent-ai";
+    repo = "grok-cli";
+    tag = "@vibe-kit/grok-cli@${pin.version}";
+    hash = pin.srcHash;
+  };
+
+  node_modules = stdenv.mkDerivation {
+    pname = "grok-cli-node_modules";
+    version = pin.version;
+    inherit src;
+
+    impureEnvVars = lib.fetchers.proxyImpureEnvVars ++ [
+      "GIT_PROXY_COMMAND"
+      "SOCKS_SERVER"
+    ];
+    nativeBuildInputs = [ bun ];
+    dontConfigure = true;
+
+    buildPhase = ''
+      bun install --no-progress --frozen-lockfile
+    '';
+
+    installPhase = ''
+      mkdir -p $out/node_modules
+
+      cp -R ./node_modules $out
+    '';
+
+    outputHash = pin."${stdenv.system}";
+    outputHashAlgo = "sha256";
+    outputHashMode = "recursive";
+  };
+in
+stdenv.mkDerivation {
+  pname = "grok-cli";
+  version = pin.version;
+  inherit src;
+
+  nativeBuildInputs = [
+    bun
+    makeBinaryWrapper
+  ];
+
+  dontConfigure = true;
+
+  buildPhase = ''
+    ln -s ${node_modules}/node_modules .
+    bun run build
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/bin
+
+    ln -s ${node_modules}/node_modules $out
+    cp -R ./* $out
+
+    makeBinaryWrapper ${bun}/bin/bun $out/bin/grok \
+      --prefix PATH : ${lib.makeBinPath [ bun ]} \
+      --add-flags "run --prefer-offline --no-install --cwd $out ./dist/index.js"
+
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    description = "An open-source AI agent that brings the power of Grok directly into your terminal.";
+    homepage = "https://github.com/superagent-ai/grok-cli";
+    mainProgram = "grok";
+    maintainers = with maintainers; [ storopoli ];
+    license = with licenses; [ mit ];
+    platforms = [
+      "x86_64-linux"
+      "x86_64-darwin"
+      "aarch64-darwin"
+      "aarch64-linux"
+    ];
+  };
+}
diff --git a/pkgs/by-name/gr/grok-cli/pin.json b/pkgs/by-name/gr/grok-cli/pin.json
new file mode 100644
index 000000000000..ccd595a84846
--- /dev/null
+++ b/pkgs/by-name/gr/grok-cli/pin.json
@@ -0,0 +1,8 @@
+{
+  "version": "0.0.29",
+  "srcHash": "sha256-soPBJuJOwUxctLve1oifsCt1yBXHrM0lNGSPElEcKGg=",
+  "x86_64-linux": "sha256-Xf1wvWE1aG88r7MSU4tYbYB5j3tNy4JTYNjAGnyT5oM=",
+  "x86_64-darwin": "sha256-Xf1wvWE1aG88r7MSU4tYbYB5j3tNy4JTYNjAGnyT5oM=",
+  "aarch64-darwin": "sha256-Xf1wvWE1aG88r7MSU4tYbYB5j3tNy4JTYNjAGnyT5oM=",
+  "aarch64-linux": "sha256-Xf1wvWE1aG88r7MSU4tYbYB5j3tNy4JTYNjAGnyT5oM="
+}
