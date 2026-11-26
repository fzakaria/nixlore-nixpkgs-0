From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] libdvdcss: add pkgConfigModules/testMetaPkgConfig
Date: Thu, 26 Nov 2026 21:58:13 +0000
Message-ID: <593876.patch.bfa3f77335c3@nixpkgs.nixlore.dev>
In-Reply-To: <593876@nixpkgs.nixlore.dev>
References: <593876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593876/commits/bfa3f77335c3509f9e7aeed6d73089a8a41499dc
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libdvdcss/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/li/libdvdcss/package.nix b/pkgs/by-name/li/libdvdcss/package.nix
index 20acb9c24814..99ca597cf859 100644
--- a/pkgs/by-name/li/libdvdcss/package.nix
+++ b/pkgs/by-name/li/libdvdcss/package.nix
@@ -4,6 +4,7 @@
   fetchFromGitLab,
   meson,
   ninja,
+  testers,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -23,6 +24,8 @@ stdenv.mkDerivation (finalAttrs: {
     ninja
   ];
 
+  passthru.tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
+
   strictDeps = true;
   __structuredAttrs = true;
 
@@ -32,5 +35,6 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Library for decrypting DVDs";
     license = lib.licenses.gpl2;
     platforms = lib.platforms.unix;
+    pkgConfigModules = [ "libdvdcss" ];
   };
 })
