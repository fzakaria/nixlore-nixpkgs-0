From: "David Wronek" <david.wronek@mainlining.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wine: add option for smartcard support
Date: Sun, 05 Jul 2026 18:40:10 +0000
Message-ID: <538746.patch.66b694f83eb5@nixpkgs.nixlore.dev>
In-Reply-To: <538746@nixpkgs.nixlore.dev>
References: <538746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538746/commits/66b694f83eb5903afee2023a4899848cb9a43c20
X-GitHub-Login: ungeskriptet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: David Wronek <david.wronek@mainlining.org>
---
 pkgs/applications/emulators/wine/base.nix    | 7 ++++++-
 pkgs/applications/emulators/wine/default.nix | 1 +
 pkgs/top-level/wine-packages.nix             | 1 +
 3 files changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/emulators/wine/base.nix b/pkgs/applications/emulators/wine/base.nix
index bee9d7c4af85..465fc428cfd6 100644
--- a/pkgs/applications/emulators/wine/base.nix
+++ b/pkgs/applications/emulators/wine/base.nix
@@ -64,6 +64,7 @@
   x11Support ? false,
   ffmpegSupport ? false,
   embedInstallers ? false,
+  smartcardSupport ? false,
 }:
 
 let
@@ -251,6 +252,9 @@ stdenv.mkDerivation (
         ++ lib.optionals ffmpegSupport [
           pkgs.ffmpeg-headless
         ]
+        ++ lib.optionals smartcardSupport [
+          pkgs.pcsclite
+        ]
       );
 
     inherit patches;
@@ -275,7 +279,8 @@ stdenv.mkDerivation (
       ++ lib.optionals vulkanSupport [ "--with-vulkan" ]
       ++ lib.optionals ((stdenv.hostPlatform.isDarwin && !xineramaSupport) || !x11Support) [
         "--without-x"
-      ];
+      ]
+      ++ lib.optionals smartcardSupport [ "--with-pcsclite" ];
 
     # Wine locates a lot of libraries dynamically through dlopen().  Add
     # them to the RPATH so that the user doesn't have to set them in
diff --git a/pkgs/applications/emulators/wine/default.nix b/pkgs/applications/emulators/wine/default.nix
index 9c5d918bf057..07ee1ec83771 100644
--- a/pkgs/applications/emulators/wine/default.nix
+++ b/pkgs/applications/emulators/wine/default.nix
@@ -51,6 +51,7 @@ args@{
   ffmpegSupport ? false,
   embedInstallers ? false, # The Mono and Gecko MSI installers
   moltenvk, # Allow users to override MoltenVK easily
+  smartcardSupport ? false,
 }:
 
 let
diff --git a/pkgs/top-level/wine-packages.nix b/pkgs/top-level/wine-packages.nix
index 93d3ac17ae1b..4c47e4443850 100644
--- a/pkgs/top-level/wine-packages.nix
+++ b/pkgs/top-level/wine-packages.nix
@@ -57,6 +57,7 @@ lib.makeExtensible (
       gphoto2Support = true;
       krb5Support = true;
       embedInstallers = true;
+      smartcardSupport = true;
     };
 
     stable = self.base.override { wineRelease = "stable"; };
