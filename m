From: "Arthur Gautier" <baloo@superbaloo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kea: fixup python output
Date: Tue, 30 Jun 2026 10:14:01 +0000
Message-ID: <536988.patch.6060ff93f512@nixpkgs.nixlore.dev>
In-Reply-To: <536988@nixpkgs.nixlore.dev>
References: <536988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536988/commits/6060ff93f5122aa4bd602d66a3ba739c0ee94afa
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When the python libraries were moved to a separate output, this broke the use
of kea-shell which did not load the python support libraries correctly anymore.

The reworks the python split to use the builtin options of the meson builds
instead.

The usability of `kea-shell` is now tested in the build.

(cherry picked from commit 5fda6a58ab63a9dc87d7705a91bdea989a5ff6ab)
---
 pkgs/by-name/ke/kea/package.nix | 15 ++++++++++-----
 1 file changed, 10 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ke/kea/package.nix b/pkgs/by-name/ke/kea/package.nix
index 1ed011f2e21a..5f143d17e298 100644
--- a/pkgs/by-name/ke/kea/package.nix
+++ b/pkgs/by-name/ke/kea/package.nix
@@ -25,6 +25,8 @@
 
   # tests
   nixosTests,
+  testers,
+  kea,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -63,6 +65,8 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.mesonEnable "postgresql" withPostgresql)
     (lib.mesonOption "localstatedir" "/var")
     (lib.mesonOption "runstatedir" "/run")
+    (lib.mesonOption "python.platlibdir" "${placeholder "python"}/${python3.sitePackages}")
+    (lib.mesonOption "python.purelibdir" "${placeholder "python"}/${python3.sitePackages}")
   ];
 
   postConfigure = ''
@@ -105,11 +109,6 @@ stdenv.mkDerivation (finalAttrs: {
     ninja doc
   '';
 
-  postFixup = ''
-    mkdir -p $python/lib
-    mv $out/lib/python* $python/lib/
-  '';
-
   passthru.tests = {
     kea = nixosTests.kea;
     prefix-delegation = nixosTests.systemd-networkd-ipv6-prefix-delegation;
@@ -119,6 +118,12 @@ stdenv.mkDerivation (finalAttrs: {
     networking-networkd = lib.recurseIntoAttrs {
       inherit (nixosTests.networking.networkd) dhcpDefault dhcpSimple dhcpOneIf;
     };
+
+    version = testers.testVersion {
+      package = kea;
+      command = "kea-shell -v";
+      version = finalAttrs.version;
+    };
   };
 
   meta = {
