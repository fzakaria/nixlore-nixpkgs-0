From: "HigherOrderLogic" <73709188+HigherOrderLogic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] steel-language-server: dont set default `STEEL_HOME`
Date: Tue, 07 Jul 2026 16:32:39 +0000
Message-ID: <539326.patch.dbdf183f3e10@nixpkgs.nixlore.dev>
In-Reply-To: <539326@nixpkgs.nixlore.dev>
References: <539326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539326/commits/dbdf183f3e1042ed5736863b9c5d61e2b585ab5f
X-GitHub-Login: HigherOrderLogic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/steel-language-server/package.nix | 10 +---------
 1 file changed, 1 insertion(+), 9 deletions(-)

diff --git a/pkgs/by-name/st/steel-language-server/package.nix b/pkgs/by-name/st/steel-language-server/package.nix
index a00a1467e78e..164fe47a6d85 100644
--- a/pkgs/by-name/st/steel-language-server/package.nix
+++ b/pkgs/by-name/st/steel-language-server/package.nix
@@ -1,7 +1,6 @@
 {
   lib,
   rustPlatform,
-  makeBinaryWrapper,
   steel,
 }:
 rustPlatform.buildRustPackage {
@@ -14,10 +13,7 @@ rustPlatform.buildRustPackage {
     postPatch
     ;
 
-  nativeBuildInputs = [
-    makeBinaryWrapper
-    rustPlatform.bindgenHook
-  ];
+  nativeBuildInputs = [ rustPlatform.bindgenHook ];
 
   cargoBuildFlags = [
     "--package"
@@ -26,10 +22,6 @@ rustPlatform.buildRustPackage {
 
   doCheck = false;
 
-  postFixup = ''
-    wrapProgram $out/bin/steel-language-server --set-default STEEL_HOME "${steel}/lib/steel"
-  '';
-
   meta = steel.meta // {
     description = "Steel language server";
     maintainers = steel.meta.maintainers ++ [ lib.maintainers.higherorderlogic ];
