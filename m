From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libnftnl: enable strictDeps, structuredAttrs, modernize
Date: Sat, 05 Dec 2026 16:38:14 +0000
Message-ID: <598012.patch.ef3e2f1c0a1c@nixpkgs.nixlore.dev>
In-Reply-To: <598012@nixpkgs.nixlore.dev>
References: <598012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598012/commits/ef3e2f1c0a1ce97575b58cd89ca3d1b4694224a9
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libnftnl/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/li/libnftnl/package.nix b/pkgs/by-name/li/libnftnl/package.nix
index d662e4f574da..3e46ed933f11 100644
--- a/pkgs/by-name/li/libnftnl/package.nix
+++ b/pkgs/by-name/li/libnftnl/package.nix
@@ -5,6 +5,7 @@
   pkg-config,
   libmnl,
   gitUpdater,
+  testers,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -16,6 +17,9 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-yXq8NAn4+jlrRGKyu38UejpHpN3JfPoLLxiJDJz96LA=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   configureFlags = lib.optional (
     stdenv.cc.bintools.isLLVM && lib.versionAtLeast stdenv.cc.bintools.version "17"
   ) "LDFLAGS=-Wl,--undefined-version";
@@ -30,11 +34,14 @@ stdenv.mkDerivation (finalAttrs: {
     rev-prefix = "libnftnl-";
   };
 
+  passthru.tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
+
   meta = {
     description = "Userspace library providing a low-level netlink API to the in-kernel nf_tables subsystem";
     homepage = "https://netfilter.org/projects/libnftnl/";
     license = lib.licenses.gpl2Plus;
     platforms = lib.platforms.linux;
     maintainers = with lib.maintainers; [ fpletz ];
+    pkgConfigModules = [ "libnftnl" ];
   };
 })
