From: "Thierry Delafontaine" <delafthi@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] protonvpn-gui: renamed to proton-vpn
Date: Mon, 23 Feb 2026 10:08:06 +0000
Message-ID: <493265.patch.5a05e8011bea@nixpkgs.nixlore.dev>
In-Reply-To: <493265@nixpkgs.nixlore.dev>
References: <493265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493265/commits/5a05e8011beafc7bd13d44c42e47e24974dbf7f2
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/proton-vpn/package.nix    | 99 +++++++++++++++++++++++
 pkgs/by-name/pr/protonvpn-gui/package.nix | 99 -----------------------
 pkgs/top-level/aliases.nix                |  1 +
 3 files changed, 100 insertions(+), 99 deletions(-)
 create mode 100644 pkgs/by-name/pr/proton-vpn/package.nix
 delete mode 100644 pkgs/by-name/pr/protonvpn-gui/package.nix

diff --git a/pkgs/by-name/pr/proton-vpn/package.nix b/pkgs/by-name/pr/proton-vpn/package.nix
new file mode 100644
index 000000000000..88caca842619
--- /dev/null
+++ b/pkgs/by-name/pr/proton-vpn/package.nix
@@ -0,0 +1,99 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+  gobject-introspection,
+  libappindicator-gtk3,
+  libayatana-appindicator,
+  libnotify,
+  wrapGAppsHook4,
+  withIndicator ? true,
+}:
+
+python3Packages.buildPythonApplication (finalAttrs: {
+  pname = "proton-vpn";
+  version = "4.15.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "ProtonVPN";
+    repo = "proton-vpn-gtk-app";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-bKUhrbfOLVjknljwW9UPo3Ros1Ayzb+be5KTUjPnIW0=";
+  };
+
+  nativeBuildInputs = [
+    # Needed for the NM namespace
+    gobject-introspection
+    wrapGAppsHook4
+  ];
+
+  buildInputs = [
+    libnotify # gir typelib is used
+  ]
+  ++ lib.optionals withIndicator [
+    # Adds AppIndicator3 namespace
+    libappindicator-gtk3
+    # Adds AyatanaAppIndicator3 namespace
+    libayatana-appindicator
+  ];
+
+  build-system = with python3Packages; [
+    setuptools
+  ];
+
+  dependencies = with python3Packages; [
+    dbus-python
+    packaging
+    proton-core
+    proton-keyring-linux
+    proton-vpn-api-core
+    proton-vpn-local-agent
+    pycairo
+    pygobject3
+  ];
+
+  dontWrapGApps = true;
+
+  preFixup = ''
+    makeWrapperArgs+=("''${gappsWrapperArgs[@]}")
+  '';
+
+  postInstall = ''
+    mkdir -p $out/share/{applications,pixmaps}
+
+    # Fix the desktop file to correctly identify the wrapped app and show the icon during runtime
+    substitute ${finalAttrs.src}/rpmbuild/SOURCES/proton.vpn.app.gtk.desktop $out/share/applications/proton.vpn.app.gtk.desktop \
+      --replace-fail "StartupWMClass=protonvpn-app" "StartupWMClass=.protonvpn-app-wrapped"
+    install -Dm 644 ${finalAttrs.src}/rpmbuild/SOURCES/proton-vpn-logo.svg $out/share/pixmaps
+  '';
+
+  preCheck = ''
+    # Needed for Permission denied: '/homeless-shelter'
+    export HOME=$(mktemp -d)
+    export XDG_RUNTIME_DIR=$(mktemp -d)
+  '';
+
+  nativeCheckInputs = with python3Packages; [
+    pytestCheckHook
+    pytest-cov-stub
+  ];
+
+  disabledTestPaths = [
+    # Segmentation fault during widgets tests
+    "tests/unit/widgets"
+  ];
+
+  meta = {
+    description = "Proton VPN GTK app for Linux";
+    homepage = "https://github.com/ProtonVPN/proton-vpn-gtk-app";
+    license = lib.licenses.gpl3Plus;
+    platforms = lib.platforms.linux;
+    mainProgram = "protonvpn-app";
+    maintainers = with lib.maintainers; [
+      anthonyroussel
+      sebtm
+      rapiteanu
+    ];
+  };
+})
diff --git a/pkgs/by-name/pr/protonvpn-gui/package.nix b/pkgs/by-name/pr/protonvpn-gui/package.nix
deleted file mode 100644
index a08bcb6a5fc5..000000000000
--- a/pkgs/by-name/pr/protonvpn-gui/package.nix
+++ /dev/null
@@ -1,99 +0,0 @@
-{
-  lib,
-  python3Packages,
-  fetchFromGitHub,
-  gobject-introspection,
-  libappindicator-gtk3,
-  libayatana-appindicator,
-  libnotify,
-  wrapGAppsHook4,
-  withIndicator ? true,
-}:
-
-python3Packages.buildPythonApplication (finalAttrs: {
-  pname = "protonvpn-gui";
-  version = "4.15.0";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "ProtonVPN";
-    repo = "proton-vpn-gtk-app";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-bKUhrbfOLVjknljwW9UPo3Ros1Ayzb+be5KTUjPnIW0=";
-  };
-
-  nativeBuildInputs = [
-    # Needed for the NM namespace
-    gobject-introspection
-    wrapGAppsHook4
-  ];
-
-  buildInputs = [
-    libnotify # gir typelib is used
-  ]
-  ++ lib.optionals withIndicator [
-    # Adds AppIndicator3 namespace
-    libappindicator-gtk3
-    # Adds AyatanaAppIndicator3 namespace
-    libayatana-appindicator
-  ];
-
-  build-system = with python3Packages; [
-    setuptools
-  ];
-
-  dependencies = with python3Packages; [
-    dbus-python
-    packaging
-    proton-core
-    proton-keyring-linux
-    proton-vpn-api-core
-    proton-vpn-local-agent
-    pycairo
-    pygobject3
-  ];
-
-  dontWrapGApps = true;
-
-  preFixup = ''
-    makeWrapperArgs+=("''${gappsWrapperArgs[@]}")
-  '';
-
-  postInstall = ''
-    mkdir -p $out/share/{applications,pixmaps}
-
-    # Fix the desktop file to correctly identify the wrapped app and show the icon during runtime
-    substitute ${finalAttrs.src}/rpmbuild/SOURCES/proton.vpn.app.gtk.desktop $out/share/applications/proton.vpn.app.gtk.desktop \
-      --replace-fail "StartupWMClass=protonvpn-app" "StartupWMClass=.protonvpn-app-wrapped"
-    install -Dm 644 ${finalAttrs.src}/rpmbuild/SOURCES/proton-vpn-logo.svg $out/share/pixmaps
-  '';
-
-  preCheck = ''
-    # Needed for Permission denied: '/homeless-shelter'
-    export HOME=$(mktemp -d)
-    export XDG_RUNTIME_DIR=$(mktemp -d)
-  '';
-
-  nativeCheckInputs = with python3Packages; [
-    pytestCheckHook
-    pytest-cov-stub
-  ];
-
-  disabledTestPaths = [
-    # Segmentation fault during widgets tests
-    "tests/unit/widgets"
-  ];
-
-  meta = {
-    description = "Proton VPN GTK app for Linux";
-    homepage = "https://github.com/ProtonVPN/proton-vpn-gtk-app";
-    license = lib.licenses.gpl3Plus;
-    platforms = lib.platforms.linux;
-    mainProgram = "protonvpn-app";
-    maintainers = with lib.maintainers; [
-      anthonyroussel
-      sebtm
-      rapiteanu
-    ];
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 94f30f687bc0..f601175b3f6f 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1635,6 +1635,7 @@ mapAliases {
   protonup = throw "'protonup' has been renamed to/replaced by 'protonup-ng'"; # Converted to throw 2025-10-27
   protonvpn-cli = throw "protonvpn-cli source code was removed from upstream. Use proton-vpn-cli instead."; # Added 2025-10-16
   protonvpn-cli_2 = throw "protonvpn-cli_2 has been removed due to being deprecated. Use proton-vpn-cli instead."; # Added 2025-10-16
+  protonvpn-gui = warnAlias "'protonvpn-gui' has been renamed to/replaced by 'proton-vpn'" proton-vpn; # Added 2026-02-23
   proxmark3-rrg = throw "'proxmark3-rrg' has been renamed to/replaced by 'proxmark3'"; # Converted to throw 2025-10-27
   pscid = throw "'pscid' has been removed because it was unmaintained upstream"; # Added 2025-12-12
   pulp = throw "'pulp' has been removed because it was unmaintained upstream"; # Added 2025-12-12
