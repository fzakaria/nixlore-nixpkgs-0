From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] raspberrypi-eeprom: 2026.10.30-2712 -> 2026.12.02-2712
Date: Tue, 08 Dec 2026 22:12:18 +0000
Message-ID: <599592.patch.8e82002c8ecb@nixpkgs.nixlore.dev>
In-Reply-To: <599592@nixpkgs.nixlore.dev>
References: <599592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599592/commits/8e82002c8ecb21ab93b50bd8b44148a93cbede37
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ra/raspberrypi-eeprom/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ra/raspberrypi-eeprom/package.nix b/pkgs/by-name/ra/raspberrypi-eeprom/package.nix
index a170e9bbedbf..b8107c6f48d7 100644
--- a/pkgs/by-name/ra/raspberrypi-eeprom/package.nix
+++ b/pkgs/by-name/ra/raspberrypi-eeprom/package.nix
@@ -14,13 +14,13 @@
 }:
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "raspberrypi-eeprom";
-  version = "2026.10.30-2712";
+  version = "2026.12.02-2712";
 
   src = fetchFromGitHub {
     owner = "raspberrypi";
     repo = "rpi-eeprom";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ZxOZRNi9zYQA/zbM1i8qphl3PkucDvwoMwHfgsBEwTk=";
+    hash = "sha256-zHBoQLM4feRH3l3xwNqsBT0j19Bdi5tE2z4BCLqDZ3s=";
   };
 
   buildInputs = [ python3 ];
@@ -30,8 +30,8 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     # Don't try to verify md5 signatures from /var/lib/dpkg and
     # fix path to the configuration.
     substituteInPlace rpi-eeprom-update \
-      --replace 'IGNORE_DPKG_CHECKSUMS=''${LOCAL_MODE}' 'IGNORE_DPKG_CHECKSUMS=1' \
-      --replace '/etc/default' '/etc'
+      --replace-fail 'IGNORE_DPKG_CHECKSUMS=''${IGNORE_DPKG_CHECKSUMS:-1}' 'IGNORE_DPKG_CHECKSUMS=1' \
+      --replace-fail '/etc/default' '/etc'
   '';
 
   installPhase = ''
