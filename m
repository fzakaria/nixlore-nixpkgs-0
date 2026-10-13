From: "Ryan Hendrickson" <ryan.hendrickson@alum.mit.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openjfx{17,21,25}: fix media playing
Date: Tue, 13 Oct 2026 21:17:00 +0000
Message-ID: <573774.patch.40000008f2a5@nixpkgs.nixlore.dev>
In-Reply-To: <573774@nixpkgs.nixlore.dev>
References: <573774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573774/commits/40000008f2a5f2657938d9758b8fa52d428a4d3a
X-GitHub-Login: rhendric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../disable-dynamic-avcodec-version-detection.patch   | 11 +++++++++++
 pkgs/by-name/op/openjfx/package.nix                   |  9 +++++++++
 2 files changed, 20 insertions(+)
 create mode 100644 pkgs/by-name/op/openjfx/disable-dynamic-avcodec-version-detection.patch

diff --git a/pkgs/by-name/op/openjfx/disable-dynamic-avcodec-version-detection.patch b/pkgs/by-name/op/openjfx/disable-dynamic-avcodec-version-detection.patch
new file mode 100644
index 000000000000..ff81a436658d
--- /dev/null
+++ b/pkgs/by-name/op/openjfx/disable-dynamic-avcodec-version-detection.patch
@@ -0,0 +1,11 @@
+--- a/modules/javafx.media/src/main/native/gstreamer/gstreamer-lite/gstreamer/gst/gstregistry.c
++++ b/modules/javafx.media/src/main/native/gstreamer/gstreamer-lite/gstreamer/gst/gstregistry.c
+@@ -1479,7 +1479,7 @@
+ 
+   for (gstlite_plugins_list_index = 0; gstlite_plugins_list[gstlite_plugins_list_index] != NULL; gstlite_plugins_list_index++) {
+     filename_partial = g_build_filename (path, gstlite_plugins_list[gstlite_plugins_list_index], NULL);
+-#ifdef LINUX
++#if 0
+     if (g_str_has_suffix(filename_partial, "libavplugin")) { // Check libav version and load correspondent module.
+       int plugin_version = 0;
+       // Look for libavcodec and check its version to figure out if it is
diff --git a/pkgs/by-name/op/openjfx/package.nix b/pkgs/by-name/op/openjfx/package.nix
index ac82d293d33c..f85c2fe81fbc 100644
--- a/pkgs/by-name/op/openjfx/package.nix
+++ b/pkgs/by-name/op/openjfx/package.nix
@@ -112,6 +112,15 @@ stdenv.mkDerivation {
         extraPrefix = "modules/javafx.web/src/main/native/";
         hash = "sha256-W/sYyzrE12kEA993bfru6igiBdkyRtMiKBRjJqXN97g=";
       })
+    ]
+    ++ lib.optionals withMedia [
+      # This disables functionality that attempts to dlopen a bunch of
+      # different versions of libavcodec.so, in order to detect which version
+      # is available. Under Nix, this is both unnecessary (because the correct
+      # version is already linked by store path) and broken (because in the
+      # general case, none of the versions are found, which effectively
+      # disables media playing in javafx.media).
+      ./disable-dynamic-avcodec-version-detection.patch
     ];
 
   nativeBuildInputs = [
