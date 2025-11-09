From: "Gabe Venberg" <gabevenberg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kicad: add option to disable STEP compression.
Date: Sun, 09 Nov 2025 13:34:06 +0000
Message-ID: <460055.patch.5b6ebbcd364a@nixpkgs.nixlore.dev>
In-Reply-To: <460055@nixpkgs.nixlore.dev>
References: <460055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460055/commits/5b6ebbcd364a6366617d9718b4eb3ca03372cb40
X-GitHub-Login: gabevenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

step file compression into stpZ breaks compatibility with non-nixos
Kicad installations
https://github.com/NixOS/nixpkgs/issues/450219#issuecomment-3456394475.

While disabling it altogether would break caching, adding a package
option to disable it at least gives users the ability to manually build
a more compatible version of Kicad.
---
 pkgs/by-name/ki/kicad/libraries.nix | 5 +++--
 pkgs/by-name/ki/kicad/package.nix   | 3 ++-
 2 files changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ki/kicad/libraries.nix b/pkgs/by-name/ki/kicad/libraries.nix
index c0026d382dc8..5a4504e1120d 100644
--- a/pkgs/by-name/ki/kicad/libraries.nix
+++ b/pkgs/by-name/ki/kicad/libraries.nix
@@ -3,6 +3,7 @@
   stdenv,
   cmake,
   libSrc,
+  compressStep,
   stepreduce,
   parallel,
   zip,
@@ -27,9 +28,9 @@ let
 
       postInstall =
         lib.optionalString (name == "packages3d") ''
-          find $out -type f -name '*.step' | parallel 'stepreduce {} {} && zip -9 {.}.stpZ {} && rm {}'
+          find $out -type f -name '*.step' | parallel 'stepreduce {} {} ${lib.optionalString compressStep "&& zip -9 {.}.stpZ {} && rm {}"}'
         ''
-        + lib.optionalString (name == "footprints") ''
+        + lib.optionalString ((name == "footprints") && compressStep) ''
           grep -rl '\.step' $out | xargs sed -i 's/\.step/.stpZ/g'
         '';
 
diff --git a/pkgs/by-name/ki/kicad/package.nix b/pkgs/by-name/ki/kicad/package.nix
index 284c39c69cb4..80b1acb7b60e 100644
--- a/pkgs/by-name/ki/kicad/package.nix
+++ b/pkgs/by-name/ki/kicad/package.nix
@@ -23,6 +23,7 @@
 
   pname ? "kicad",
   stable ? true,
+  compressStep ? true,
   testing ? false,
   withNgspice ? !stdenv.hostPlatform.isDarwin,
   libngspice,
@@ -177,7 +178,7 @@ in
 stdenv.mkDerivation rec {
 
   # Common libraries, referenced during runtime, via the wrapper.
-  passthru.libraries = callPackages ./libraries.nix { inherit libSrc; };
+  passthru.libraries = callPackages ./libraries.nix { inherit libSrc compressStep; };
   passthru.callPackage = newScope { inherit addonPath python3; };
   base = callPackage ./base.nix {
     inherit stable testing;
