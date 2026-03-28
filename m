From: "Oleksii Filonenko" <github@brightone.cloud>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] losslesscut-bin: fix darwin builds
Date: Sat, 28 Mar 2026 21:42:32 +0000
Message-ID: <504504.patch.62adb5a599e2@nixpkgs.nixlore.dev>
In-Reply-To: <504504@nixpkgs.nixlore.dev>
References: <504504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504504/commits/62adb5a599e25a0b003a35d3e3715a83dd7cb8ea
X-GitHub-Login: fxzzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lo/losslesscut-bin/build-from-dmg.nix | 11 +++++------
 1 file changed, 5 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/lo/losslesscut-bin/build-from-dmg.nix b/pkgs/by-name/lo/losslesscut-bin/build-from-dmg.nix
index 7ac0dc35587c..ca09b2893b61 100644
--- a/pkgs/by-name/lo/losslesscut-bin/build-from-dmg.nix
+++ b/pkgs/by-name/lo/losslesscut-bin/build-from-dmg.nix
@@ -2,7 +2,7 @@
   lib,
   stdenvNoCC,
   fetchurl,
-  _7zz,
+  undmg,
   pname,
   version,
   hash,
@@ -20,17 +20,16 @@ stdenvNoCC.mkDerivation {
     inherit hash;
   };
 
-  nativeBuildInputs = [ _7zz ];
+  nativeBuildInputs = [ undmg ];
 
-  sourceRoot = "LosslessCut.app";
+  sourceRoot = ".";
 
   installPhase = ''
     runHook preInstall
     mkdir -p "$out/Applications"
-    cd ..
-    mv "$sourceRoot" "$out/Applications"
+    cp -r LosslessCut.app "$out/Applications"
     mkdir -p "$out/bin"
-    ln -s "$out/Applications/$(basename "$sourceRoot")/Contents/MacOS/LosslessCut" "$out/bin/losslesscut"
+    ln -s "$out/Applications/LosslessCut.app/Contents/MacOS/LosslessCut" "$out/bin/losslesscut"
     runHook postInstall
   '';
 
