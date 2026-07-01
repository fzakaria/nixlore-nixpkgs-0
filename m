From: =?utf-8?q?=C2=B7=F0=90=91=91=F0=90=91=B4=F0=90=91=95=F0=90=91=91?= =?utf-8?q?=F0=90=91=A9=F0=90=91=A4?= <toastal@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nanoboyadvance: update meta
Date: Wed, 01 Jul 2026 15:46:03 +0000
Message-ID: <537471.patch.edfb124f0cca@nixpkgs.nixlore.dev>
In-Reply-To: <537471@nixpkgs.nixlore.dev>
References: <537471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537471/commits/edfb124f0cca0dda33df26eeffe8d7618a6a0f4a
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hooray, they left Microsoft GitHub!
---
 pkgs/by-name/na/nanoboyadvance/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/na/nanoboyadvance/package.nix b/pkgs/by-name/na/nanoboyadvance/package.nix
index dc23f2c877ff..e0d8ef0b7e05 100644
--- a/pkgs/by-name/na/nanoboyadvance/package.nix
+++ b/pkgs/by-name/na/nanoboyadvance/package.nix
@@ -1,8 +1,8 @@
 {
   lib,
   stdenv,
+  fetchFromCodeberg,
   fetchFromGitHub,
-  fetchpatch,
   cmake,
   python3Packages,
   libsForQt5,
@@ -24,7 +24,7 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "nanoboyadvance";
   version = "1.8.2";
 
-  src = fetchFromGitHub {
+  src = fetchFromCodeberg {
     owner = "nba-emu";
     repo = "NanoBoyAdvance";
     rev = "v${finalAttrs.version}";
@@ -63,14 +63,14 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   # Make it runnable from the terminal on Darwin
-  postInstall = lib.optionals stdenv.hostPlatform.isDarwin ''
+  postInstall = lib.optionalString stdenv.hostPlatform.isDarwin /* bash */ ''
     mkdir "$out/bin"
     ln -s "$out/Applications/NanoBoyAdvance.app/Contents/MacOS/NanoBoyAdvance" "$out/bin/NanoBoyAdvance"
   '';
 
   meta = {
     description = "Cycle-accurate Nintendo Game Boy Advance emulator";
-    homepage = "https://github.com/nba-emu/NanoBoyAdvance";
+    homepage = "https://nanoboyadvance.eu/";
     license = lib.licenses.gpl3Plus;
     mainProgram = "NanoBoyAdvance";
     maintainers = with lib.maintainers; [ tomasajt ];
