From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/32] farstream: move to pkgs/by-name
Date: Mon, 12 Jan 2026 16:31:36 +0000
Message-ID: <479415.patch.4d10ab62ebe2@nixpkgs.nixlore.dev>
In-Reply-To: <479415@nixpkgs.nixlore.dev>
References: <479415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479415/commits/4d10ab62ebe2ea5497dbd97482e1c8c6b8361a0b
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 pkgs/by-name/fa/farstream/package.nix         | 64 +++++++++++++++++
 .../libraries/farstream/default.nix           | 68 -------------------
 pkgs/top-level/all-packages.nix               | 11 ---
 3 files changed, 64 insertions(+), 79 deletions(-)
 create mode 100644 pkgs/by-name/fa/farstream/package.nix
 delete mode 100644 pkgs/development/libraries/farstream/default.nix

diff --git a/pkgs/by-name/fa/farstream/package.nix b/pkgs/by-name/fa/farstream/package.nix
new file mode 100644
index 000000000000..43549ba0b0c9
--- /dev/null
+++ b/pkgs/by-name/fa/farstream/package.nix
@@ -0,0 +1,64 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  fetchpatch,
+  buildPackages,
+  libnice,
+  pkg-config,
+  gst_all_1,
+  gupnp-igd,
+  gobject-introspection,
+  python3,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "farstream";
+  version = "0.2.9";
+
+  outputs = [
+    "out"
+    "dev"
+  ];
+
+  src = fetchurl {
+    url = "https://www.freedesktop.org/software/farstream/releases/farstream/${pname}-${version}.tar.gz";
+    sha256 = "0yzlh9jf47a3ir40447s7hlwp98f9yr8z4gcm0vjwz6g6cj12zfb";
+  };
+
+  patches = [
+    # Fix build with newer gnumake.
+    (fetchpatch {
+      url = "https://gitlab.freedesktop.org/farstream/farstream/-/commit/54987d44.diff";
+      sha256 = "02pka68p2j1wg7768rq7afa5wl9xv82wp86q7izrmwwnxdmz4zyg";
+    })
+  ];
+
+  buildInputs = [
+    libnice
+    gupnp-igd
+    libnice
+  ];
+
+  nativeBuildInputs = [
+    pkg-config
+    buildPackages.autoreconfHook269
+    gobject-introspection
+    python3
+  ];
+
+  propagatedBuildInputs = with gst_all_1; [
+    gstreamer
+    gst-plugins-base
+    gst-plugins-good
+    gst-plugins-bad
+    gst-libav
+  ];
+
+  meta = {
+    homepage = "https://www.freedesktop.org/wiki/Software/Farstream";
+    description = "Audio/Video Communications Framework formely known as farsight";
+    platforms = lib.platforms.unix;
+    license = lib.licenses.lgpl21;
+  };
+}
diff --git a/pkgs/development/libraries/farstream/default.nix b/pkgs/development/libraries/farstream/default.nix
deleted file mode 100644
index d1432913b256..000000000000
--- a/pkgs/development/libraries/farstream/default.nix
+++ /dev/null
@@ -1,68 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  fetchpatch,
-  libnice,
-  pkg-config,
-  autoreconfHook,
-  gstreamer,
-  gst-plugins-base,
-  gupnp-igd,
-  gobject-introspection,
-  gst-plugins-good,
-  gst-plugins-bad,
-  gst-libav,
-  python3,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "farstream";
-  version = "0.2.9";
-
-  outputs = [
-    "out"
-    "dev"
-  ];
-
-  src = fetchurl {
-    url = "https://www.freedesktop.org/software/farstream/releases/farstream/${pname}-${version}.tar.gz";
-    sha256 = "0yzlh9jf47a3ir40447s7hlwp98f9yr8z4gcm0vjwz6g6cj12zfb";
-  };
-
-  patches = [
-    # Fix build with newer gnumake.
-    (fetchpatch {
-      url = "https://gitlab.freedesktop.org/farstream/farstream/-/commit/54987d44.diff";
-      sha256 = "02pka68p2j1wg7768rq7afa5wl9xv82wp86q7izrmwwnxdmz4zyg";
-    })
-  ];
-
-  buildInputs = [
-    libnice
-    gupnp-igd
-    libnice
-  ];
-
-  nativeBuildInputs = [
-    pkg-config
-    autoreconfHook
-    gobject-introspection
-    python3
-  ];
-
-  propagatedBuildInputs = [
-    gstreamer
-    gst-plugins-base
-    gst-plugins-good
-    gst-plugins-bad
-    gst-libav
-  ];
-
-  meta = {
-    homepage = "https://www.freedesktop.org/wiki/Software/Farstream";
-    description = "Audio/Video Communications Framework formely known as farsight";
-    platforms = lib.platforms.unix;
-    license = lib.licenses.lgpl21;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9ade9c35105b..aca1dd68fcb6 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6719,17 +6719,6 @@ with pkgs;
   factor-lang-0_101 = factorPackages-0_101.factor-lang;
   factor-lang = factor-lang-0_101;
 
-  farstream = callPackage ../development/libraries/farstream {
-    inherit (gst_all_1)
-      gstreamer
-      gst-plugins-base
-      gst-plugins-good
-      gst-plugins-bad
-      gst-libav
-      ;
-    autoreconfHook = buildPackages.autoreconfHook269;
-  };
-
   inherit (callPackage ../development/libraries/ffmpeg { })
     ffmpeg_4
     ffmpeg_4-headless
