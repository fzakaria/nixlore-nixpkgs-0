From: "kleinbem" <martin.kleinberger@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] amp-acp: init at 0.13.0
Date: Sat, 07 Nov 2026 14:02:21 +0000
Message-ID: <584499.patch.d963ea62f682@nixpkgs.nixlore.dev>
In-Reply-To: <584499@nixpkgs.nixlore.dev>
References: <584499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584499/commits/d963ea62f68241a0f109d695638bd6a4c5e9803c
X-GitHub-Login: kleinbem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5, claude-fable-5-2)
---
 pkgs/by-name/am/amp-acp/package.nix | 63 +++++++++++++++++++++++++++++
 1 file changed, 63 insertions(+)
 create mode 100644 pkgs/by-name/am/amp-acp/package.nix

diff --git a/pkgs/by-name/am/amp-acp/package.nix b/pkgs/by-name/am/amp-acp/package.nix
new file mode 100644
index 000000000000..2375b64850ed
--- /dev/null
+++ b/pkgs/by-name/am/amp-acp/package.nix
@@ -0,0 +1,63 @@
+{
+  lib,
+  buildNpmPackage,
+  fetchFromGitHub,
+  bun,
+  amp-cli,
+  nix-update-script,
+}:
+
+buildNpmPackage (finalAttrs: {
+  pname = "amp-acp";
+  version = "0.13.0";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "tao12345666333";
+    repo = "amp-acp";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-PgfLIXd8SYjiCd7EjlfhUaD+gg+K8s5p3/CU7BfX8gU=";
+  };
+
+  npmDepsHash = "sha256-HACKPGNJp2L9UiPuGteFmR8YhTJGqSLZ/zWEFnpNX8k=";
+
+  # `npm run build` bundles with bun
+  nativeBuildInputs = [ bun ];
+
+  # @ampcode/cli's install script copies its prebuilt Amp binary into place; amp-cli is used
+  # instead.
+  npmRebuildFlags = [ "--ignore-scripts" ];
+
+  doCheck = true;
+  checkPhase = ''
+    runHook preCheck
+    bun test src/
+    runHook postCheck
+  '';
+
+  postInstall = ''
+    # The prebuilt Amp CLI packages that @ampcode/sdk depends on
+    rm -r $out/lib/node_modules/amp-acp/node_modules/{@ampcode/cli*,.bin/amp}
+
+    wrapProgram $out/bin/amp-acp \
+      --set-default AMP_CLI_PATH ${lib.getExe amp-cli}
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Agent Client Protocol adapter for the Amp coding agent";
+    homepage = "https://github.com/tao12345666333/amp-acp";
+    changelog = "https://github.com/tao12345666333/amp-acp/releases/tag/${finalAttrs.src.tag}";
+    license = with lib.licenses; [
+      asl20
+      # @ampcode/sdk, bundled into the program
+      unfree
+    ];
+    maintainers = [ lib.maintainers.kleinbem ];
+    mainProgram = "amp-acp";
+    inherit (amp-cli.meta) platforms;
+  };
+})
