From: "Bill Thiede" <git@xinu.tv>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] camset: vendor numpy >=2.3 patch
Date: Wed, 28 Jan 2026 18:12:14 +0000
Message-ID: <484806.patch.0130f08813c7@nixpkgs.nixlore.dev>
In-Reply-To: <484806@nixpkgs.nixlore.dev>
References: <484806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484806/commits/0130f08813c720e263924e378937abc8d4c50e9e
X-GitHub-Login: wathiede
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Address review feedback by vendoring the unmerged upstream patch locally
instead of fetching it at build time
---
 pkgs/by-name/ca/camset/fix-numpy-2.3.patch | 22 ++++++++++++++++++++++
 pkgs/by-name/ca/camset/package.nix         |  7 +------
 2 files changed, 23 insertions(+), 6 deletions(-)
 create mode 100644 pkgs/by-name/ca/camset/fix-numpy-2.3.patch

diff --git a/pkgs/by-name/ca/camset/fix-numpy-2.3.patch b/pkgs/by-name/ca/camset/fix-numpy-2.3.patch
new file mode 100644
index 000000000000..a9d1d745d4c9
--- /dev/null
+++ b/pkgs/by-name/ca/camset/fix-numpy-2.3.patch
@@ -0,0 +1,22 @@
+From 61e500c661cc6f2d5095a380be719c10c0f77c61 Mon Sep 17 00:00:00 2001
+From: limes007 <39467727+limes007@users.noreply.github.com>
+Date: Wed, 17 Sep 2025 11:02:57 +0200
+Subject: [PATCH] bugfix for numpy >2.3
+
+---
+ camset/cam_window.py | 2 +-
+ 1 file changed, 1 insertion(+), 1 deletion(-)
+
+diff --git a/camset/cam_window.py b/camset/cam_window.py
+index 7eac4ae..f709634 100644
+--- a/camset/cam_window.py
++++ b/camset/cam_window.py
+@@ -68,7 +68,7 @@ def show_frame(self):
+             # TODO: resizing video and window this way is very cpu intensive for large resolutions, should be improved or removed
+             frame = cv2.resize(frame, dim, interpolation = cv2.INTER_CUBIC)
+             frame = cv2.cvtColor(frame, cv2.COLOR_BGR2RGB) # needed for proper color representation in gtk
+-            pixbuf = GdkPixbuf.Pixbuf.new_from_data(frame.tostring(),
++            pixbuf = GdkPixbuf.Pixbuf.new_from_data(frame.tobytes(),
+                                                 GdkPixbuf.Colorspace.RGB,
+                                                 False,
+                                                 8,
diff --git a/pkgs/by-name/ca/camset/package.nix b/pkgs/by-name/ca/camset/package.nix
index 4aefbac95707..08f3ba4eb477 100644
--- a/pkgs/by-name/ca/camset/package.nix
+++ b/pkgs/by-name/ca/camset/package.nix
@@ -7,7 +7,6 @@
   v4l-utils,
   wrapGAppsHook3,
   lib,
-  fetchpatch,
 }:
 
 python3Packages.buildPythonApplication {
@@ -23,11 +22,7 @@ python3Packages.buildPythonApplication {
   };
   patches = [
     # remove when https://github.com/azeam/camset/pull/30 merged
-    (fetchpatch {
-      url = "https://github.com/azeam/camset/commit/61e500c661cc6f2d5095a380be719c10c0f77c61.patch";
-      name = "fix-numpy-2.3";
-      hash = "sha256-FEoxwJSAV/pxtMkCuzdRLjrdbsp7ZNXiMlBtEAK9IJs=";
-    })
+    ./fix-numpy-2.3.patch
   ];
 
   build-system = with python3Packages; [ setuptools ];
