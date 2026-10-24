From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tamatool: rename rom to romFile
Date: Sat, 24 Oct 2026 17:13:46 +0000
Message-ID: <578391.patch.6fdadaef3055@nixpkgs.nixlore.dev>
In-Reply-To: <578391@nixpkgs.nixlore.dev>
References: <578391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578391/commits/6fdadaef305525bd5cf1c6ef12bfcbc601deba96
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ta/tamatool/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ta/tamatool/package.nix b/pkgs/by-name/ta/tamatool/package.nix
index a3bff9f0feac..c801e44883e3 100644
--- a/pkgs/by-name/ta/tamatool/package.nix
+++ b/pkgs/by-name/ta/tamatool/package.nix
@@ -9,7 +9,7 @@
   SDL2_image,
 
   # Optionally bundle a ROM file
-  rom ? null,
+  romFile ? null,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -66,7 +66,7 @@ stdenv.mkDerivation (finalAttrs: {
     mkdir -p $out/share/tamatool
     cp -r res $out/share/tamatool/res
     install -Dm644 linux/tamatool.png $out/share/icons/hicolor/128x126/apps/tamatool.png
-    ${lib.optionalString (rom != null) "install -Dm677 ${rom} $out/share/tamatool/rom.bin"}
+    ${lib.optionalString (romFile != null) "install -Dm677 ${romFile} $out/share/tamatool/rom.bin"}
     runHook postInstall
   '';
 
