From: "Pascal Jungblut" <pascal.jungblut@guardsquare.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ideviceinstaller: 1.1.1+date=2023-04-30 -> 1.2.0
Date: Mon, 27 Apr 2026 07:05:04 +0000
Message-ID: <513889.patch.673f2e677f45@nixpkgs.nixlore.dev>
In-Reply-To: <513889@nixpkgs.nixlore.dev>
References: <513889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513889/commits/673f2e677f45c7e78bd4a575253a1c6aed61e827
X-GitHub-Login: pascalj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/id/ideviceinstaller/package.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/id/ideviceinstaller/package.nix b/pkgs/by-name/id/ideviceinstaller/package.nix
index 37bb21b9a909..42939866de7c 100644
--- a/pkgs/by-name/id/ideviceinstaller/package.nix
+++ b/pkgs/by-name/id/ideviceinstaller/package.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   autoreconfHook,
   pkg-config,
+  gitUpdater,
   usbmuxd,
   libimobiledevice,
   libzip,
@@ -11,13 +12,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "ideviceinstaller";
-  version = "1.1.1+date=2023-04-30";
+  version = "1.2.0";
 
   src = fetchFromGitHub {
     owner = "libimobiledevice";
     repo = "ideviceinstaller";
-    rev = "71ec5eaa30d2780c2614b6b227a2229ea3aeb1e9";
-    hash = "sha256-YsQwAlt71vouYJzXl0P7b3fG/MfcwI947GtvN4g3/gM=";
+    tag = finalAttrs.version;
+    hash = "sha256-V4zJ85wF3jjBlWOY+oxo6veNeiSHVAUBipmokzhRgaI=";
   };
 
   nativeBuildInputs = [
@@ -40,6 +41,8 @@ stdenv.mkDerivation (finalAttrs: {
     export RELEASE_VERSION=${finalAttrs.version}
   '';
 
+  passthru.updateScript = gitUpdater { };
+
   meta = {
     homepage = "https://github.com/libimobiledevice/ideviceinstaller";
     description = "List/modify installed apps of iOS devices";
