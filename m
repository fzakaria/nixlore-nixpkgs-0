From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] libajantv2: add pkgConfigModules/testMetaPkgConfig, use tag
Date: Sat, 05 Dec 2026 14:24:51 +0000
Message-ID: <597947.patch.a136dd360e0f@nixpkgs.nixlore.dev>
In-Reply-To: <597947@nixpkgs.nixlore.dev>
References: <597947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597947/commits/a136dd360e0fb751a7b7a0b6e4b693b46124f237
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libajantv2/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/libajantv2/package.nix b/pkgs/by-name/li/libajantv2/package.nix
index dc19fdb5ac3f..fbfa84feea4c 100644
--- a/pkgs/by-name/li/libajantv2/package.nix
+++ b/pkgs/by-name/li/libajantv2/package.nix
@@ -12,6 +12,7 @@
   linuxPackages,
   enableQt ? false,
   qt6,
+  testers,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -21,7 +22,7 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "aja-video";
     repo = "libajantv2";
-    rev = "ntv2_${builtins.replaceStrings [ "." ] [ "_" ] finalAttrs.version}";
+    tag = "ntv2_${builtins.replaceStrings [ "." ] [ "_" ] finalAttrs.version}";
     hash = "sha256-SdS2cV/jqSn1OMbRlvtQesXkV4ZAL5n1BIFl43p4WKQ=";
   };
   patches = [
@@ -84,6 +85,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   passthru.tests = {
     inherit (linuxPackages) ajantv2;
+    pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
   };
 
   __structuredAttrs = true;
@@ -94,5 +96,6 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.mit;
     maintainers = [ lib.maintainers.lukegb ];
     platforms = lib.platforms.linux;
+    pkgConfigModules = [ "libajantv2" ];
   };
 })
