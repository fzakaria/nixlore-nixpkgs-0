From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/16] highscore: 0-unstable-2026-02-01 -> 0-unstable-2026-12-02, update libhighscore and cores
Date: Thu, 03 Dec 2026 17:16:55 +0000
Message-ID: <597118.patch.78f478b1e958@nixpkgs.nixlore.dev>
In-Reply-To: <597118@nixpkgs.nixlore.dev>
References: <597118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597118/commits/78f478b1e9583b266f152f08404192e7f514afee
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/hi/highscore-bsnes/package.nix   |  6 ++---
 .../by-name/hi/highscore-mednafen/package.nix |  6 ++---
 pkgs/by-name/hi/highscore-melonds/package.nix |  6 ++---
 pkgs/by-name/hi/highscore-mgba/package.nix    |  7 +++---
 .../hi/highscore-mupen64plus/package.nix      |  8 ++++---
 .../by-name/hi/highscore-nestopia/package.nix |  6 ++---
 .../hi/highscore-prosystem/package.nix        |  6 ++---
 pkgs/by-name/hi/highscore-sameboy/package.nix |  6 ++---
 pkgs/by-name/hi/highscore-stella/package.nix  |  7 +++---
 .../cores-dir-from-envvar.patch               | 18 +++++++--------
 .../hi/highscore-unwrapped/package.nix        | 23 +++++++++++--------
 pkgs/by-name/hi/highscore/package.nix         |  5 ++++
 pkgs/by-name/li/libhighscore/package.nix      | 15 ++++++------
 13 files changed, 65 insertions(+), 54 deletions(-)

diff --git a/pkgs/by-name/hi/highscore-bsnes/package.nix b/pkgs/by-name/hi/highscore-bsnes/package.nix
index aed6e11ce5bd..6cf30d0b4066 100644
--- a/pkgs/by-name/hi/highscore-bsnes/package.nix
+++ b/pkgs/by-name/hi/highscore-bsnes/package.nix
@@ -9,13 +9,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "highscore-bsnes";
-  version = "0-unstable-2026-05-27";
+  version = "0-unstable-2026-12-02";
 
   src = fetchFromGitHub {
     owner = "highscore-emu";
     repo = "bsnes";
-    rev = "d4ced9599ac8ffcd006104783c5e7e7e6a1d5a29";
-    hash = "sha256-F9YELVKl/6rBOHaec79kSZ+/6fewbFVBZW8HNGr8ts4=";
+    rev = "28e0cfe79442b2da1132304d257c40ff2a8f4ae1";
+    hash = "sha256-75pfUyIW9VQjjFgXwqeBCcDqrgAX8Y5EH//Zc59k3O4=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/bsnes";
diff --git a/pkgs/by-name/hi/highscore-mednafen/package.nix b/pkgs/by-name/hi/highscore-mednafen/package.nix
index e3c70a929641..c14467b0020f 100644
--- a/pkgs/by-name/hi/highscore-mednafen/package.nix
+++ b/pkgs/by-name/hi/highscore-mednafen/package.nix
@@ -14,13 +14,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "highscore-mednafen";
-  version = "0-unstable-2026-05-22";
+  version = "0-unstable-2026-11-25";
 
   src = fetchFromGitHub {
     owner = "highscore-emu";
     repo = "mednafen-highscore";
-    rev = "e13c337a2cde6d5304f2a33311447280ef206a7a";
-    hash = "sha256-nwvOkL1RzqXCqMFiDuSvNhgmujvxFYpdp4OScvEmppI=";
+    rev = "9d4367a85b62a35096f066a16704855dd4264d7f";
+    hash = "sha256-q0AGpJiyy4gerTXzPbWVTiiU8d2LMOM2qiSNk34JN/I=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/highscore";
diff --git a/pkgs/by-name/hi/highscore-melonds/package.nix b/pkgs/by-name/hi/highscore-melonds/package.nix
index b985246dea66..fd1ab8ec0e49 100644
--- a/pkgs/by-name/hi/highscore-melonds/package.nix
+++ b/pkgs/by-name/hi/highscore-melonds/package.nix
@@ -11,13 +11,13 @@
 
 stdenv.mkDerivation {
   pname = "highscore-melonds";
-  version = "0-unstable-2026-05-07";
+  version = "0-unstable-2026-11-25";
 
   src = fetchFromGitHub {
     owner = "highscore-emu";
     repo = "melonDS";
-    rev = "003d0545edbfed3f0385177a800e3e1304845fed";
-    hash = "sha256-t8MedX/IpBYrUQJ5qmT7e8O9mTlL2i/CpWBx0vIsUag=";
+    rev = "8e2895b0f5acd2a20ead373592816452e2ee0e54";
+    hash = "sha256-pZ7JhoYXqJju+y3FC3cYwyP0jT9NnJ0V5hmyXCkPgqE=";
   };
 
   strictDeps = true;
diff --git a/pkgs/by-name/hi/highscore-mgba/package.nix b/pkgs/by-name/hi/highscore-mgba/package.nix
index f349d043bdff..05bf5dffa3e1 100644
--- a/pkgs/by-name/hi/highscore-mgba/package.nix
+++ b/pkgs/by-name/hi/highscore-mgba/package.nix
@@ -10,13 +10,13 @@
 
 stdenv.mkDerivation {
   pname = "highscore-mgba";
-  version = "0-unstable-2026-06-19";
+  version = "0-unstable-2026-12-02";
 
   src = fetchFromGitHub {
     owner = "highscore-emu";
     repo = "mgba";
-    rev = "cd3561415f98421e3369c47d6da1baca2bc85f75";
-    hash = "sha256-Ek76XTB5y/COiiOCz4v11+TqMus2qrngoVsdya6lJ6k=";
+    rev = "fd43d9183f1c382feee4ce32ce8037a744163e05";
+    hash = "sha256-3z4zK2boY5uuBhCsDixV65lMt/nZ/IuZy71HJEuVrOo=";
   };
 
   outputs = [
@@ -53,6 +53,7 @@ stdenv.mkDerivation {
     (lib.cmakeBool "BUILD_SDL" false)
     (lib.cmakeBool "BUILD_HIGHSCORE" true)
     (lib.cmakeBool "SKIP_LIBRARY" true)
+    (lib.cmakeBool "M_CORE_GB" false)
   ];
 
   passthru.updateScript = unstableGitUpdater {
diff --git a/pkgs/by-name/hi/highscore-mupen64plus/package.nix b/pkgs/by-name/hi/highscore-mupen64plus/package.nix
index bf51bd613105..78c82afd01c2 100644
--- a/pkgs/by-name/hi/highscore-mupen64plus/package.nix
+++ b/pkgs/by-name/hi/highscore-mupen64plus/package.nix
@@ -5,6 +5,7 @@
   meson,
   ninja,
   pkg-config,
+  libGL,
   libhighscore,
   mupen64plus,
   unstableGitUpdater,
@@ -12,13 +13,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "highscore-mupen64plus";
-  version = "0-unstable-2026-04-11";
+  version = "0-unstable-2026-10-28";
 
   src = fetchFromGitHub {
     owner = "highscore-emu";
     repo = "mupen64plus-highscore";
-    rev = "9654f94da5ab382e4257c26c9a26cbab4fe6b43f";
-    hash = "sha256-oE7yDKYxDz4WTrttOLHY8zvHw0Xnu1ERfBjAOeqkSOQ=";
+    rev = "2a9b0fc2fb7a570ea6ffe88ed44640f2f53e07dd";
+    hash = "sha256-mh5lqz6+NWeOe62RVjng8plp+K4AgutynY+T2ORSjS0=";
   };
 
   postPatch = ''
@@ -34,6 +35,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = [
+    libGL
     libhighscore
     mupen64plus
   ];
diff --git a/pkgs/by-name/hi/highscore-nestopia/package.nix b/pkgs/by-name/hi/highscore-nestopia/package.nix
index 6b7723cc68f9..436a554ed4a1 100644
--- a/pkgs/by-name/hi/highscore-nestopia/package.nix
+++ b/pkgs/by-name/hi/highscore-nestopia/package.nix
@@ -11,13 +11,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "highscore-nestopia";
-  version = "0-unstable-2026-05-31";
+  version = "0-unstable-2026-11-02";
 
   src = fetchFromGitLab {
     owner = "highscore-emu";
     repo = "nestopia";
-    rev = "ef344470ab045b3ab94c91b287ecc647df0e60f7";
-    hash = "sha256-70aaHudrB72k87jOtIt+mJ27cUOqcrYIJ9PFT57xPdw=";
+    rev = "261623ec5f085eba20ce233d8f3dac91a43ae87b";
+    hash = "sha256-wUe2NXZuGuBi34ckpTKmnp06Q0grQQ4rlzRaHf/eP+A=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/highscore";
diff --git a/pkgs/by-name/hi/highscore-prosystem/package.nix b/pkgs/by-name/hi/highscore-prosystem/package.nix
index 103cfb5760d9..5bb2240b51a8 100644
--- a/pkgs/by-name/hi/highscore-prosystem/package.nix
+++ b/pkgs/by-name/hi/highscore-prosystem/package.nix
@@ -11,13 +11,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "highscore-prosystem";
-  version = "0-unstable-2026-05-16";
+  version = "0-unstable-2026-10-09";
 
   src = fetchFromGitLab {
     owner = "highscore-emu";
     repo = "prosystem";
-    rev = "c371e250cc01b8be99955671b93d4e3769535e05";
-    hash = "sha256-XTOOfcJo5/T6JtirG0wH7LTdjBoNzdaxNKqFkhc9RO8=";
+    rev = "4eacaf79a9e29bc58fcfd32cc4869248f2a0a4b6";
+    hash = "sha256-1Hf7WSapRy6v097/sq5SmTnJZC++6NDnBxxMa77ODq4=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/highscore";
diff --git a/pkgs/by-name/hi/highscore-sameboy/package.nix b/pkgs/by-name/hi/highscore-sameboy/package.nix
index 5bb467f2eb35..17b10566c76d 100644
--- a/pkgs/by-name/hi/highscore-sameboy/package.nix
+++ b/pkgs/by-name/hi/highscore-sameboy/package.nix
@@ -12,13 +12,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "highscore-sameboy";
-  version = "0-unstable-2026-06-16";
+  version = "0-unstable-2026-11-10";
 
   src = fetchFromGitHub {
     owner = "highscore-emu";
     repo = "SameBoy";
-    rev = "10703e58fde906df5cd80b81a104b959880bed42";
-    hash = "sha256-jpMY40f3xUMl2ZJPH815F0hRqnYiEtm17KYHHLVk4jk=";
+    rev = "b2edaeafd76563e90d098e600f942883b79d549c";
+    hash = "sha256-K7TYHu7xuyJ+RhOkSzikGqA36mik5sg/xl+Z5KjL5AY=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/highscore";
diff --git a/pkgs/by-name/hi/highscore-stella/package.nix b/pkgs/by-name/hi/highscore-stella/package.nix
index 7a11fe7c7ef2..e41933de69e2 100644
--- a/pkgs/by-name/hi/highscore-stella/package.nix
+++ b/pkgs/by-name/hi/highscore-stella/package.nix
@@ -11,13 +11,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "highscore-stella";
-  version = "0-unstable-2026-06-01";
+  version = "0-unstable-2026-10-10";
 
   src = fetchFromGitHub {
     owner = "highscore-emu";
     repo = "stella";
-    rev = "f1572c44150d1e772e4d1f4e6ff4284ac8609905";
-    hash = "sha256-ly5jkz6LewoZXon2z77EdPnnGqnp4cbTQQuJsRffuxg=";
+    rev = "c22c18be95998137338822b8c964d37e305d268f";
+    hash = "sha256-zMbkuHKZHHwiQGdHem0LcD0VqJI8UEvspYRGvkAhips=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/src/os/highscore";
@@ -40,6 +40,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   passthru.updateScript = unstableGitUpdater {
     hardcodeZeroVersion = true;
+    branch = "highscore-stable"; # Used by upstream's Flatpak
   };
 
   meta = {
diff --git a/pkgs/by-name/hi/highscore-unwrapped/cores-dir-from-envvar.patch b/pkgs/by-name/hi/highscore-unwrapped/cores-dir-from-envvar.patch
index 5c728842924c..84d2b7d72c88 100644
--- a/pkgs/by-name/hi/highscore-unwrapped/cores-dir-from-envvar.patch
+++ b/pkgs/by-name/hi/highscore-unwrapped/cores-dir-from-envvar.patch
@@ -1,7 +1,7 @@
-diff --git a/shared/config.vapi b/shared/config.vapi
+diff --git a/src/config.vapi b/src/config.vapi
 index 1b0d8d7..e25bfbc 100644
---- a/shared/config.vapi
-+++ b/shared/config.vapi
+--- a/src/config.vapi
++++ b/src/config.vapi
 @@ -9,7 +9,6 @@ namespace Config {
      public const string VERSION_SUFFIX;
      public const string VCS_TAG;
@@ -10,12 +10,12 @@ index 1b0d8d7..e25bfbc 100644
      public const string DATA_DIR;
      public const string RUNNER_PATH;
  }
-diff --git a/src/core-register.vala b/src/core-register.vala
-index 892aca7..2485cc7 100644
---- a/src/core-register.vala
-+++ b/src/core-register.vala
-@@ -15,7 +15,7 @@ public class Highscore.CoreRegister : Object {
-         suggested_cores = new HashTable<string, SuggestedCore?> (str_hash, str_equal);
+diff --git a/src/core-registry.vala b/src/core-registry.vala
+index bd8a2ab..28f29c8 100644
+--- a/src/core-registry.vala
++++ b/src/core-registry.vala
+@@ -16,7 +16,7 @@ public class Highscore.CoreRegistry : Object {
+         suggested_cores = new HashTable<Hs.Platform, SuggestedCore?> (direct_hash, direct_equal);
  
          try {
 -            scan_directory (File.new_for_path (Config.CORES_DIR));
diff --git a/pkgs/by-name/hi/highscore-unwrapped/package.nix b/pkgs/by-name/hi/highscore-unwrapped/package.nix
index fb5e1fea6e8a..b9e476bea513 100644
--- a/pkgs/by-name/hi/highscore-unwrapped/package.nix
+++ b/pkgs/by-name/hi/highscore-unwrapped/package.nix
@@ -23,8 +23,9 @@
   sqlite,
   libGL,
   libepoxy,
-  libpulseaudio,
-  SDL2,
+  vulkan-headers,
+  vulkan-loader,
+  gst_all_1,
   librsvg,
   libmirage,
   feedbackd,
@@ -33,13 +34,13 @@
 
 let
   libmanette-1-alpha = libmanette.overrideAttrs (prev: {
-    version = "0.2.13-unstable-2025-10-10";
+    version = "0.2.13-unstable-2026-09-17";
     src = fetchFromGitLab {
       domain = "gitlab.gnome.org";
       owner = "GNOME";
       repo = "libmanette";
-      rev = "9b1b45e2aa3221938cd23e5f87a79b69e1996f64";
-      hash = "sha256-4Vinc3sBU2PJmOZUOrod6AJbRq6W2nNLcC//FVHGuhg=";
+      rev = "df135be41fd40d3f1cded6197eee6f52dd2779dd";
+      hash = "sha256-okkjNwvecOgg9xtJAN+CuBUtHyunhBy8v/CALQ+C/R0=";
     };
 
     buildInputs = prev.buildInputs ++ [ libadwaita ];
@@ -47,14 +48,14 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "highscore-unwrapped";
-  version = "0-unstable-2026-02-01";
+  version = "0-unstable-2026-12-02";
 
   src = fetchFromGitLab {
     domain = "gitlab.gnome.org";
     owner = "World";
     repo = "highscore";
-    rev = "281d8e1d7d9abaa8452b869d1d52d4a933a00d26";
-    hash = "sha256-HQD8Dge/nSvIDgiekCxHzCmRl4cO98Er8X24ZoP8OiQ=";
+    rev = "82150dac67d38ec44737d2b7e0c8353dc711469e";
+    hash = "sha256-VuCgTDbFgGhQ1mia2Rt8l8zY6tHGFaxYEv47/glDLJE=";
   };
 
   patches = [
@@ -99,8 +100,10 @@ stdenv.mkDerivation (finalAttrs: {
     sqlite
     libGL
     libepoxy
-    libpulseaudio
-    SDL2
+    vulkan-headers
+    vulkan-loader
+    gst_all_1.gstreamer
+    gst_all_1.gst-plugins-base
     librsvg
     libmirage
     feedbackd
diff --git a/pkgs/by-name/hi/highscore/package.nix b/pkgs/by-name/hi/highscore/package.nix
index 37edf28e56c7..14da2d46f4cd 100644
--- a/pkgs/by-name/hi/highscore/package.nix
+++ b/pkgs/by-name/hi/highscore/package.nix
@@ -5,6 +5,7 @@
   feedbackd,
   librsvg,
   glycin-loaders,
+  gst_all_1,
   highscore-unwrapped,
   highscore-bsnes,
   highscore-mednafen,
@@ -47,6 +48,10 @@ symlinkJoin {
     feedbackd
     # For GDK_PIXBUF_MODULE_FILE
     librsvg
+    # For GST_PLUGIN_SYSTEM_PATH_1_0, used to play sound
+    gst_all_1.gstreamer
+    gst_all_1.gst-plugins-base
+    gst_all_1.gst-plugins-good
   ];
 
   dontWrapGApps = true;
diff --git a/pkgs/by-name/li/libhighscore/package.nix b/pkgs/by-name/li/libhighscore/package.nix
index 89e0e2aa6fa8..6a70a2d9f281 100644
--- a/pkgs/by-name/li/libhighscore/package.nix
+++ b/pkgs/by-name/li/libhighscore/package.nix
@@ -1,7 +1,7 @@
 {
   lib,
   stdenv,
-  fetchFromGitLab,
+  fetchFromCodeberg,
   meson,
   ninja,
   pkg-config,
@@ -13,14 +13,13 @@
 
 stdenv.mkDerivation {
   pname = "libhighscore";
-  version = "0-unstable-2026-04-01";
+  version = "0-unstable-2026-12-02";
 
-  src = fetchFromGitLab {
-    domain = "gitlab.gnome.org";
-    owner = "alicem";
+  src = fetchFromCodeberg {
+    owner = "alice-m";
     repo = "libhighscore";
-    rev = "a2fcebc004be977f45ecbe40e94a85d0c1690f43";
-    hash = "sha256-npJDapediUTpDgevwfsEskEWSObPD/0ERFL0JWzAvM0=";
+    rev = "ee5cd6d54fbd458affb68e0cead221ecb08954b6";
+    hash = "sha256-Y5VsZucHYeGY6xB8ahK3Ls/H27IUL6JJGv8fhMfM16I=";
   };
 
   nativeBuildInputs = [
@@ -43,7 +42,7 @@ stdenv.mkDerivation {
 
   meta = {
     description = "Interface for porting emulators to Highscore";
-    homepage = "https://gitlab.gnome.org/alicem/libhighscore";
+    homepage = "https://codeberg.org/alice-m/libhighscore";
     license = lib.licenses.lgpl21Plus;
     maintainers = with lib.maintainers; [
       chuangzhu
