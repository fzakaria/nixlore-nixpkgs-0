From: "dramforever" <dramforever@live.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] rvvm: 0.6 -> 0.6-unstable-2025-10-02
Date: Sat, 11 Oct 2025 07:08:13 +0000
Message-ID: <450920.patch.fdb76894f50b@nixpkgs.nixlore.dev>
In-Reply-To: <450920@nixpkgs.nixlore.dev>
References: <450920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450920/commits/fdb76894f50b0bd7f51d34478d9da2c71451cd49
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Most notably for the purposes of packaging, runtime selection of GUI
backend is supported, so guiBackend and enable{SDL,X11} parameters have
been removed.
---
 pkgs/by-name/rv/rvvm/package.nix | 49 +++++++++++++-------------------
 1 file changed, 19 insertions(+), 30 deletions(-)

diff --git a/pkgs/by-name/rv/rvvm/package.nix b/pkgs/by-name/rv/rvvm/package.nix
index d0610772eaf2..c511bd2af3a8 100644
--- a/pkgs/by-name/rv/rvvm/package.nix
+++ b/pkgs/by-name/rv/rvvm/package.nix
@@ -3,45 +3,35 @@
   stdenv,
   fetchFromGitHub,
 
-  SDL2,
+  pkg-config,
 
+  SDL2,
   libX11,
   libXext,
-
-  guiBackend ? "sdl",
-
-  enableSDL ? guiBackend == "sdl",
-  enableX11 ? guiBackend == "x11",
+  libxkbcommon,
+  wayland,
 }:
 
-assert lib.assertMsg (builtins.elem guiBackend [
-  "sdl"
-  "x11"
-  "none"
-]) "Unsupported GUI backend";
-assert lib.assertMsg (!(enableSDL && enableX11)) "RVVM can have only one GUI backend at a time";
-assert lib.assertMsg (
-  stdenv.hostPlatform.isDarwin -> !enableX11
-) "macOS supports only SDL GUI backend";
-
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "rvvm";
-  version = "0.6";
+  version = "0.6-unstable-2025-10-02";
 
   src = fetchFromGitHub {
     owner = "LekKit";
     repo = "RVVM";
-    rev = "v${version}";
-    sha256 = "sha256-5nSlKyWDAx0EeKFzzwP5+99XuJz9BHXEF1WNkRMLa9U=";
+    rev = "2247f2dca3955f22d651118d5a50e853cc77b780";
+    sha256 = "sha256-gwyG/rV5Fv2dhFhD4P2+SPHSmmhH7mvTk6i///UClyg=";
   };
 
-  buildInputs =
-    [ ]
-    ++ lib.optionals enableSDL [ SDL2 ]
-    ++ lib.optionals enableX11 [
-      libX11
-      libXext
-    ];
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs = [
+    SDL2
+    libX11
+    libXext
+    libxkbcommon
+    wayland
+  ];
 
   enableParallelBuilding = true;
 
@@ -51,10 +41,9 @@ stdenv.mkDerivation rec {
   ];
 
   makeFlags = [
+    "USE_SDL=2"
     "PREFIX=$(out)"
-  ]
-  ++ lib.optional enableSDL "USE_SDL=2" # Use SDL2 instead of SDL1
-  ++ lib.optional (!enableSDL && !enableX11) "USE_FB=0";
+  ];
 
   meta = with lib; {
     homepage = "https://github.com/LekKit/RVVM";
