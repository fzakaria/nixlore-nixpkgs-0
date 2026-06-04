From: "Acid Bong" <acidbong@tilde.club>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] goredo: 2.6.0 -> 2.10.0
Date: Thu, 04 Jun 2026 09:30:12 +0000
Message-ID: <527897.patch.d03c04e0fbde@nixpkgs.nixlore.dev>
In-Reply-To: <527897@nixpkgs.nixlore.dev>
References: <527897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527897/commits/d03c04e0fbde6eaf7e9e5efe847f69722e2c0aa6
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

http://www.goredo.stargrave.org/NEWS.html
---
 pkgs/by-name/go/goredo/fix-tests.diff | 42 ---------------------------
 pkgs/by-name/go/goredo/package.nix    | 20 ++++++++-----
 2 files changed, 12 insertions(+), 50 deletions(-)
 delete mode 100644 pkgs/by-name/go/goredo/fix-tests.diff

diff --git a/pkgs/by-name/go/goredo/fix-tests.diff b/pkgs/by-name/go/goredo/fix-tests.diff
deleted file mode 100644
index 7bb4b45725e5..000000000000
--- a/pkgs/by-name/go/goredo/fix-tests.diff
+++ /dev/null
@@ -1,42 +0,0 @@
-diff '--color=auto' -ru goredo-2.0.0/t/goredo-chmoding.t goredo-2.0.0.new/t/goredo-chmoding.t
---- goredo-2.0.0/t/goredo-chmoding.t	2023-10-08 18:50:45.000000000 +0200
-+++ goredo-2.0.0.new/t/goredo-chmoding.t	2023-10-08 20:23:54.862618888 +0200
-@@ -8,7 +8,7 @@
- echo echo ok > foo.do
- redo foo
- test_expect_success "foo is non executable" '[ ! -x foo ]'
--inode0=`stat -f %i foo`
-+inode0=`stat -c %i foo`
- 
- cat > foo.do <<EOF
- echo ok > \$3
-@@ -16,7 +16,7 @@
- EOF
- redo foo
- test_expect_success "foo is executable" '[ -x foo ]'
--inode1=`stat -f %i foo`
-+inode1=`stat -c %i foo`
- test_expect_success "foo was not renamed" '[ $inode0 = $inode1 ]'
- 
- test_done
-diff '--color=auto' -ru goredo-2.0.0/t/goredo-double-consideration.t goredo-2.0.0.new/t/goredo-double-consideration.t
---- goredo-2.0.0/t/goredo-double-consideration.t	2023-10-08 18:50:45.000000000 +0200
-+++ goredo-2.0.0.new/t/goredo-double-consideration.t	2023-10-08 20:19:29.213465244 +0200
-@@ -17,7 +17,7 @@
- redo-stamp <"\$3"
- EOF
- cat > version.do <<EOF
--git rev-parse --short HEAD > "\$3"
-+echo 012345 > "\$3"
- redo-always
- redo-stamp <"\$3"
- EOF
-diff '--color=auto' -ru goredo-2.0.0/t/redo-sh.tests/clean.do goredo-2.0.0.new/t/redo-sh.tests/clean.do
---- goredo-2.0.0/t/redo-sh.tests/clean	2023-10-08 18:50:45.000000000 +0200
-+++ goredo-2.0.0.new/t/redo-sh.tests/clean	2023-10-08 20:19:29.213465244 +0200
-@@ -1,4 +1,4 @@
- for f in * ; do
-     [ -d $f ] || continue
--    find $f ! -name test -delete
-+    find $f ! -name test -delete || true
- done
diff --git a/pkgs/by-name/go/goredo/package.nix b/pkgs/by-name/go/goredo/package.nix
index b8637f3951ab..772a8f71b443 100644
--- a/pkgs/by-name/go/goredo/package.nix
+++ b/pkgs/by-name/go/goredo/package.nix
@@ -1,4 +1,5 @@
 {
+  stdenv,
   buildGoModule,
   fetchurl,
   lib,
@@ -10,21 +11,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "goredo";
-  version = "2.6.0";
+  version = "2.10.0";
 
   src = fetchurl {
     url = "http://www.goredo.stargrave.org/download/goredo-${finalAttrs.version}.tar.zst";
-    hash = "sha256-XTL/otfCKC55TsUBBVors2kgFpOFh+6oekOOafOhcUs=";
+    hash = "sha256-kinv+9it0nK0ia8S2W8AN8FWy1dRN9nNzVeG8n4aY2Q=";
   };
 
-  patches = [
-    # Adapt tests to Linux/nix-build requirements:
-    ./fix-tests.diff
-  ];
-
   nativeBuildInputs = [ zstd ];
 
-  nativeCheckInputs =  [
+  nativeCheckInputs = [
     python3
     perl
   ];
@@ -38,12 +34,20 @@ buildGoModule (finalAttrs: {
   modRoot = "./src";
   subPackages = [ "." ];
 
+  postPatch = ''
+    substituteInPlace t/goredo-executable-rel.t \
+      --replace-fail "#!/usr/bin/env perl" "#!${lib.getExe perl}"
+  '';
+
   postBuild = ''
     ( cd $GOPATH/bin; ./goredo -symlinks )
     cd ..
   '';
 
   doCheck = true;
+  preCheck = lib.optionalString stdenv.hostPlatform.isDarwin ''
+    rm t/apenwarr-105-sympath.t
+  '';
   checkPhase = ''
     runHook preCheck
     export PATH=$GOPATH/bin:$PATH
