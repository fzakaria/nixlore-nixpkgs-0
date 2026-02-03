From: "Niklas Koll" <niklas@nkoll.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] angular-language-server: 20.3.0 -> 21.1.1
Date: Tue, 03 Feb 2026 18:33:27 +0000
Message-ID: <486639.patch.62c985bf6c50@nixpkgs.nixlore.dev>
In-Reply-To: <486639@nixpkgs.nixlore.dev>
References: <486639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486639/commits/62c985bf6c509616f6c9e52260a167c1a395a4a2
X-GitHub-Login: nihklas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../an/angular-language-server/package.nix    | 19 +++++++++++--------
 1 file changed, 11 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/an/angular-language-server/package.nix b/pkgs/by-name/an/angular-language-server/package.nix
index 9e5375612f96..c9b45dc68bca 100644
--- a/pkgs/by-name/an/angular-language-server/package.nix
+++ b/pkgs/by-name/an/angular-language-server/package.nix
@@ -13,14 +13,13 @@
   unzip,
   typescript,
 }:
-
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "angular-language-server";
-  version = "20.3.0";
+  version = "21.1.1";
   src = fetchurl {
     name = "angular-language-server-${finalAttrs.version}.zip";
-    url = "https://github.com/angular/vscode-ng-language-service/releases/download/v${finalAttrs.version}/ng-template.vsix";
-    hash = "sha256-o3e2qVKw/sfnFHbHHdRlB9UjEx1KLD1KVoaAsnlYjmY=";
+    url = "https://github.com/angular/angular/releases/download/vsix-${finalAttrs.version}/ng-template-${finalAttrs.version}.vsix";
+    hash = "sha256-o8NOyQOFnW/sabwvyeIYcOxtOz9sKsIHqRImkT1Mbzs=";
   };
 
   nativeBuildInputs = [
@@ -70,8 +69,12 @@ stdenvNoCC.mkDerivation (finalAttrs: {
 
         LATEST_VERSION=$(curl -H "Accept: application/vnd.github+json" \
             ''${GITHUB_TOKEN:+-H "Authorization: bearer $GITHUB_TOKEN"} \
-          -Lsf https://api.github.com/repos/angular/vscode-ng-language-service/releases/latest | \
-          jq -r .tag_name | cut -c 2-)
+          -Lsf https://api.github.com/repos/angular/angular/releases | \
+          jq -r '.[] | select(.tag_name | startswith("vsix-")) | .tag_name' | \
+          sort | \
+          tail -n 1 | \
+          cut -d '"' -f 2 | \
+          cut -c 6-)
         update-source-version angular-language-server "$LATEST_VERSION"
       '';
     });
@@ -79,9 +82,9 @@ stdenvNoCC.mkDerivation (finalAttrs: {
 
   meta = {
     description = "LSP for angular completions, AOT diagnostic, quick info and go to definitions";
-    homepage = "https://github.com/angular/vscode-ng-language-service";
+    homepage = "https://github.com/angular/angular";
     sourceProvenance = with lib.sourceTypes; [ binaryBytecode ];
-    changelog = "https://github.com/angular/vscode-ng-language-service/blob/${finalAttrs.version}/CHANGELOG.md";
+    changelog = "https://github.com/angular/angular/blob/${finalAttrs.version}/vscode-ng-language-service/CHANGELOG.md";
     license = lib.licenses.mit;
     platforms = lib.platforms.unix;
     mainProgram = "ngserver";
