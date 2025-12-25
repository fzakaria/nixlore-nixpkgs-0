From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gst_all_1.gst-plugins-good: Fix linking to aalib on ppc64
Date: Thu, 25 Dec 2025 12:49:03 +0000
Message-ID: <474092.patch.2140f392b82b@nixpkgs.nixlore.dev>
In-Reply-To: <474092@nixpkgs.nixlore.dev>
References: <474092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474092/commits/2140f392b82b131c6e61adcbdb8cf9f4f71ea377
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../good/1001-gst-plugins-good-Fix-aalib-ppc64.patch | 12 ++++++++++++
 .../development/libraries/gstreamer/good/default.nix |  4 ++++
 2 files changed, 16 insertions(+)
 create mode 100644 pkgs/development/libraries/gstreamer/good/1001-gst-plugins-good-Fix-aalib-ppc64.patch

diff --git a/pkgs/development/libraries/gstreamer/good/1001-gst-plugins-good-Fix-aalib-ppc64.patch b/pkgs/development/libraries/gstreamer/good/1001-gst-plugins-good-Fix-aalib-ppc64.patch
new file mode 100644
index 000000000000..88f0bc9e364f
--- /dev/null
+++ b/pkgs/development/libraries/gstreamer/good/1001-gst-plugins-good-Fix-aalib-ppc64.patch
@@ -0,0 +1,12 @@
+diff '--color=auto' -ruN a/ext/aalib/meson.build b/ext/aalib/meson.build
+--- a/ext/aalib/meson.build	2025-08-07 20:06:46.000000000 +0200
++++ b/ext/aalib/meson.build	2025-12-16 03:37:14.470649713 +0100
+@@ -38,7 +38,7 @@
+       c_args : gst_plugins_good_args,
+       link_args : noseh_link_args,
+       include_directories : [configinc],
+-      dependencies : [gstvideo_dep, gstbase_dep, libaa_dep],
++      dependencies : [gstvideo_dep, gstbase_dep, libaa_dep, libm],
+       install : true,
+       install_dir : plugins_install_dir
+     )
diff --git a/pkgs/development/libraries/gstreamer/good/default.nix b/pkgs/development/libraries/gstreamer/good/default.nix
index 1089c7e8a9cc..bec27b598cc4 100644
--- a/pkgs/development/libraries/gstreamer/good/default.nix
+++ b/pkgs/development/libraries/gstreamer/good/default.nix
@@ -91,6 +91,10 @@ stdenv.mkDerivation (finalAttrs: {
     (replaceVars ./souploader.diff {
       nixLibSoup3Path = "${lib.getLib libsoup_3}/lib";
     })
+
+    # Linking against static aalib needs libm
+    # TODO submit upstream
+    ./1001-gst-plugins-good-Fix-aalib-ppc64.patch
   ];
 
   strictDeps = true;
