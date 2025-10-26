From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sbcl: disable on darwin (tests failure)
Date: Sun, 26 Oct 2025 13:57:06 +0000
Message-ID: <455868.patch.4c7e79aaf5c7@nixpkgs.nixlore.dev>
In-Reply-To: <455868@nixpkgs.nixlore.dev>
References: <455868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455868/commits/4c7e79aaf5c7114193ec3c4b8bded0419185fdd4
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/sbcl/default.nix | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/compilers/sbcl/default.nix b/pkgs/development/compilers/sbcl/default.nix
index bc4d345f0e3f..5c68592e36ba 100644
--- a/pkgs/development/compilers/sbcl/default.nix
+++ b/pkgs/development/compilers/sbcl/default.nix
@@ -286,13 +286,13 @@ stdenv.mkDerivation (self: {
     ''
   );
 
-  meta = with lib; {
+  meta = {
     description = "Common Lisp compiler";
     homepage = "https://sbcl.org";
-    license = licenses.publicDomain; # and FreeBSD
+    license = lib.licenses.publicDomain; # and FreeBSD
     mainProgram = "sbcl";
     teams = [ lib.teams.lisp ];
-    platforms = attrNames bootstrapBinaries ++ [
+    platforms = lib.attrNames bootstrapBinaries ++ [
       # These aren’t bootstrapped using the binary distribution but compiled
       # using a separate (lisp) host
       "x86_64-darwin"
@@ -300,5 +300,12 @@ stdenv.mkDerivation (self: {
       "aarch64-darwin"
       "aarch64-linux"
     ];
+    badPlatforms = [
+      # Several tests fail:
+      # Invalid exit status: run-program.test.sh
+      # (71 tests skipped for this combination of platform and features)
+      # test failed, expected 104 return code, got 1
+      lib.systems.inspect.patterns.isDarwin
+    ];
   };
 })
