From: "BatteredBunny" <ayes2022@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tev: unvendor brotli
Date: Tue, 03 Nov 2026 11:22:45 +0000
Message-ID: <582642.patch.198987731382@nixpkgs.nixlore.dev>
In-Reply-To: <582642@nixpkgs.nixlore.dev>
References: <582642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582642/commits/198987731382d7673d3e670532300daf68a88058
X-GitHub-Login: BatteredBunny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/tev/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/te/tev/package.nix b/pkgs/by-name/te/tev/package.nix
index 835b8872a65f..1bcd677931f7 100644
--- a/pkgs/by-name/te/tev/package.nix
+++ b/pkgs/by-name/te/tev/package.nix
@@ -2,10 +2,10 @@
   lib,
   stdenv,
   cmake,
-  darwin,
   dbus,
   fetchFromGitHub,
   lcms2,
+  brotli,
   libGL,
   libffi,
   libxkbcommon,
@@ -56,6 +56,7 @@ stdenv.mkDerivation rec {
 
   buildInputs = [
     lcms2
+    brotli
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [
     dbus
@@ -74,6 +75,7 @@ stdenv.mkDerivation rec {
 
   cmakeFlags = [
     "-DTEV_DEPLOY=1"
+    "-DJPEGXL_FORCE_SYSTEM_BROTLI=ON"
   ];
 
   meta = {
