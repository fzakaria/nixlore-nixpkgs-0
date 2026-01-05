From: "Matt Sturgeon" <matt@sturgeon.me.uk>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_5/6]_openrgb-plugin-hardwaresync:_0.9_=E2=86=92_1.0rc2?=
Date: Mon, 05 Jan 2026 16:08:38 +0000
Message-ID: <477198.patch.e1041316cb27@nixpkgs.nixlore.dev>
In-Reply-To: <477198@nixpkgs.nixlore.dev>
References: <477198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477198/commits/e1041316cb273567ebbbc13ed6717ffb692a1c87
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../openrgb-plugin-hardwaresync/package.nix   | 20 ++++---------------
 1 file changed, 4 insertions(+), 16 deletions(-)

diff --git a/pkgs/by-name/op/openrgb-plugin-hardwaresync/package.nix b/pkgs/by-name/op/openrgb-plugin-hardwaresync/package.nix
index a9b3a26b5b83..c95bd80acd94 100644
--- a/pkgs/by-name/op/openrgb-plugin-hardwaresync/package.nix
+++ b/pkgs/by-name/op/openrgb-plugin-hardwaresync/package.nix
@@ -2,38 +2,26 @@
   lib,
   stdenv,
   fetchFromGitLab,
-  openrgb,
   glib,
   libgtop,
   lm_sensors,
   pkg-config,
   qt6Packages,
-  fetchpatch,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "openrgb-plugin-hardwaresync";
-  version = "0.9";
+  version = "1.0rc2";
 
   src = fetchFromGitLab {
     owner = "OpenRGBDevelopers";
     repo = "OpenRGBHardwareSyncPlugin";
-    rev = "release_${finalAttrs.version}";
-    hash = "sha256-3sQFiqmXhuavce/6v3XBpp6PAduY7t440nXfbfCX9a0=";
+    tag = "release_candidate_${finalAttrs.version}";
+    hash = "sha256-t5NPlmCg0btHpD/hpHSwDRl8LjVoOiT89WoOm3PmhXA=";
+    fetchSubmodules = true;
   };
 
-  patches = [
-    # Fix Qt 6 build
-    (fetchpatch {
-      url = "https://gitlab.com/OpenRGBDevelopers/OpenRGBHardwareSyncPlugin/-/commit/62707c260953fb5ac2bb782595c18791bf54ff97.patch";
-      hash = "sha256-xMsnVyrn/Cv2x2xQtAnPb5HJc+WolNx4v7h0TkTj9DU=";
-    })
-  ];
-
   postPatch = ''
-    # Use the source of openrgb from nixpkgs instead of the submodule
-    rmdir OpenRGB
-    ln -s ${openrgb.src} OpenRGB
     # Remove prebuilt stuff
     rm -r dependencies/lhwm-cpp-wrapper
   '';
