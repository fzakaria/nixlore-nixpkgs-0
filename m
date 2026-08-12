From: "Evan Porter" <evanwporter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nanoboyadvance: 1.8.2 -> 1.8.3
Date: Wed, 12 Aug 2026 00:18:17 +0000
Message-ID: <551688.patch.a52fbf2287a0@nixpkgs.nixlore.dev>
In-Reply-To: <551688@nixpkgs.nixlore.dev>
References: <551688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551688/commits/a52fbf2287a02fefd9e6c931bf56ef00b75e0522
X-GitHub-Login: evanwporter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/na/nanoboyadvance/package.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/na/nanoboyadvance/package.nix b/pkgs/by-name/na/nanoboyadvance/package.nix
index dc23f2c877ff..c4fb40ccdf4d 100644
--- a/pkgs/by-name/na/nanoboyadvance/package.nix
+++ b/pkgs/by-name/na/nanoboyadvance/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchFromGitHub,
   fetchpatch,
+  fetchgit,
   cmake,
   python3Packages,
   libsForQt5,
@@ -22,17 +23,16 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "nanoboyadvance";
-  version = "1.8.2";
+  version = "1.8.3";
 
-  src = fetchFromGitHub {
-    owner = "nba-emu";
-    repo = "NanoBoyAdvance";
+  src = fetchgit {
+    url = "https://codeberg.org/nba-emu/NanoBoyAdvance.git";
     rev = "v${finalAttrs.version}";
     hash = "sha256-IH2X0B3HwEG0/wvKacLVPBQad14W0HBy5VFHjk8vgJk=";
   };
 
   patches = [
-    # <https://github.com/nba-emu/NanoBoyAdvance/pull/410>
+    # <https://codeberg.org/nba-emu/NanoBoyAdvance/pull/410>
     ./fix-toml11-4.0.patch
   ];
 
@@ -70,7 +70,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   meta = {
     description = "Cycle-accurate Nintendo Game Boy Advance emulator";
-    homepage = "https://github.com/nba-emu/NanoBoyAdvance";
+    homepage = "https://codeberg.org/nba-emu/NanoBoyAdvance";
     license = lib.licenses.gpl3Plus;
     mainProgram = "NanoBoyAdvance";
     maintainers = with lib.maintainers; [ tomasajt ];
