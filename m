From: =?utf-8?q?=C4=B0lkecan_Bozdo=C4=9Fan?= <ilkecan@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] readest: drop libpulseaudio from LD_LIBRARY_PATH
Date: Tue, 24 Nov 2026 21:49:50 +0000
Message-ID: <592714.patch.ab1217e4e799@nixpkgs.nixlore.dev>
In-Reply-To: <592714@nixpkgs.nixlore.dev>
References: <592714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592714/commits/ab1217e4e7991a82bcbf3ed9136013df0ea1c0c4
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cef-binary now has it on the runpath.
---
 pkgs/by-name/re/readest/package.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/by-name/re/readest/package.nix b/pkgs/by-name/re/readest/package.nix
index cd1699c9c34d..5afd85292ff1 100644
--- a/pkgs/by-name/re/readest/package.nix
+++ b/pkgs/by-name/re/readest/package.nix
@@ -10,7 +10,6 @@
   fetchPnpmDeps,
   gtk3,
   libGL,
-  libpulseaudio,
   librsvg,
   libx11,
   libxcursor,
@@ -174,13 +173,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
       # The opener plugin uses xdg-open to launch the browser for OAuth.
       --prefix PATH : "${lib.makeBinPath [ xdg-utils ]}"
 
-      # CEF dlopens PulseAudio; ANGLE needs libGL and GPU drivers.
+      # ANGLE needs libGL and GPU drivers.
       # Provide search paths for loads originating in the separate CEF libraries.
       --prefix LD_LIBRARY_PATH : "${
         lib.makeLibraryPath [
           addDriverRunpath.driverLink
           libGL
-          libpulseaudio
         ]
       }"
     )
