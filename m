From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] libcpuid: enable pkgConfigModules/testMetaPkgConfig
Date: Tue, 24 Nov 2026 12:48:26 +0000
Message-ID: <592554.patch.bcd5e90e4497@nixpkgs.nixlore.dev>
In-Reply-To: <592554@nixpkgs.nixlore.dev>
References: <592554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592554/commits/bcd5e90e4497e2cdd9cc96743ff5245d26b66375
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libcpuid/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/li/libcpuid/package.nix b/pkgs/by-name/li/libcpuid/package.nix
index 1577a50c68b0..46853a6dd957 100644
--- a/pkgs/by-name/li/libcpuid/package.nix
+++ b/pkgs/by-name/li/libcpuid/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchFromGitHub,
   autoreconfHook,
+  testers,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -25,6 +26,8 @@ stdenv.mkDerivation (finalAttrs: {
     "dev"
   ];
 
+  passthru.tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
+
   __structuredAttrs = true;
 
   meta = {
@@ -36,5 +39,6 @@ stdenv.mkDerivation (finalAttrs: {
     maintainers = [
     ];
     platforms = lib.platforms.x86 ++ lib.platforms.arm ++ lib.platforms.aarch64;
+    pkgConfigModules = [ "libcpuid" ];
   };
 })
