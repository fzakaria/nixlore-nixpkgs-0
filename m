From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] numactl: add versionCheckHook, set meta.mainProgram, check pkgconfig
Date: Mon, 16 Nov 2026 13:24:06 +0000
Message-ID: <589013.patch.8ac402ab86fc@nixpkgs.nixlore.dev>
In-Reply-To: <589013@nixpkgs.nixlore.dev>
References: <589013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589013/commits/8ac402ab86fc3010f165d08faa458cc808de6079
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nu/numactl/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/nu/numactl/package.nix b/pkgs/by-name/nu/numactl/package.nix
index 9634fadb63e8..eb8aa30af9e2 100644
--- a/pkgs/by-name/nu/numactl/package.nix
+++ b/pkgs/by-name/nu/numactl/package.nix
@@ -4,6 +4,8 @@
   fetchFromGitHub,
   fetchpatch,
   autoreconfHook,
+  versionCheckHook,
+  testers,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -36,6 +38,11 @@ stdenv.mkDerivation (finalAttrs: {
   # building ~5% slower until reboot. Ugh!
   doCheck = false; # never ever!
 
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  passthru.tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
+
   __structuredAttrs = true;
 
   meta = {
@@ -46,5 +53,7 @@ stdenv.mkDerivation (finalAttrs: {
       lgpl21
     ]; # libnuma is lgpl21
     platforms = lib.platforms.linux;
+    pkgConfigModules = [ "numa" ];
+    mainProgram = "numactl";
   };
 })
