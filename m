From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] soundfont-generaluser-gs: modernize
Date: Mon, 23 Feb 2026 12:54:12 +0000
Message-ID: <493308.patch.a823a90d7a70@nixpkgs.nixlore.dev>
In-Reply-To: <493308@nixpkgs.nixlore.dev>
References: <493308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493308/commits/a823a90d7a709deae8218baadb2a59fcd14492a8
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/so/soundfont-generaluser-gs/package.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/so/soundfont-generaluser-gs/package.nix b/pkgs/by-name/so/soundfont-generaluser-gs/package.nix
index dc4ee29d3737..3765d153f06e 100644
--- a/pkgs/by-name/so/soundfont-generaluser-gs/package.nix
+++ b/pkgs/by-name/so/soundfont-generaluser-gs/package.nix
@@ -1,10 +1,10 @@
 {
   lib,
-  stdenv,
+  stdenvNoCC,
   fetchFromGitHub,
 }:
 
-stdenv.mkDerivation (finalAttrs: {
+stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "soundfont-generaluser-gs";
   version = "2.0.2-unstable-2025-04-21";
 
@@ -17,11 +17,14 @@ stdenv.mkDerivation (finalAttrs: {
 
   installPhase = ''
     runHook preInstall
-    install -Dm644 $src/GeneralUser-GS.sf2 $out/share/soundfonts/GeneralUser-GS.sf2
+
+    install -Dm444 GeneralUser-GS.sf2 $out/share/soundfonts/GeneralUser-GS.sf2
+
     runHook postInstall
   '';
 
   meta = {
+    changelog = "https://github.com/mrbumpy409/GeneralUser-GS/blob/main/documentation/CHANGELOG.md";
     description = "General MIDI SoundFont with a low memory footprint";
     homepage = "https://www.schristiancollins.com/generaluser.php";
     license = lib.licenses.generaluser;
