From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] hello: lift `mainProgram` out of `meta`
Date: Mon, 04 Aug 2025 02:43:07 +0000
Message-ID: <430810.patch.9254aaabc4d3@nixpkgs.nixlore.dev>
In-Reply-To: <430810@nixpkgs.nixlore.dev>
References: <430810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430810/commits/9254aaabc4d33cc6e84f74c8be9fa888ee2f674b
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/he/hello/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/he/hello/package.nix b/pkgs/by-name/he/hello/package.nix
index 4e12ff39093e..f7b1e895f968 100644
--- a/pkgs/by-name/he/hello/package.nix
+++ b/pkgs/by-name/he/hello/package.nix
@@ -34,7 +34,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   # Give hello some install checks for testing purpose.
   postInstallCheck = ''
-    stat "''${!outputBin}/bin/${finalAttrs.meta.mainProgram}"
+    stat "''${!outputBin}/bin/${finalAttrs.mainProgram}"
   '';
 
   passthru.tests = {
@@ -43,6 +43,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   passthru.tests.run = callPackage ./test.nix { hello = finalAttrs.finalPackage; };
 
+  mainProgram = "hello";
+
   meta = {
     description = "Program that produces a familiar, friendly greeting";
     longDescription = ''
@@ -53,7 +55,6 @@ stdenv.mkDerivation (finalAttrs: {
     changelog = "https://git.savannah.gnu.org/cgit/hello.git/plain/NEWS?h=v${finalAttrs.version}";
     license = lib.licenses.gpl3Plus;
     maintainers = with lib.maintainers; [ stv0g ];
-    mainProgram = "hello";
     platforms = lib.platforms.all;
   };
 })
