From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sqlite: fix static build
Date: Wed, 21 Jan 2026 18:15:17 +0000
Message-ID: <482374.patch.c5516b9d0bbb@nixpkgs.nixlore.dev>
In-Reply-To: <482374@nixpkgs.nixlore.dev>
References: <482374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482374/commits/c5516b9d0bbbf339e7f1e845b657387ea2a498fc
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

TCL support requires building libtclsqlite as a shared library.

Fixes: a3987ff32852 ("sqlite: Build canonical source with tcl")
---
 pkgs/development/libraries/sqlite/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/sqlite/default.nix b/pkgs/development/libraries/sqlite/default.nix
index a06c1592df0f..c0b7c4792e4e 100644
--- a/pkgs/development/libraries/sqlite/default.nix
+++ b/pkgs/development/libraries/sqlite/default.nix
@@ -82,7 +82,7 @@ stdenv.mkDerivation rec {
     "--bindir=${placeholder "bin"}/bin"
     "--includedir=${placeholder "dev"}/include"
     "--libdir=${placeholder "out"}/lib"
-    "--with-tcl=${lib.getLib tcl}/lib"
+    (if stdenv.hostPlatform.isStatic then "--disable-tcl" else "--with-tcl=${lib.getLib tcl}/lib")
   ]
   ++ lib.optional (!interactive) "--disable-readline"
   # autosetup only looks up readline.h in predefined set of directories.
@@ -129,6 +129,8 @@ stdenv.mkDerivation rec {
   '';
 
   doCheck = true;
+  # When tcl is not available, only run test targets that don't need it.
+  checkTarget = lib.optionalString stdenv.hostPlatform.isStatic "fuzztest sourcetest";
 
   passthru = {
     tests = {
