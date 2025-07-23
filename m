From: "Petr Zahradnik" <junior@zahradnik.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] io: 2017.09.06 -> 2019.05.22-alpha
Date: Wed, 23 Jul 2025 21:03:53 +0000
Message-ID: <427865.patch.5aa30e13dc90@nixpkgs.nixlore.dev>
In-Reply-To: <427865@nixpkgs.nixlore.dev>
References: <427865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427865/commits/5aa30e13dc90613142f504198beffbeda20a106d
X-GitHub-Login: petrzjunior
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/io/io/package.nix | 18 ++++++++----------
 1 file changed, 8 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/io/io/package.nix b/pkgs/by-name/io/io/package.nix
index 0406269dbdae..ee8a6c453c49 100644
--- a/pkgs/by-name/io/io/package.nix
+++ b/pkgs/by-name/io/io/package.nix
@@ -36,12 +36,14 @@
 
 stdenv.mkDerivation {
   pname = "io";
-  version = "2017.09.06";
+  version = "2019.05.22-alpha";
+
   src = fetchFromGitHub {
     owner = "stevedekorte";
     repo = "io";
-    rev = "b8a18fc199758ed09cd2f199a9bc821f6821072a";
-    sha256 = "07rg1zrz6i6ghp11cm14w7bbaaa1s8sb0y5i7gr2sds0ijlpq223";
+    tag = "2019.05.22-alpha";
+    fetchSubmodules = true;
+    hash = "sha256-6w0JZE9H30X5j83YgSn7hG2l0LdhdRZfe/kWpx1/aoM=";
   };
 
   patches = [
@@ -107,15 +109,11 @@ stdenv.mkDerivation {
     $out/bin/io_static
   '';
 
-  # for gcc5; c11 inline semantics breaks the build
-  env.NIX_CFLAGS_COMPILE = "-fgnu89-inline";
-
-  meta = with lib; {
+  meta = {
     description = "Io programming language";
     homepage = "https://iolanguage.org/";
-    license = licenses.bsd3;
-
-    maintainers = with maintainers; [
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [
       raskin
       maggesi
     ];
