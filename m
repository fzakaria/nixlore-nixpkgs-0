From: "Ulysses Zhan" <UlyssesZhan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] interlude: support darwin; fix update script
Date: Mon, 23 Mar 2026 04:03:59 +0000
Message-ID: <502394.patch.d7092f7b023f@nixpkgs.nixlore.dev>
In-Reply-To: <502394@nixpkgs.nixlore.dev>
References: <502394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502394/commits/d7092f7b023f47f18910b330e6a9cf114c0f4959
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/in/interlude/package.nix | 17 +++++++++++------
 1 file changed, 11 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/in/interlude/package.nix b/pkgs/by-name/in/interlude/package.nix
index e2272f859556..3230b4789cb3 100644
--- a/pkgs/by-name/in/interlude/package.nix
+++ b/pkgs/by-name/in/interlude/package.nix
@@ -1,11 +1,13 @@
 {
   lib,
+  stdenv,
   buildDotnetModule,
   fetchFromGitHub,
   fetchpatch,
   dotnetCorePackages,
   copyDesktopItems,
   makeDesktopItem,
+  desktopToDarwinBundle,
   nix-update-script,
   imagemagick,
   libbass,
@@ -50,7 +52,8 @@ buildDotnetModule {
   nativeBuildInputs = [
     copyDesktopItems
     imagemagick
-  ];
+  ]
+  ++ lib.optional stdenv.hostPlatform.isDarwin desktopToDarwinBundle;
 
   projectFile = "interlude/src/Interlude.fsproj";
   nugetDeps = ./deps.json;
@@ -63,9 +66,9 @@ buildDotnetModule {
     libbass_fx
     # replace the bundled one by OpenTK
     glfw
-    # not sure why this is needed but no audio devices can be found by libbass without this
-    alsa-lib
-  ];
+  ]
+  # not sure why this is needed but no audio devices can be found by libbass without this
+  ++ lib.optional (!stdenv.hostPlatform.isDarwin) alsa-lib;
 
   executables = [ "Interlude" ];
 
@@ -99,7 +102,9 @@ buildDotnetModule {
     })
   ];
 
-  passthru.updateScript = nix-update-script { };
+  passthru.updateScript = nix-update-script {
+    extraArgs = [ "--version-regex=interlude-v(.+)" ];
+  };
 
   meta = {
     description = "Keyboard rhythm game built for fun, part of the YAVSRG project";
@@ -110,7 +115,7 @@ buildDotnetModule {
       mit
     ];
     maintainers = with lib.maintainers; [ ulysseszhan ];
-    platforms = lib.platforms.linux;
+    platforms = lib.platforms.unix;
     mainProgram = "Interlude";
   };
 }
