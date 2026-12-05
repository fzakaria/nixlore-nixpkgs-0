From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libnfnetlink: enable strictDeps, structuredAttrs, modernize
Date: Sat, 05 Dec 2026 16:40:26 +0000
Message-ID: <598014.patch.871ebf5d6a28@nixpkgs.nixlore.dev>
In-Reply-To: <598014@nixpkgs.nixlore.dev>
References: <598014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598014/commits/871ebf5d6a28233b3f44c4f6c3c7df3a0ce5d13f
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libnfnetlink/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/li/libnfnetlink/package.nix b/pkgs/by-name/li/libnfnetlink/package.nix
index f9267390dbb4..042e3ddb915a 100644
--- a/pkgs/by-name/li/libnfnetlink/package.nix
+++ b/pkgs/by-name/li/libnfnetlink/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchurl,
+  testers,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -13,6 +14,11 @@ stdenv.mkDerivation (finalAttrs: {
     sha256 = "0xn3rcrzxr6g82kfxzs9bqn2zvl2kf2yda30drwb9vr6sk1wfr5h";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  passthru.tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
+
   meta = {
     description = "Low-level library for netfilter related kernel/userspace communication";
     longDescription = ''
@@ -28,5 +34,6 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.gpl2;
 
     platforms = lib.platforms.linux;
+    pkgConfigModules = [ "libnfnetlink" ];
   };
 })
