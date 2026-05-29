From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] azimuth: 1.0.3 -> 1.0.4
Date: Fri, 29 May 2026 17:59:40 +0000
Message-ID: <525664.patch.8d0855c02d95@nixpkgs.nixlore.dev>
In-Reply-To: <525664@nixpkgs.nixlore.dev>
References: <525664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525664/commits/8d0855c02d95bd8c5a7c072d1d22e1a2fd233289
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Marcin Serwin <marcin@serwin.dev>
---
 pkgs/by-name/az/azimuth/package.nix | 35 ++++++++++++++++-------------
 1 file changed, 20 insertions(+), 15 deletions(-)

diff --git a/pkgs/by-name/az/azimuth/package.nix b/pkgs/by-name/az/azimuth/package.nix
index 4b54eee406df..ab5634674e8e 100644
--- a/pkgs/by-name/az/azimuth/package.nix
+++ b/pkgs/by-name/az/azimuth/package.nix
@@ -3,44 +3,49 @@
   stdenv,
   fetchFromGitHub,
   libGL,
-  SDL,
+  SDL2,
   which,
+  pkg-config,
   installTool ? false,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "azimuth";
-  version = "1.0.3";
+  version = "1.0.4";
 
   src = fetchFromGitHub {
     owner = "mdsteele";
     repo = "azimuth";
-    rev = "v${finalAttrs.version}";
-    sha256 = "1znfvpmqiixd977jv748glk5zc4cmhw5813zp81waj07r9b0828r";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-N5Ahetw/zOXDrEiR1umQNF6i3yeawavoLceiU+xD//g=";
   };
 
-  nativeBuildInputs = [ which ];
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [
+    pkg-config
+    which
+  ];
+
   buildInputs = [
     libGL
-    SDL
+    SDL2
   ];
 
   env.NIX_CFLAGS_COMPILE = toString [ "-Wno-error=maybe-uninitialized" ];
 
-  preConfigure = ''
-    substituteInPlace data/azimuth.desktop \
-      --replace Exec=azimuth "Exec=$out/bin/azimuth" \
-      --replace "Version=%AZ_VERSION_NUMBER" "Version=${finalAttrs.version}"
-  '';
-
   makeFlags = [
     "BUILDTYPE=release"
-    "INSTALLDIR=$(out)"
-  ]
-  ++ (if installTool then [ "INSTALLTOOL=true" ] else [ "INSTALLTOOL=false" ]);
+    "PREFIX=${placeholder "out"}"
+    "INSTALLTOOL=${if installTool then "true" else "false"}"
+  ];
 
   enableParallelBuilding = true;
 
+  doCheck = true;
+  checkTarget = "test";
+
   meta = {
     description = "Metroidvania game using only vectorial graphic";
     mainProgram = "azimuth";
