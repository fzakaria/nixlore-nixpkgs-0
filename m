From: "Benjamin Sparks" <b.sparks@alugha.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] units: fix build
Date: Thu, 01 Jan 2026 23:50:54 +0000
Message-ID: <476075.patch.9891c4107706@nixpkgs.nixlore.dev>
In-Reply-To: <476075@nixpkgs.nixlore.dev>
References: <476075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476075/commits/9891c41077062850c8456b6794947aecbba06159
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix GCC15 changes related to zero-parameter prototypes
Add bison to nativeBuildInputs
---
 pkgs/by-name/un/units/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/un/units/package.nix b/pkgs/by-name/un/units/package.nix
index bea3a448ed0b..3a0699447c43 100644
--- a/pkgs/by-name/un/units/package.nix
+++ b/pkgs/by-name/un/units/package.nix
@@ -1,6 +1,7 @@
 {
   lib,
   fetchurl,
+  bison,
   python3,
   readline,
   stdenv,
@@ -27,6 +28,8 @@ stdenv.mkDerivation (finalAttrs: {
     "man"
   ];
 
+  nativeBuildInputs = [ bison ];
+
   buildInputs = [
     readline
   ]
@@ -34,6 +37,9 @@ stdenv.mkDerivation (finalAttrs: {
     pythonEnv
   ];
 
+  # Matches AUR PKGBuild change for unbreaking builds GCC15
+  env.NIX_CFLAGS_COMPILE = "-std=gnu17";
+
   prePatch = lib.optionalString enableCurrenciesUpdater ''
     substituteInPlace units_cur \
       --replace "#!/usr/bin/env python" ${pythonEnv}/bin/python
