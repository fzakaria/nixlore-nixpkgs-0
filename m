From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mission-center: 1.0.2 -> 1.1.0
Date: Tue, 02 Dec 2025 12:33:49 +0000
Message-ID: <467106.patch.47780825f322@nixpkgs.nixlore.dev>
In-Reply-To: <467106@nixpkgs.nixlore.dev>
References: <467106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467106/commits/47780825f3225f61089d958703660a00e80ccbb8
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff:
https://gitlab.com/mission-center-devs/mission-center/-/compare/v1.0.2...v1.1.0?from_project_id=44426042

Changelog:
https://gitlab.com/mission-center-devs/mission-center/-/wikis/Release-Notes/v1.1.0
(cherry picked from commit e3bfbc18b1a6a64f120f022c4f9eede4a49ea17e)
---
 pkgs/by-name/mi/mission-center/package.nix | 25 ++++++++++++++++------
 1 file changed, 18 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/mi/mission-center/package.nix b/pkgs/by-name/mi/mission-center/package.nix
index b550d756f38e..8053f85768fd 100644
--- a/pkgs/by-name/mi/mission-center/package.nix
+++ b/pkgs/by-name/mi/mission-center/package.nix
@@ -4,7 +4,9 @@
   fetchFromGitHub,
   fetchFromGitLab,
   rustPlatform,
+  systemdMinimal,
   symlinkJoin,
+
   # nativeBuildInputs
   blueprint-compiler,
   cargo,
@@ -17,6 +19,7 @@
   python3,
   rustc,
   wrapGAppsHook4,
+
   # buildInputs
   appstream-glib,
   cairo,
@@ -35,11 +38,14 @@
   sqlite,
   udev,
   wayland,
+
+  # tests
+  versionCheckHook,
+
   # magpie wrapper
   addDriverRunpath,
   libGL,
   vulkan-loader,
-  versionCheckHook,
 }:
 
 # UPDATE PROCESS:
@@ -59,20 +65,20 @@ let
   nvtop = fetchFromGitHub {
     owner = "Syllo";
     repo = "nvtop";
-    rev = "73291884d926445e499d6b9b71cb7a9bdbc7c393";
-    hash = "sha256-8iChT55L2NSnHg8tLIry0rgi/4966MffShE0ib+2ywc=";
+    rev = "339ee0b10a64ec51f43d27357b0068a40f16e9e4";
+    hash = "sha256-QxGP6lHbjS7GAQGWUnxFdrYgxBVhtuk5CzS2EUVFjOs=";
   };
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "mission-center";
-  version = "1.0.2";
+  version = "1.1.0";
 
   src = fetchFromGitLab {
     owner = "mission-center-devs";
     repo = "mission-center";
     tag = "v${finalAttrs.version}";
     fetchSubmodules = true;
-    hash = "sha256-TvrYwuJR03mvPc8oXBx6GClOLc+r5kblaOj0uaLwbwE=";
+    hash = "sha256-KETaCjKTxEvh3tgLzJw5PLJHAQivqXhGYcluvFhGGd8=";
   };
 
   postPatch =
@@ -106,6 +112,11 @@ stdenv.mkDerivation (finalAttrs: {
     # Patch the shebang of this python script called at build time
     + ''
       patchShebangs $SRC_MAGPIE_DIR/platform-linux/hwdb/generate_hwdb.py
+    ''
+    # Inject the absolute path to the udevadm binary in magpie's source code
+    + ''
+      substituteInPlace subprojects/magpie/platform-linux/src/memory.rs \
+        --replace-fail "udevadm" "${lib.getExe' systemdMinimal "udevadm"}"
     '';
 
   cargoDeps = symlinkJoin {
@@ -113,13 +124,13 @@ stdenv.mkDerivation (finalAttrs: {
     paths = [
       (rustPlatform.fetchCargoVendor {
         inherit (finalAttrs) pname version src;
-        hash = "sha256-1Bcxp0EuHbJrLQIb2STLNIL2BM2eOgL8ftx4g1o/JY4=";
+        hash = "sha256-XS+/gpCMIqDgFR6AjuT2q+p+85GklUuRhKWzaBfQjZg=";
       })
       (rustPlatform.fetchCargoVendor {
         pname = "${finalAttrs.pname}-magpie";
         inherit (finalAttrs) version src;
         sourceRoot = "${finalAttrs.src.name}/subprojects/magpie";
-        hash = "sha256-ouY9zSQ7csAqPzQrbWGtCTB9ECVBKOUX78K5SiqTTxg=";
+        hash = "sha256-9YZ2dgIaq0AtS8QsIC/0cJlELIy/UbOvulgZFL/qRRs=";
       })
     ];
   };
