From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/12] sweethome3d: open .sh3d files from the desktop
Date: Tue, 10 Nov 2026 21:26:54 +0000
Message-ID: <586416.patch.432acf9b635d@nixpkgs.nixlore.dev>
In-Reply-To: <586416@nixpkgs.nixlore.dev>
References: <586416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586416/commits/432acf9b635de9b9d2cf4e5e5cdd308e299be8ba
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sw/sweethome3d/linux.nix            | 5 ++++-
 pkgs/by-name/sw/sweethome3d/sweethome3d-mime.xml | 8 ++++++++
 2 files changed, 12 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/by-name/sw/sweethome3d/sweethome3d-mime.xml

diff --git a/pkgs/by-name/sw/sweethome3d/linux.nix b/pkgs/by-name/sw/sweethome3d/linux.nix
index 0a7c787c81b9..6822fa40a20e 100644
--- a/pkgs/by-name/sw/sweethome3d/linux.nix
+++ b/pkgs/by-name/sw/sweethome3d/linux.nix
@@ -67,7 +67,9 @@ stdenv.mkDerivation {
       desktopName = "Sweet Home 3D";
       icon = "sweethome3d";
       comment = meta.description;
-      exec = meta.mainProgram;
+      exec = "${meta.mainProgram} %f";
+      mimeTypes = [ "application/x-sweet-home-3d" ];
+      startupWMClass = "com-eteks-sweethome3d-SweetHome3DBootstrap";
       genericName = "Computer Aided (Interior) Design";
       categories = [
         "Graphics"
@@ -120,6 +122,7 @@ stdenv.mkDerivation {
 
     mkdir -p $out/bin $out/share/java
     cp install/SweetHome3D-${version}.jar $out/share/java/.
+    install -Dm644 ${./sweethome3d-mime.xml} $out/share/mime/packages/sweethome3d.xml
 
     ${installIcons "sweethome3d" icons}
 
diff --git a/pkgs/by-name/sw/sweethome3d/sweethome3d-mime.xml b/pkgs/by-name/sw/sweethome3d/sweethome3d-mime.xml
new file mode 100644
index 000000000000..a216bb5ae1f8
--- /dev/null
+++ b/pkgs/by-name/sw/sweethome3d/sweethome3d-mime.xml
@@ -0,0 +1,8 @@
+<?xml version="1.0" encoding="UTF-8"?>
+<mime-info xmlns="http://www.freedesktop.org/standards/shared-mime-info">
+  <mime-type type="application/x-sweet-home-3d">
+    <comment>Sweet Home 3D home</comment>
+    <sub-class-of type="application/zip"/>
+    <glob pattern="*.sh3d"/>
+  </mime-type>
+</mime-info>
