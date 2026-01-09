From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wrapWithXFileSearchPathHook: move to top-level from xorg:
Date: Fri, 09 Jan 2026 18:21:22 +0000
Message-ID: <478483.patch.706609434788@nixpkgs.nixlore.dev>
In-Reply-To: <478483@nixpkgs.nixlore.dev>
References: <478483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478483/commits/70660943478844e3e1f72069350de73d31a6d29a
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../wrapWithXFileSearchPathHook/package.nix   | 28 ++++++++++++++++++
 pkgs/servers/x11/xorg/default.nix             |  2 ++
 .../x11/xorg/generate-expr-from-tarballs.pl   |  2 ++
 pkgs/servers/x11/xorg/overrides.nix           | 29 -------------------
 4 files changed, 32 insertions(+), 29 deletions(-)
 create mode 100644 pkgs/by-name/wr/wrapWithXFileSearchPathHook/package.nix

diff --git a/pkgs/by-name/wr/wrapWithXFileSearchPathHook/package.nix b/pkgs/by-name/wr/wrapWithXFileSearchPathHook/package.nix
new file mode 100644
index 000000000000..aaf2c326aa05
--- /dev/null
+++ b/pkgs/by-name/wr/wrapWithXFileSearchPathHook/package.nix
@@ -0,0 +1,28 @@
+{
+  makeBinaryWrapper,
+  makeSetupHook,
+  writeScript,
+  xbitmaps,
+}:
+
+makeSetupHook
+  {
+    name = "wrapWithXFileSearchPathHook";
+    propagatedBuildInputs = [ makeBinaryWrapper ];
+  }
+  (
+    writeScript "wrapWithXFileSearchPathHook.sh" ''
+      wrapWithXFileSearchPath() {
+        paths=(
+          "$out/share/X11/%T/%N"
+          "$out/include/X11/%T/%N"
+          "${xbitmaps}/include/X11/%T/%N"
+        )
+        for exe in $out/bin/*; do
+          wrapProgram "$exe" \
+            --suffix XFILESEARCHPATH : $(IFS=:; echo "''${paths[*]}")
+        done
+      }
+      postInstallHooks+=(wrapWithXFileSearchPath)
+    ''
+  )
diff --git a/pkgs/servers/x11/xorg/default.nix b/pkgs/servers/x11/xorg/default.nix
index 79141d56bf1e..761789bdd4eb 100644
--- a/pkgs/servers/x11/xorg/default.nix
+++ b/pkgs/servers/x11/xorg/default.nix
@@ -110,6 +110,7 @@
   transset,
   util-macros,
   viewres,
+  wrapWithXFileSearchPathHook,
   x11perf,
   xauth,
   xbacklight,
@@ -199,6 +200,7 @@ self: with self; {
     smproxy
     transset
     viewres
+    wrapWithXFileSearchPathHook
     x11perf
     xauth
     xbacklight
diff --git a/pkgs/servers/x11/xorg/generate-expr-from-tarballs.pl b/pkgs/servers/x11/xorg/generate-expr-from-tarballs.pl
index 9c2c32c17c80..48145068c566 100755
--- a/pkgs/servers/x11/xorg/generate-expr-from-tarballs.pl
+++ b/pkgs/servers/x11/xorg/generate-expr-from-tarballs.pl
@@ -442,6 +442,7 @@ print OUT <<EOF;
   transset,
   util-macros,
   viewres,
+  wrapWithXFileSearchPathHook,
   x11perf,
   xauth,
   xbacklight,
@@ -531,6 +532,7 @@ self: with self; {
     smproxy
     transset
     viewres
+    wrapWithXFileSearchPathHook
     x11perf
     xauth
     xbacklight
diff --git a/pkgs/servers/x11/xorg/overrides.nix b/pkgs/servers/x11/xorg/overrides.nix
index f09cbb0b800f..ac5fed739bcf 100644
--- a/pkgs/servers/x11/xorg/overrides.nix
+++ b/pkgs/servers/x11/xorg/overrides.nix
@@ -80,35 +80,6 @@ let
 in
 self: super:
 {
-  wrapWithXFileSearchPathHook = callPackage (
-    {
-      makeBinaryWrapper,
-      makeSetupHook,
-      writeScript,
-    }:
-    makeSetupHook
-      {
-        name = "wrapWithXFileSearchPathHook";
-        propagatedBuildInputs = [ makeBinaryWrapper ];
-      }
-      (
-        writeScript "wrapWithXFileSearchPathHook.sh" ''
-          wrapWithXFileSearchPath() {
-            paths=(
-              "$out/share/X11/%T/%N"
-              "$out/include/X11/%T/%N"
-              "${xorg.xbitmaps}/include/X11/%T/%N"
-            )
-            for exe in $out/bin/*; do
-              wrapProgram "$exe" \
-                --suffix XFILESEARCHPATH : $(IFS=:; echo "''${paths[*]}")
-            done
-          }
-          postInstallHooks+=(wrapWithXFileSearchPath)
-        ''
-      )
-  ) { };
-
   mkfontdir = xorg.mkfontscale;
 
   xf86inputevdev = super.xf86inputevdev.overrideAttrs (attrs: {
