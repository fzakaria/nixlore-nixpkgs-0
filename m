From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libnetfilter_conntrack: enable strictDeps, structuredAttrs, modernize
Date: Sat, 05 Dec 2026 16:35:18 +0000
Message-ID: <598007.patch.bfd562c15348@nixpkgs.nixlore.dev>
In-Reply-To: <598007@nixpkgs.nixlore.dev>
References: <598007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598007/commits/bfd562c153482cd2db2a0770daa654019a11714b
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libnetfilter_conntrack/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/li/libnetfilter_conntrack/package.nix b/pkgs/by-name/li/libnetfilter_conntrack/package.nix
index dae5a93f664f..c969ef68dc58 100644
--- a/pkgs/by-name/li/libnetfilter_conntrack/package.nix
+++ b/pkgs/by-name/li/libnetfilter_conntrack/package.nix
@@ -5,6 +5,7 @@
   pkg-config,
   libnfnetlink,
   libmnl,
+  testers,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -16,6 +17,9 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-dp0+r1f6T72wXdEoc7bLmlvnhE2JN+Iitkc4HUQoSCA=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   hardeningDisable = [ "trivialautovarinit" ];
 
   buildInputs = [ libmnl ];
@@ -24,6 +28,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   enableParallelBuilding = true;
 
+  passthru.tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
+
   meta = {
     description = "Userspace library providing an API to the in-kernel connection tracking state table";
     longDescription = ''
@@ -35,5 +41,6 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://netfilter.org/projects/libnetfilter_conntrack/";
     license = lib.licenses.gpl2Plus;
     platforms = lib.platforms.linux;
+    pkgConfigModules = [ "libnetfilter_conntrack" ];
   };
 })
