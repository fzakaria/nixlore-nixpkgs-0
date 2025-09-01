From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] android-translation-layer: 0-unstable-2025-07-14 -> 0-unstable-2025-08-06
Date: Mon, 01 Sep 2025 11:23:14 +0000
Message-ID: <439150.patch.0b84d12a7f17@nixpkgs.nixlore.dev>
In-Reply-To: <439150@nixpkgs.nixlore.dev>
References: <439150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439150/commits/0b84d12a7f17d1c5bcc116096af45ca71e2ad615
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../an/android-translation-layer/add-gio-unix-dep.patch     | 6 +++---
 pkgs/by-name/an/android-translation-layer/package.nix       | 6 +++---
 2 files changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/an/android-translation-layer/add-gio-unix-dep.patch b/pkgs/by-name/an/android-translation-layer/add-gio-unix-dep.patch
index dfac46ada366..2be2e07123b8 100644
--- a/pkgs/by-name/an/android-translation-layer/add-gio-unix-dep.patch
+++ b/pkgs/by-name/an/android-translation-layer/add-gio-unix-dep.patch
@@ -1,13 +1,13 @@
 diff --git a/meson.build b/meson.build
-index 8f525118..658cd9e5 100644
+index ba8027c2..fb21e317 100644
 --- a/meson.build
 +++ b/meson.build
-@@ -178,7 +178,7 @@ libtranslationlayer_so = shared_library('translation_layer_main', [
+@@ -171,7 +171,7 @@ libtranslationlayer_so = shared_library('translation_layer_main', [
                                                                          extra_deps,
                                                                    	dependency('gtk4', version: '>=4.14'), dependency('gl'), dependency('egl'), dependency('wayland-client'), dependency('jni'),
                                                                    	dependency('libportal'), dependency('sqlite3'), dependency('libavcodec', version: '>=59'), dependency('libdrm'),
 -                                                                  	dependency('gudev-1.0'), dependency('libswscale'), dependency('webkitgtk-6.0'),
 +                                                                  	dependency('gudev-1.0'), dependency('libswscale'), dependency('webkitgtk-6.0'), dependency('gio-unix-2.0'),
-                                                                   	libandroidfw_dep, wayland_protos_dep
+                                                                         libart_dep, wayland_protos_dep
                                                                    ],
                                                                    link_with: [ libandroid_so ],
diff --git a/pkgs/by-name/an/android-translation-layer/package.nix b/pkgs/by-name/an/android-translation-layer/package.nix
index 6542e9ebd9c7..0116658b90d2 100644
--- a/pkgs/by-name/an/android-translation-layer/package.nix
+++ b/pkgs/by-name/an/android-translation-layer/package.nix
@@ -29,13 +29,13 @@
 
 stdenv.mkDerivation {
   pname = "android-translation-layer";
-  version = "0-unstable-2025-07-14";
+  version = "0-unstable-2025-08-06";
 
   src = fetchFromGitLab {
     owner = "android_translation_layer";
     repo = "android_translation_layer";
-    rev = "828f779c4f7170f608047c500d6d3b64b480df7f";
-    hash = "sha256-1KYZWlzES3tbskqvA8qSQCegE0uLTLCq4q2CX6uix4o=";
+    rev = "d52985a6df81d73a8f6dfbdee337f7ff90b724cb";
+    hash = "sha256-fJ8S04YucoCzHiIQdiQd+Il0YGNFsOkSiGWjZKNMTIM=";
   };
 
   patches = [
