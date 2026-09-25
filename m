From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] aalib: refactor
Date: Fri, 25 Sep 2026 10:11:00 +0000
Message-ID: <566796.patch.a12349824876@nixpkgs.nixlore.dev>
In-Reply-To: <566796@nixpkgs.nixlore.dev>
References: <566796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566796/commits/a12349824876c75a61124d423792c9b8b7ad9760
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- move all configureFlags into the attribute instead of setting them in preConfigure
- enable strictDeps & structuredAttrs
---
 pkgs/by-name/aa/aalib/package.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/aa/aalib/package.nix b/pkgs/by-name/aa/aalib/package.nix
index a1c477f72160..fcff16068b83 100644
--- a/pkgs/by-name/aa/aalib/package.nix
+++ b/pkgs/by-name/aa/aalib/package.nix
@@ -8,6 +8,7 @@
 stdenv.mkDerivation (finalAttrs: {
   pname = "aalib";
   version = "1.4rc5";
+  __structuredAttrs = true;
 
   outputs = [
     "bin"
@@ -33,12 +34,16 @@ stdenv.mkDerivation (finalAttrs: {
     ./darwin.patch
   ];
 
+  strictDeps = true;
   buildInputs = [ ncurses ];
 
   setOutputFlags = false; # Doesn't support all the flags
   configureFlags = [
     "--without-x"
     "--with-ncurses=${ncurses.dev}"
+    "--bindir=$bin/bin"
+    "--includedir=$dev/include"
+    "--libdir=$out/lib"
   ];
 
   env = lib.optionalAttrs stdenv.cc.isGNU {
@@ -50,10 +55,6 @@ stdenv.mkDerivation (finalAttrs: {
     # Export it explicitly for __structuredAttrs.
     ''
       export system
-      appendToVar configureFlags \
-        "--bindir=$bin/bin" \
-        "--includedir=$dev/include" \
-        "--libdir=$out/lib"
     ''
     # There is a check for linux-gnu on POWER that disables shared library creation if /lib/ld.so.1 doesn't exists
     # (which it never does for us), because it assumes that it is then running on / targeting MkLinux, which supposedly
