From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gmrender-resurrect: migrate to by-name
Date: Sun, 12 Apr 2026 00:19:43 +0000
Message-ID: <509137.patch.9d397fe1910c@nixpkgs.nixlore.dev>
In-Reply-To: <509137@nixpkgs.nixlore.dev>
References: <509137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509137/commits/9d397fe1910cf6f7e6cdc3b4f9f119c4403743f1
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/gm/gmrender-resurrect/package.nix | 72 +++++++++++++++++++
 .../networking/gmrender-resurrect/default.nix | 67 -----------------
 pkgs/top-level/all-packages.nix               | 11 ---
 3 files changed, 72 insertions(+), 78 deletions(-)
 create mode 100644 pkgs/by-name/gm/gmrender-resurrect/package.nix
 delete mode 100644 pkgs/tools/networking/gmrender-resurrect/default.nix

diff --git a/pkgs/by-name/gm/gmrender-resurrect/package.nix b/pkgs/by-name/gm/gmrender-resurrect/package.nix
new file mode 100644
index 000000000000..cff98c690b52
--- /dev/null
+++ b/pkgs/by-name/gm/gmrender-resurrect/package.nix
@@ -0,0 +1,72 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  autoreconfHook,
+  pkg-config,
+  makeWrapper,
+  gst_all_1,
+  libupnp,
+}:
+
+let
+  version = "0.3.1";
+
+  inherit (gst_all_1)
+    gstreamer
+    gst-plugins-base
+    gst-plugins-good
+    gst-plugins-bad
+    gst-plugins-ugly
+    gst-libav
+    ;
+
+  pluginPath = lib.makeSearchPathOutput "lib" "lib/gstreamer-1.0" [
+    gstreamer
+    gst-plugins-base
+    gst-plugins-good
+    gst-plugins-bad
+    gst-plugins-ugly
+    gst-libav
+  ];
+
+in
+stdenv.mkDerivation {
+  pname = "gmrender-resurrect";
+  inherit version;
+
+  src = fetchFromGitHub {
+    owner = "hzeller";
+    repo = "gmrender-resurrect";
+    rev = "v${version}";
+    sha256 = "sha256-e8X/Ab4E6FmPpbRx4y8UZbuPTFaq2hz4Ye8dbKTqGUc=";
+  };
+
+  buildInputs = [
+    gstreamer
+    libupnp
+  ];
+  nativeBuildInputs = [
+    autoreconfHook
+    pkg-config
+    makeWrapper
+  ];
+
+  postInstall = ''
+    for prog in "$out/bin/"*; do
+        wrapProgram "$prog" --suffix GST_PLUGIN_SYSTEM_PATH_1_0 : "${pluginPath}"
+    done
+  '';
+
+  meta = {
+    description = "Resource efficient UPnP/DLNA renderer, optimal for Raspberry Pi, CuBox or a general MediaServer";
+    mainProgram = "gmediarender";
+    homepage = "https://github.com/hzeller/gmrender-resurrect";
+    license = lib.licenses.gpl2Plus;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [
+      koral
+      hzeller
+    ];
+  };
+}
diff --git a/pkgs/tools/networking/gmrender-resurrect/default.nix b/pkgs/tools/networking/gmrender-resurrect/default.nix
deleted file mode 100644
index b1416829eb39..000000000000
--- a/pkgs/tools/networking/gmrender-resurrect/default.nix
+++ /dev/null
@@ -1,67 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  autoreconfHook,
-  pkg-config,
-  makeWrapper,
-  gstreamer,
-  gst-plugins-base,
-  gst-plugins-good,
-  gst-plugins-bad,
-  gst-plugins-ugly,
-  gst-libav,
-  libupnp,
-}:
-
-let
-  version = "0.3.1";
-
-  pluginPath = lib.makeSearchPathOutput "lib" "lib/gstreamer-1.0" [
-    gstreamer
-    gst-plugins-base
-    gst-plugins-good
-    gst-plugins-bad
-    gst-plugins-ugly
-    gst-libav
-  ];
-in
-stdenv.mkDerivation {
-  pname = "gmrender-resurrect";
-  inherit version;
-
-  src = fetchFromGitHub {
-    owner = "hzeller";
-    repo = "gmrender-resurrect";
-    rev = "v${version}";
-    sha256 = "sha256-e8X/Ab4E6FmPpbRx4y8UZbuPTFaq2hz4Ye8dbKTqGUc=";
-  };
-
-  buildInputs = [
-    gstreamer
-    libupnp
-  ];
-  nativeBuildInputs = [
-    autoreconfHook
-    pkg-config
-    makeWrapper
-  ];
-
-  postInstall = ''
-    for prog in "$out/bin/"*; do
-        wrapProgram "$prog" --suffix GST_PLUGIN_SYSTEM_PATH_1_0 : "${pluginPath}"
-    done
-  '';
-
-  meta = {
-    description = "Resource efficient UPnP/DLNA renderer, optimal for Raspberry Pi, CuBox or a general MediaServer";
-    mainProgram = "gmediarender";
-    homepage = "https://github.com/hzeller/gmrender-resurrect";
-    license = lib.licenses.gpl2Plus;
-    platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [
-      koral
-      hzeller
-    ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b248a673f435..23738570f1df 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2281,17 +2281,6 @@ with pkgs;
 
   gitlab-workhorse = callPackage ../by-name/gi/gitlab/gitlab-workhorse { };
 
-  gmrender-resurrect = callPackage ../tools/networking/gmrender-resurrect {
-    inherit (gst_all_1)
-      gstreamer
-      gst-plugins-base
-      gst-plugins-good
-      gst-plugins-bad
-      gst-plugins-ugly
-      gst-libav
-      ;
-  };
-
   gnome-panel-with-modules = callPackage ../by-name/gn/gnome-panel/wrapper.nix { };
 
   dapl = callPackage ../development/interpreters/dzaima-apl {
