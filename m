From: "Sebastian Kowalak" <contact+nix@skowalak.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] vale: use finalAttrs, remove rec
Date: Fri, 23 Oct 2026 13:33:02 +0000
Message-ID: <577865.patch.e3a202ea0363@nixpkgs.nixlore.dev>
In-Reply-To: <577865@nixpkgs.nixlore.dev>
References: <577865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577865/commits/e3a202ea03635e3e0a39218347f793fa82fdc61e
X-GitHub-Login: skowalak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/va/vale/package.nix | 19 ++++++++-----------
 1 file changed, 8 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/va/vale/package.nix b/pkgs/by-name/va/vale/package.nix
index 79c665d11ca1..cf71691e09fa 100644
--- a/pkgs/by-name/va/vale/package.nix
+++ b/pkgs/by-name/va/vale/package.nix
@@ -5,11 +5,10 @@
   makeBinaryWrapper,
   symlinkJoin,
   versionCheckHook,
-  vale,
   valeStyles,
 }:
 
-buildGoModule rec {
+buildGoModule (finalAttrs: {
   pname = "vale";
   version = "3.17.1";
 
@@ -18,7 +17,7 @@ buildGoModule rec {
   src = fetchFromGitHub {
     owner = "vale-cli";
     repo = "vale";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-KSfbqQRv7sLmTHXuyGiG2mUV3g1JByOy3al5wP4JJVg=";
   };
 
@@ -26,7 +25,7 @@ buildGoModule rec {
 
   ldflags = [
     "-s"
-    "-X main.version=${version}"
+    "-X main.version=${finalAttrs.version}"
   ];
 
   # Tests require network access
@@ -38,16 +37,14 @@ buildGoModule rec {
   passthru.withStyles =
     selector:
     symlinkJoin {
-      name = "vale-with-styles-${vale.version}";
-      paths = [ vale ] ++ selector valeStyles;
+      name = "vale-with-styles-${finalAttrs.version}";
+      paths = [ finalAttrs.finalPackage ] ++ selector valeStyles;
       nativeBuildInputs = [ makeBinaryWrapper ];
       postBuild = ''
         wrapProgram "$out/bin/vale" \
           --set VALE_STYLES_PATH "$out/share/vale/styles/"
       '';
-      meta = {
-        inherit (vale.meta) mainProgram;
-      };
+      meta.mainProgram = finalAttrs.meta.mainProgram;
     };
 
   meta = {
@@ -61,9 +58,9 @@ buildGoModule rec {
       ```
     '';
     homepage = "https://vale.sh/";
-    changelog = "https://github.com/vale-cli/vale/releases/tag/v${version}";
+    changelog = "https://github.com/vale-cli/vale/releases/tag/v${finalAttrs.version}";
     mainProgram = "vale";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ pbsds ];
   };
-}
+})
