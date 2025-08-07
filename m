From: "Anna Aurora" <anna@annaaurora.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] peazip: removed with lib syntax
Date: Thu, 07 Aug 2025 12:05:32 +0000
Message-ID: <431728.patch.3aa26e1071c3@nixpkgs.nixlore.dev>
In-Reply-To: <431728@nixpkgs.nixlore.dev>
References: <431728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431728/commits/3aa26e1071c37da3e9b17af8a798ccd7987c1c50
X-GitHub-Login: auroraanna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pe/peazip/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/pe/peazip/package.nix b/pkgs/by-name/pe/peazip/package.nix
index 07982d807d5f..003ddcc876a3 100644
--- a/pkgs/by-name/pe/peazip/package.nix
+++ b/pkgs/by-name/pe/peazip/package.nix
@@ -101,8 +101,8 @@ stdenv.mkDerivation rec {
     runHook postInstall
   '';
 
-  meta = with lib; {
     description = "Cross-platform file and archive manager";
+  meta = {
     longDescription = ''
       Free Zip / Unzip software and Rar file extractor. Cross-platform file and archive manager.
 
@@ -110,10 +110,10 @@ stdenv.mkDerivation rec {
 
       Supports 7Z, 7-Zip sfx, ACE, ARJ, Brotli, BZ2, CAB, CHM, CPIO, DEB, GZ, ISO, JAR, LHA/LZH, NSIS, OOo, PEA, RAR, RPM, split, TAR, Z, ZIP, ZIPX, Zstandard.
     '';
-    license = licenses.gpl3Only;
+    license = lib.licenses.gpl3Only;
     homepage = "https://peazip.github.io";
-    platforms = platforms.linux;
-    maintainers = with maintainers; [ annaaurora ];
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ annaaurora ];
     mainProgram = "peazip";
   };
 }
