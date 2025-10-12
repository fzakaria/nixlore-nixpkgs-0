From: "Can H. Tartanoglu" <gpg@rotas.mozmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] switcheroo-control: 2.6 -> 3.0
Date: Sun, 12 Oct 2025 08:44:34 +0000
Message-ID: <451270.patch.78d5efc47b46@nixpkgs.nixlore.dev>
In-Reply-To: <451270@nixpkgs.nixlore.dev>
References: <451270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451270/commits/78d5efc47b46799c06ff3a0cc2d306badd365e45
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/sw/switcheroo-control/package.nix | 31 ++++++++++++++-----
 1 file changed, 23 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/sw/switcheroo-control/package.nix b/pkgs/by-name/sw/switcheroo-control/package.nix
index 6908bf61073a..b00ede45646f 100644
--- a/pkgs/by-name/sw/switcheroo-control/package.nix
+++ b/pkgs/by-name/sw/switcheroo-control/package.nix
@@ -2,17 +2,22 @@
   lib,
   ninja,
   meson,
+  libdrm,
   fetchFromGitLab,
   systemd,
   libgudev,
   pkg-config,
   glib,
   python3Packages,
+  wrapGAppsNoGuiHook,
 }:
 
-python3Packages.buildPythonApplication rec {
+let
+  version = "3.0";
+in
+python3Packages.buildPythonApplication {
   pname = "switcheroo-control";
-  version = "2.6";
+  inherit version;
 
   format = "other";
 
@@ -20,18 +25,27 @@ python3Packages.buildPythonApplication rec {
     domain = "gitlab.freedesktop.org";
     owner = "hadess";
     repo = "switcheroo-control";
-    rev = version;
-    hash = "sha256-F+5HhMxM8pcnAGmVBARKWNCL0rIEzHW/jsGHHqYZJug=";
+    tag = version;
+    hash = "sha256-7P0o8fBYe4izRmNL7DimUSJfzj13KXW9we6c/A2iNo8=";
   };
 
   nativeBuildInputs = [
     ninja
     meson
     pkg-config
+    wrapGAppsNoGuiHook
   ];
 
+  dontWrapGApps = true;
+
+  # Arguments to be passed to `makeWrapper`, only used by buildPython*
+  preFixup = ''
+    makeWrapperArgs+=("''${gappsWrapperArgs[@]}")
+  '';
+
   buildInputs = [
     systemd
+    libdrm
     libgudev
     glib
   ];
@@ -43,15 +57,16 @@ python3Packages.buildPythonApplication rec {
   mesonFlags = [
     "-Dsystemdsystemunitdir=${placeholder "out"}/etc/systemd/system"
     "-Dhwdbdir=${placeholder "out"}/etc/udev/hwdb.d"
+    "-Drulesdir=${placeholder "out"}/lib/udev/rules.d"
   ];
 
-  meta = {
+  meta = with lib; {
     description = "D-Bus service to check the availability of dual-GPU";
     mainProgram = "switcherooctl";
     homepage = "https://gitlab.freedesktop.org/hadess/switcheroo-control/";
     changelog = "https://gitlab.freedesktop.org/hadess/switcheroo-control/-/blob/${version}/NEWS";
-    license = lib.licenses.gpl3Plus;
-    maintainers = [ ];
-    platforms = lib.platforms.linux;
+    license = licenses.gpl3;
+    maintainers = with lib.maintainers; [ caniko ];
+    platforms = platforms.linux;
   };
 }
