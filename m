From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_packagekit:_1.3.2_=E2=86=92_1.3.3?=
Date: Thu, 23 Apr 2026 06:41:11 +0000
Message-ID: <512654.patch.2497e802faf8@nixpkgs.nixlore.dev>
In-Reply-To: <512654@nixpkgs.nixlore.dev>
References: <512654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512654/commits/2497e802faf80b4f0c13411e174eabcc822aed0b
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/PackageKit/PackageKit/compare/v1.3.2...v1.3.3

- allow more operations without password
- new experimental command (disabled by default)
- new backend for Solus
- various cleanups

(cherry picked from commit 7986550044ba392143ca6b6643a858656fc2fc36)
---
 .../package-management/packagekit/default.nix      | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/tools/package-management/packagekit/default.nix b/pkgs/tools/package-management/packagekit/default.nix
index d04fb7485b57..7ea15e30edd5 100644
--- a/pkgs/tools/package-management/packagekit/default.nix
+++ b/pkgs/tools/package-management/packagekit/default.nix
@@ -28,9 +28,9 @@
   nixosTests,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "packagekit";
-  version = "1.3.2";
+  version = "1.3.3";
 
   outputs = [
     "out"
@@ -41,8 +41,8 @@ stdenv.mkDerivation rec {
   src = fetchFromGitHub {
     owner = "PackageKit";
     repo = "PackageKit";
-    rev = "v${version}";
-    hash = "sha256-oQuJpn9G/V8CrrEs2agbKVS9xZnS1MgHa8B8P1nFmiw=";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-BgVfM2EtuvV9qTFSy+WW5Ny1QrHIj3t2Royrn7ZHAA8=";
   };
 
   buildInputs = [
@@ -94,9 +94,9 @@ stdenv.mkDerivation rec {
     # those files in $out/etc ; we just override the runtime paths here
     # same for /var & $out/var
     substituteInPlace etc/meson.build \
-      --replace "install_dir: join_paths(get_option('sysconfdir'), 'PackageKit')" "install_dir: join_paths('$out', 'etc', 'PackageKit')"
+      --replace-fail "install_dir: join_paths(get_option('sysconfdir'), 'PackageKit')" "install_dir: join_paths('$out', 'etc', 'PackageKit')"
     substituteInPlace data/meson.build \
-      --replace "install_dir: join_paths(get_option('localstatedir'), 'lib', 'PackageKit')," "install_dir: join_paths('$out', 'var', 'lib', 'PackageKit'),"
+      --replace-fail "install_dir: join_paths(get_option('localstatedir'), 'lib', 'PackageKit')," "install_dir: join_paths('$out', 'var', 'lib', 'PackageKit'),"
   '';
 
   passthru.tests = {
@@ -120,4 +120,4 @@ stdenv.mkDerivation rec {
     platforms = lib.platforms.unix;
     maintainers = with lib.maintainers; [ matthewbauer ];
   };
-}
+})
