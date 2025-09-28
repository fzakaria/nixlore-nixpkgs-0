From: "Moritz Hedtke" <Moritz.Hedtke@t-online.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/26] wip
Date: Sun, 28 Sep 2025 16:08:02 +0000
Message-ID: <446934.patch.f5dd01177983@nixpkgs.nixlore.dev>
In-Reply-To: <446934@nixpkgs.nixlore.dev>
References: <446934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446934/commits/f5dd0117798352f9d0bd4209747fa74b3a7c70c4
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../gn/gnome-ponytail-daemon/package.nix      |  2 +-
 pkgs/by-name/po/ponytail/package.nix          | 86 +++++++++++++++++++
 .../python-modules/dogtail/default.nix        |  2 +
 3 files changed, 89 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/by-name/po/ponytail/package.nix

diff --git a/pkgs/by-name/gn/gnome-ponytail-daemon/package.nix b/pkgs/by-name/gn/gnome-ponytail-daemon/package.nix
index 1153e3a47bc1..11f9004992d9 100644
--- a/pkgs/by-name/gn/gnome-ponytail-daemon/package.nix
+++ b/pkgs/by-name/gn/gnome-ponytail-daemon/package.nix
@@ -13,7 +13,7 @@
 
 stdenv.mkDerivation rec {
   pname = "gnome-ponytail-daemon";
-  version = "0.0.11";
+  version = "0.0.12-dev";
 
   src = fetchFromGitLab {
     domain = "gitlab.gnome.org";
diff --git a/pkgs/by-name/po/ponytail/package.nix b/pkgs/by-name/po/ponytail/package.nix
new file mode 100644
index 000000000000..1f89eb426fb4
--- /dev/null
+++ b/pkgs/by-name/po/ponytail/package.nix
@@ -0,0 +1,86 @@
+{
+  lib,
+  buildPythonPackage,
+  python,
+  pygobject3,
+  pyatspi,
+  pycairo,
+  at-spi2-core,
+  gobject-introspection,
+  gtk3,
+  gsettings-desktop-schemas,
+  fetchurl,
+  dbus,
+  xvfb-run,
+  wrapGAppsHook3,
+  fetchPypi,
+  setuptools,
+  gnome-ponytail-daemon,
+}:
+
+buildPythonPackage rec {
+  pname = "ponytail";
+  version = "0.0.12-dev";
+  pyproject = true;
+
+  src = fetchFromGitLab {
+    domain = "gitlab.gnome.org";
+    owner = "ofourdan";
+    repo = "gnome-ponytail-daemon";
+    rev = "9dd3bda1816de216219232b8f6baec9f2d423ec6";
+    hash = "sha256-0DvrYN/UP7SFNcVeh+3nuBUumiizFS+TAjFApu1oIIM=";
+  };
+
+  patchPhase = ''
+    echo 'dependencies = [
+      "gi",
+      "pygobject3",
+    ]' >> pyproject.toml
+    cat pyproject.toml
+  '';
+
+  patches = [ ./nix-support.patch ];
+
+  nativeBuildInputs = [
+    gobject-introspection
+    dbus
+    xvfb-run
+    wrapGAppsHook3
+    setuptools
+  ]; # for setup hooks
+  propagatedBuildInputs = [
+    gnome-ponytail-daemon
+    at-spi2-core
+    gtk3
+    pygobject3
+    pyatspi
+    pycairo
+  ];
+
+  checkPhase = ''
+    runHook preCheck
+    export XDG_DATA_DIRS=${gsettings-desktop-schemas}/share/gsettings-schemas/${gsettings-desktop-schemas.name}:$XDG_DATA_DIRS
+    # export NO_AT_BRIDGE=1
+    gsettings set org.gnome.desktop.interface toolkit-accessibility true
+    xvfb-run -s '-screen 0 800x600x24' dbus-run-session \
+      --config-file=${dbus}/share/dbus-1/session.conf \
+      ${python.interpreter} nix_run_setup test
+    runHook postCheck
+  '';
+
+  dontWrapGApps = true;
+
+  preFixup = ''
+    makeWrapperArgs+=("''${gappsWrapperArgs[@]}")
+  '';
+
+  # TODO: Tests require accessibility
+  doCheck = false;
+
+  meta = {
+    description = "GUI test tool and automation framework that uses Accessibility technologies to communicate with desktop applications";
+    homepage = "https://gitlab.com/dogtail/dogtail";
+    license = lib.licenses.gpl2Only;
+    maintainers = [ ];
+  };
+}
diff --git a/pkgs/development/python-modules/dogtail/default.nix b/pkgs/development/python-modules/dogtail/default.nix
index b2657e4ab5ee..6e8ebaddc3ed 100644
--- a/pkgs/development/python-modules/dogtail/default.nix
+++ b/pkgs/development/python-modules/dogtail/default.nix
@@ -15,6 +15,7 @@
   wrapGAppsHook3,
   fetchPypi,
   setuptools,
+  gnome-ponytail-daemon,
 }:
 
 buildPythonPackage rec {
@@ -50,6 +51,7 @@ buildPythonPackage rec {
     setuptools
   ]; # for setup hooks
   propagatedBuildInputs = [
+    gnome-ponytail-daemon
     at-spi2-core
     gtk3
     pygobject3
