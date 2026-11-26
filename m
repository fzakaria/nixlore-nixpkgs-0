From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] tkmm: don't register desktop entry at runtime
Date: Thu, 26 Nov 2026 20:16:30 +0000
Message-ID: <593813.patch.30b723ffe2fb@nixpkgs.nixlore.dev>
In-Reply-To: <593813@nixpkgs.nixlore.dev>
References: <593813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593813/commits/30b723ffe2fb5bee8359890610bb580bf256efe1
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tk/tkmm/package.nix   | 12 +++++++++---
 pkgs/by-name/tk/tkmm/tkmm-tkcl.xml |  9 +++++++++
 2 files changed, 18 insertions(+), 3 deletions(-)
 create mode 100644 pkgs/by-name/tk/tkmm/tkmm-tkcl.xml

diff --git a/pkgs/by-name/tk/tkmm/package.nix b/pkgs/by-name/tk/tkmm/package.nix
index 0050e1f1020d..0c09d65c5b07 100644
--- a/pkgs/by-name/tk/tkmm/package.nix
+++ b/pkgs/by-name/tk/tkmm/package.nix
@@ -24,8 +24,8 @@ buildDotnetModule (finalAttrs: {
   };
 
   postPatch = ''
-    substituteInPlace src/Tkmm.Core/Helpers/DesktopEntryHelper.cs \
-      --replace-fail 'return Environment.ProcessPath;' "return \"$out/bin/Tkmm\";"
+    substituteInPlace src/Tkmm/Program.cs \
+      --replace-fail 'DesktopEntryHelper.TryRegisterUriSchemeHandler();' ""
   '';
 
   selfContainedBuild = true;
@@ -54,17 +54,23 @@ buildDotnetModule (finalAttrs: {
 
   postInstall = ''
     install -D distribution/appimage/tkmm.svg $out/share/icons/hicolor/scalable/apps/tkmm.svg
+    install -D distribution/appimage/tkmm.svg $out/share/icons/hicolor/scalable/mimetypes/application-x-tkcl.svg
+    install -Dm644 ${./tkmm-tkcl.xml} $out/share/mime/packages/tkmm-tkcl.xml
   '';
 
   desktopItems = [
     (makeDesktopItem {
       name = "Tears of the Kingdom Mod Manager";
-      exec = "Tkmm";
+      exec = "Tkmm %u";
       icon = "tkmm";
       desktopName = "TKMM";
       categories = [
         "Game"
       ];
+      mimeTypes = [
+        "application/x-tkcl"
+        "x-scheme-handler/tkmm"
+      ];
       comment = "Tears of the Kingdom Mod Manager";
     })
   ];
diff --git a/pkgs/by-name/tk/tkmm/tkmm-tkcl.xml b/pkgs/by-name/tk/tkmm/tkmm-tkcl.xml
new file mode 100644
index 000000000000..8ab28cb3ee41
--- /dev/null
+++ b/pkgs/by-name/tk/tkmm/tkmm-tkcl.xml
@@ -0,0 +1,9 @@
+<?xml version="1.0" encoding="UTF-8"?>
+<mime-info xmlns="http://www.freedesktop.org/standards/shared-mime-info">
+  <mime-type type="application/x-tkcl">
+    <comment>TKMM Package</comment>
+    <icon name="application-x-tkcl"/>
+    <glob pattern="*.tkcl"/>
+    <glob pattern="*.TKCL"/>
+  </mime-type>
+</mime-info>
