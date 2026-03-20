From: =?utf-8?q?Cl=C3=A9ment?= <git@drawbu.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-extensions.kilocode.kilo-code: 4.124.0 -> 7.0.51
Date: Fri, 20 Mar 2026 00:21:38 +0000
Message-ID: <501472.patch.966e2f9a676a@nixpkgs.nixlore.dev>
In-Reply-To: <501472@nixpkgs.nixlore.dev>
References: <501472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501472/commits/966e2f9a676a6d319bc022d70adbfd78e85e4986
X-GitHub-Login: drawbu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../extensions/kilocode.kilo-code/default.nix | 79 +++----------------
 1 file changed, 12 insertions(+), 67 deletions(-)

diff --git a/pkgs/applications/editors/vscode/extensions/kilocode.kilo-code/default.nix b/pkgs/applications/editors/vscode/extensions/kilocode.kilo-code/default.nix
index 372aefec9046..10f8f49aa1a9 100644
--- a/pkgs/applications/editors/vscode/extensions/kilocode.kilo-code/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/kilocode.kilo-code/default.nix
@@ -1,80 +1,25 @@
 {
   lib,
-  stdenvNoCC,
-  fetchFromGitHub,
-  pnpm,
-  fetchPnpmDeps,
-  pnpmConfigHook,
-  nodejs,
   vscode-utils,
-  nix-update-script,
+  vscode-extension-update-script,
 }:
 
-let
-  vsix = stdenvNoCC.mkDerivation (finalAttrs: {
-    name = "kilo-code-${finalAttrs.version}.vsix";
-    pname = "kilo-code-vsix";
-    version = "4.124.0";
-
-    src = fetchFromGitHub {
-      owner = "Kilo-Org";
-      repo = "kilocode";
-      tag = "v${finalAttrs.version}";
-      hash = "sha256-Dy0dd07pWsSbrO6BX7GEYf7CunXD0itaeIFRv9mQJks=";
-    };
-
-    pnpmDeps = fetchPnpmDeps {
-      inherit (finalAttrs) pname version src;
-      fetcherVersion = 2;
-      hash = "sha256-hxgzmJD+Sl7E+ape1M1/Xl8XLtAhtht3AE45zHFctsQ=";
-    };
-
-    nativeBuildInputs = [
-      nodejs
-      pnpmConfigHook
-      pnpm
-    ];
-
-    buildPhase = ''
-      runHook preBuild
-
-      node --run build
-
-      runHook postBuild
-    '';
-
-    installPhase = ''
-      runHook preInstall
-
-      cp ./bin/kilo-code-$version.vsix $out
-
-      runHook postInstall
-    '';
-  });
-in
-vscode-utils.buildVscodeExtension (finalAttrs: {
-  pname = "kilo-code";
-  inherit (finalAttrs.src) version;
-
-  vscodeExtPublisher = "kilocode";
-  vscodeExtName = "Kilo-Code";
-  vscodeExtUniqueId = "${finalAttrs.vscodeExtPublisher}.${finalAttrs.vscodeExtName}";
-
-  src = vsix;
-
-  passthru = {
-    vsix = finalAttrs.src;
-    updateScript = nix-update-script {
-      attrPath = "vscode-extensions.kilocode.kilo-kode.vsix";
-    };
+vscode-utils.buildVscodeMarketplaceExtension {
+  mktplcRef = {
+    publisher = "kilocode";
+    name = "Kilo-Code";
+    version = "7.0.51";
+    hash = "sha256-1NzwFTFM1gkTcrAVbP6wNctePMAGdy2T9UDn24xhixM=";
   };
 
+  passthru.updateScript = vscode-extension-update-script { };
+
   meta = {
     description = "Open Source AI coding assistant for planning, building, and fixing code";
-    homepage = "https://kilocode.ai";
+    homepage = "https://kilo.ai";
     downloadPage = "https://marketplace.visualstudio.com/items?itemName=kilocode.Kilo-Code";
-    license = lib.licenses.asl20;
+    license = lib.licenses.mit;
     sourceProvenance = with lib.sourceTypes; [ fromSource ];
     maintainers = with lib.maintainers; [ xiaoxiangmoe ];
   };
-})
+}
