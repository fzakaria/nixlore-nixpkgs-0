From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] wine: use vulkan-loader even on Darwin
Date: Tue, 01 Dec 2026 15:42:16 +0000
Message-ID: <596152.patch.9e6034fb086b@nixpkgs.nixlore.dev>
In-Reply-To: <596152@nixpkgs.nixlore.dev>
References: <596152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596152/commits/9e6034fb086bf907c3d05d899550672d6927f778
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/emulators/wine/base.nix     | 5 +----
 pkgs/applications/emulators/wine/default.nix  | 1 -
 pkgs/applications/emulators/wine/packages.nix | 1 -
 3 files changed, 1 insertion(+), 6 deletions(-)

diff --git a/pkgs/applications/emulators/wine/base.nix b/pkgs/applications/emulators/wine/base.nix
index 2e22b5077888..f78d80bb3f2e 100644
--- a/pkgs/applications/emulators/wine/base.nix
+++ b/pkgs/applications/emulators/wine/base.nix
@@ -19,7 +19,6 @@
   nixosTests,
   pnameSuffix ? "",
   patches,
-  moltenvk,
   buildScript ? null,
   configureFlags ? [ ],
   mainProgram ? "wine",
@@ -190,9 +189,7 @@ stdenv.mkDerivation (
         ++ lib.optional pulseaudioSupport pkgs.libpulseaudio
         ++ lib.optional (xineramaSupport && x11Support) pkgs.libxinerama
         ++ lib.optional udevSupport pkgs.udev
-        ++ lib.optional vulkanSupport (
-          if stdenv.hostPlatform.isDarwin then moltenvk else pkgs.vulkan-loader
-        )
+        ++ lib.optional vulkanSupport pkgs.vulkan-loader
         ++ lib.optional sdlSupport pkgs.SDL2
         ++ lib.optional usbSupport pkgs.libusb1
         ++ lib.optionals gstreamerSupport (
diff --git a/pkgs/applications/emulators/wine/default.nix b/pkgs/applications/emulators/wine/default.nix
index 07ee1ec83771..1030ac85f97f 100644
--- a/pkgs/applications/emulators/wine/default.nix
+++ b/pkgs/applications/emulators/wine/default.nix
@@ -50,7 +50,6 @@ args@{
   x11Support ? false,
   ffmpegSupport ? false,
   embedInstallers ? false, # The Mono and Gecko MSI installers
-  moltenvk, # Allow users to override MoltenVK easily
   smartcardSupport ? false,
 }:
 
diff --git a/pkgs/applications/emulators/wine/packages.nix b/pkgs/applications/emulators/wine/packages.nix
index 160bf7e8536e..62b8988747d5 100644
--- a/pkgs/applications/emulators/wine/packages.nix
+++ b/pkgs/applications/emulators/wine/packages.nix
@@ -6,7 +6,6 @@
   pkgsCross,
   callPackage,
   replaceVars,
-  moltenvk,
   src,
   pnameSuffix ? "",
   useStaging ? false,
