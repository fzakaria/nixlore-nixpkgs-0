From: "Moritz Hedtke" <Moritz.Hedtke@t-online.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/26] wip
Date: Sun, 28 Sep 2025 16:08:03 +0000
Message-ID: <446934.patch.7c7a253a5492@nixpkgs.nixlore.dev>
In-Reply-To: <446934@nixpkgs.nixlore.dev>
References: <446934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446934/commits/7c7a253a54926d833752322ded53d0bed872e164
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/ponytail/package.nix | 66 ++++------------------------
 1 file changed, 8 insertions(+), 58 deletions(-)

diff --git a/pkgs/by-name/po/ponytail/package.nix b/pkgs/by-name/po/ponytail/package.nix
index 1f89eb426fb4..77613b3900e8 100644
--- a/pkgs/by-name/po/ponytail/package.nix
+++ b/pkgs/by-name/po/ponytail/package.nix
@@ -2,20 +2,8 @@
   lib,
   buildPythonPackage,
   python,
-  pygobject3,
-  pyatspi,
-  pycairo,
-  at-spi2-core,
-  gobject-introspection,
-  gtk3,
-  gsettings-desktop-schemas,
-  fetchurl,
-  dbus,
-  xvfb-run,
-  wrapGAppsHook3,
   fetchPypi,
   setuptools,
-  gnome-ponytail-daemon,
 }:
 
 buildPythonPackage rec {
@@ -31,56 +19,18 @@ buildPythonPackage rec {
     hash = "sha256-0DvrYN/UP7SFNcVeh+3nuBUumiizFS+TAjFApu1oIIM=";
   };
 
-  patchPhase = ''
-    echo 'dependencies = [
-      "gi",
-      "pygobject3",
-    ]' >> pyproject.toml
-    cat pyproject.toml
-  '';
-
-  patches = [ ./nix-support.patch ];
-
   nativeBuildInputs = [
-    gobject-introspection
-    dbus
-    xvfb-run
-    wrapGAppsHook3
     setuptools
-  ]; # for setup hooks
-  propagatedBuildInputs = [
-    gnome-ponytail-daemon
-    at-spi2-core
-    gtk3
-    pygobject3
-    pyatspi
-    pycairo
   ];
 
-  checkPhase = ''
-    runHook preCheck
-    export XDG_DATA_DIRS=${gsettings-desktop-schemas}/share/gsettings-schemas/${gsettings-desktop-schemas.name}:$XDG_DATA_DIRS
-    # export NO_AT_BRIDGE=1
-    gsettings set org.gnome.desktop.interface toolkit-accessibility true
-    xvfb-run -s '-screen 0 800x600x24' dbus-run-session \
-      --config-file=${dbus}/share/dbus-1/session.conf \
-      ${python.interpreter} nix_run_setup test
-    runHook postCheck
-  '';
-
-  dontWrapGApps = true;
-
-  preFixup = ''
-    makeWrapperArgs+=("''${gappsWrapperArgs[@]}")
-  '';
-
-  # TODO: Tests require accessibility
-  doCheck = false;
+  propagatedBuildInputs = [
+  ];
 
-  meta = {
-    description = "GUI test tool and automation framework that uses Accessibility technologies to communicate with desktop applications";
-    homepage = "https://gitlab.com/dogtail/dogtail";
-    license = lib.licenses.gpl2Only;
-    maintainers = [ ];
+  meta = with lib; {
+    description = "Sort of a bridge for dogtail for GNOME on Wayland";
+    mainProgram = "gnome-ponytail-daemo";
+    homepage = "https://gitlab.gnome.org/ofourdan/gnome-ponytail-daemon";
+    license = licenses.gpl2Plus;
+    maintainers = with maintainers; [ ];
   };
 }
