From: "Eric Helgeson" <erichelgeson@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sg3_utils: fix hard coded paths in scripts
Date: Fri, 02 Jan 2026 16:09:29 +0000
Message-ID: <476265.patch.f26b8b1623f5@nixpkgs.nixlore.dev>
In-Reply-To: <476265@nixpkgs.nixlore.dev>
References: <476265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476265/commits/f26b8b1623f517ca23d046058370595827d659b7
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit f94bbf88544821eaeef7da185d4199d12a33afcd)
---
 pkgs/by-name/sg/sg3_utils/package.nix | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sg/sg3_utils/package.nix b/pkgs/by-name/sg/sg3_utils/package.nix
index deb2d0c029d5..8a95acc86b75 100644
--- a/pkgs/by-name/sg/sg3_utils/package.nix
+++ b/pkgs/by-name/sg/sg3_utils/package.nix
@@ -4,17 +4,23 @@
   fetchurl,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "sg3_utils";
   version = "1.48";
 
   src = fetchurl {
-    url = "https://sg.danny.cz/sg/p/sg3_utils-${version}.tgz";
+    url = "https://sg.danny.cz/sg/p/sg3_utils-${finalAttrs.version}.tgz";
     sha256 = "sha256-1itsPPIDkPpzVwRDkAhBZtJfHZMqETXEULaf5cKD13M=";
   };
 
+  postPatch = ''
+    substituteInPlace scripts/rescan-scsi-bus.sh \
+      --replace-fail '/usr/bin/sg_' "$out/bin/sg_"
+  '';
+
   meta = {
     homepage = "https://sg.danny.cz/sg/";
+    changelog = "https://sg.danny.cz/sg/p/sg3_utils.ChangeLog";
     description = "Utilities that send SCSI commands to devices";
     platforms = lib.platforms.linux;
     license = with lib.licenses; [
@@ -22,4 +28,4 @@ stdenv.mkDerivation rec {
       gpl2Plus
     ];
   };
-}
+})
