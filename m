From: "ZHAO Jin-Xiang" <xiaoxiangmoe@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-extensions.vscode-icons-team.vscode-icons: build from source at 12.14.0
Date: Sat, 04 Oct 2025 13:43:06 +0000
Message-ID: <448539.patch.c05ecfd6f031@nixpkgs.nixlore.dev>
In-Reply-To: <448539@nixpkgs.nixlore.dev>
References: <448539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448539/commits/c05ecfd6f0317d20a969fcd3bd0ee41eea8087b0
X-GitHub-Login: xiaoxiangmoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/vscode/extensions/default.nix     | 16 +---
 .../default.nix                               | 81 +++++++++++++++++++
 2 files changed, 82 insertions(+), 15 deletions(-)
 create mode 100644 pkgs/applications/editors/vscode/extensions/vscode-icons-team.vscode-icons/default.nix

diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
index cf9385c81345..2d4d22c05fc3 100644
--- a/pkgs/applications/editors/vscode/extensions/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/default.nix
@@ -5104,21 +5104,7 @@ let
         };
       };
 
-      vscode-icons-team.vscode-icons = buildVscodeMarketplaceExtension {
-        mktplcRef = {
-          name = "vscode-icons";
-          publisher = "vscode-icons-team";
-          version = "12.14.0";
-          hash = "sha256-ZoyH5jWbLURTfRApgJT0/c/ZbgGzt/Yn4WmUVO9HPSk=";
-        };
-        meta = {
-          description = "Bring real icons to your Visual Studio Code";
-          downloadPage = "https://marketplace.visualstudio.com/items?itemName=vscode-icons-team.vscode-icons";
-          homepage = "https://github.com/vscode-icons/vscode-icons";
-          license = lib.licenses.mit;
-          maintainers = [ lib.maintainers.bastaynav ];
-        };
-      };
+      vscode-icons-team.vscode-icons = callPackage ./vscode-icons-team.vscode-icons { };
 
       vscodevim.vim = buildVscodeMarketplaceExtension {
         mktplcRef = {
diff --git a/pkgs/applications/editors/vscode/extensions/vscode-icons-team.vscode-icons/default.nix b/pkgs/applications/editors/vscode/extensions/vscode-icons-team.vscode-icons/default.nix
new file mode 100644
index 000000000000..c03eb816f3bb
--- /dev/null
+++ b/pkgs/applications/editors/vscode/extensions/vscode-icons-team.vscode-icons/default.nix
@@ -0,0 +1,81 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitHub,
+  fetchNpmDeps,
+  nodejs,
+  npmHooks,
+  vsce,
+  vscode-utils,
+  nix-update-script,
+}:
+
+let
+  vsix = stdenvNoCC.mkDerivation (finalAttrs: {
+    name = "vscode-icons-${finalAttrs.version}.zip";
+    pname = "vscode-icons-vsix";
+    version = "12.14.0";
+
+    src = fetchFromGitHub {
+      owner = "vscode-icons";
+      repo = "vscode-icons";
+      tag = "v${finalAttrs.version}";
+      hash = "sha256-uxGKgqAllwW3MG89mvZ/M6So+vtpHVUDLCnVHKYfMOA=";
+    };
+
+    npmDeps = fetchNpmDeps {
+      name = "${finalAttrs.pname}-npm-deps";
+      inherit (finalAttrs) src;
+      hash = "sha256-QLla/7hBIi7REhix+cXscdDHy+wzVXItQypeU+NUHQo=";
+    };
+
+    nativeBuildInputs = [
+      nodejs
+      npmHooks.npmConfigHook
+      vsce
+    ];
+
+    env.PLAYWRIGHT_SKIP_BROWSER_DOWNLOAD = "true";
+
+    buildPhase = ''
+      runHook preBuild
+      vsce package
+      runHook postBuild
+    '';
+
+    installPhase = ''
+      runHook preInstall
+      cp ./vscode-icons-$version.vsix $out
+      runHook postInstall
+    '';
+  });
+in
+vscode-utils.buildVscodeExtension (finalAttrs: {
+  pname = "vscode-icons";
+  inherit (finalAttrs.src) version;
+
+  vscodeExtPublisher = "vscode-icons-team";
+  vscodeExtName = "vscode-icons";
+  vscodeExtUniqueId = "${finalAttrs.vscodeExtPublisher}.${finalAttrs.vscodeExtName}";
+
+  src = vsix;
+
+  passthru = {
+    vsix = finalAttrs.src;
+    updateScript = nix-update-script {
+      attrPath = "vscode-extensions.kilocode.kilo-kode.vsix";
+    };
+  };
+
+  meta = {
+    description = "Bring real icons to your Visual Studio Code";
+    downloadPage = "https://marketplace.visualstudio.com/items?itemName=vscode-icons-team.vscode-icons";
+    homepage = "https://github.com/vscode-icons/vscode-icons";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      bastaynav
+      xiaoxiangmoe
+    ];
+    sourceProvenance = with lib.sourceTypes; [ fromSource ];
+  };
+})
