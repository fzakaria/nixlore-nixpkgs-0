From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gajim: migrate to by-name, preserve override
Date: Tue, 14 Apr 2026 20:10:17 +0000
Message-ID: <510080.patch.d65d5e138bbf@nixpkgs.nixlore.dev>
In-Reply-To: <510080@nixpkgs.nixlore.dev>
References: <510080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510080/commits/d65d5e138bbff5b471e59156e9ff38cb077711ad
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../instant-messengers/gajim/default.nix      | 144 -----------------
 pkgs/by-name/ga/gajim/package.nix             | 148 ++++++++++++++++++
 pkgs/top-level/all-packages.nix               |   5 -
 3 files changed, 148 insertions(+), 149 deletions(-)
 delete mode 100644 pkgs/applications/networking/instant-messengers/gajim/default.nix
 create mode 100644 pkgs/by-name/ga/gajim/package.nix

diff --git a/pkgs/applications/networking/instant-messengers/gajim/default.nix b/pkgs/applications/networking/instant-messengers/gajim/default.nix
deleted file mode 100644
index e9b623befca0..000000000000
--- a/pkgs/applications/networking/instant-messengers/gajim/default.nix
+++ /dev/null
@@ -1,144 +0,0 @@
-{
-  lib,
-  fetchFromGitLab,
-  gettext,
-  wrapGAppsHook3,
-
-  # Native dependencies
-  python3,
-  gtk4,
-  gobject-introspection,
-  adwaita-icon-theme,
-  gtksourceview5,
-  glib-networking,
-  libadwaita,
-
-  # Optional dependencies
-  enableJingle ? true,
-  farstream,
-  gstreamer,
-  gst-plugins-base,
-  gst-libav,
-  gst-plugins-good,
-  libnice,
-  enableSecrets ? true,
-  libsecret,
-  enableRST ? true,
-  docutils,
-  enableSpelling ? true,
-  libspelling,
-  enableUPnP ? true,
-  gupnp-igd,
-  enableAppIndicator ? true,
-  libappindicator-gtk3,
-  enableSoundNotifications ? true,
-  gsound,
-  extraPythonPackages ? ps: [ ],
-}:
-
-python3.pkgs.buildPythonApplication (finalAttrs: {
-  pname = "gajim";
-  version = "2.5.0";
-
-  src = fetchFromGitLab {
-    domain = "dev.gajim.org";
-    owner = "gajim";
-    repo = "gajim";
-    tag = finalAttrs.version;
-    hash = "sha256-3/HQNizXLjeQpCdEK14LMflyNUKF1BI8eli3BGxiH40=";
-  };
-
-  pyproject = true;
-
-  buildInputs = [
-    gtk4
-    adwaita-icon-theme
-    gtksourceview5
-    glib-networking
-    gstreamer
-    gst-plugins-base
-  ]
-  ++ lib.optionals enableJingle [
-    farstream
-    gst-libav
-    gst-plugins-good
-    libnice
-  ]
-  ++ lib.optional enableSecrets libsecret
-  ++ lib.optional enableSpelling libspelling
-  ++ lib.optional enableUPnP gupnp-igd
-  ++ lib.optional enableAppIndicator libappindicator-gtk3
-  ++ lib.optional enableSoundNotifications gsound;
-
-  nativeBuildInputs = [
-    gettext
-    wrapGAppsHook3
-    gobject-introspection
-    libadwaita
-  ];
-
-  dontWrapGApps = true;
-
-  preBuild = ''
-    python make.py build --dist unix
-  '';
-
-  postInstall = ''
-    python make.py install --dist unix --prefix=$out
-  '';
-
-  preFixup = ''
-    makeWrapperArgs+=("''${gappsWrapperArgs[@]}")
-  '';
-
-  propagatedBuildInputs =
-    with python3.pkgs;
-    [
-      nbxmpp
-      dbus-python
-      pillow
-      css-parser
-      precis-i18n
-      keyring
-      setuptools
-      packaging
-      gssapi
-      omemo-dr
-      qrcode
-      sqlalchemy
-      emoji
-      httpx
-      h2
-      truststore
-      pysequoia
-    ]
-    ++ httpx.optional-dependencies.socks
-    ++ lib.optional enableRST docutils
-    ++ extraPythonPackages python3.pkgs;
-
-  nativeCheckInputs = [
-    python3.pkgs.pytestCheckHook
-  ];
-
-  # necessary for wrapGAppsHook3
-  strictDeps = false;
-
-  meta = {
-    homepage = "http://gajim.org/";
-    description = "XMPP chat client";
-    longDescription = "Gajim aims to be an easy to use and fully-featured XMPP client. Just chat with your friends or family, easily share pictures and thoughts or discuss the news with your groups.";
-    changelog = "https://dev.gajim.org/gajim/gajim/-/blob/${finalAttrs.version}/ChangeLog";
-    license = lib.licenses.gpl3Plus;
-    maintainers = with lib.maintainers; [
-      raskin
-      hlad
-      vbgl
-      haansn08
-    ];
-    donationPage = "https://liberapay.com/Gajim";
-    downloadPage = "http://gajim.org/download/";
-    platforms = lib.platforms.linux;
-    mainProgram = "gajim";
-    identifiers.cpeParts = lib.meta.cpeFullVersionWithVendor "gajim" finalAttrs.version;
-  };
-})
diff --git a/pkgs/by-name/ga/gajim/package.nix b/pkgs/by-name/ga/gajim/package.nix
new file mode 100644
index 000000000000..b8e701c5eaf9
--- /dev/null
+++ b/pkgs/by-name/ga/gajim/package.nix
@@ -0,0 +1,148 @@
+{
+  lib,
+  fetchFromGitLab,
+  gettext,
+  wrapGAppsHook3,
+
+  # Native dependencies
+  python3,
+  gtk4,
+  gobject-introspection,
+  adwaita-icon-theme,
+  gtksourceview5,
+  glib-networking,
+  libadwaita,
+
+  # Optional dependencies
+  enableJingle ? true,
+  farstream,
+  gst_all_1,
+  libnice,
+  enableSecrets ? true,
+  libsecret,
+  enableRST ? true,
+  docutils,
+  enableSpelling ? true,
+  libspelling,
+  enableUPnP ? true,
+  gupnp-igd,
+  enableAppIndicator ? true,
+  libappindicator-gtk3,
+  enableSoundNotifications ? true,
+  gsound,
+  extraPythonPackages ? ps: [ ],
+}:
+let
+  inherit (gst_all_1)
+    gstreamer
+    gst-plugins-base
+    gst-libav
+    gst-plugins-good
+    ;
+in
+python3.pkgs.buildPythonApplication (finalAttrs: {
+  pname = "gajim";
+  version = "2.5.0";
+
+  src = fetchFromGitLab {
+    domain = "dev.gajim.org";
+    owner = "gajim";
+    repo = "gajim";
+    tag = finalAttrs.version;
+    hash = "sha256-3/HQNizXLjeQpCdEK14LMflyNUKF1BI8eli3BGxiH40=";
+  };
+
+  pyproject = true;
+
+  buildInputs = [
+    gtk4
+    adwaita-icon-theme
+    gtksourceview5
+    glib-networking
+    gstreamer
+    gst-plugins-base
+  ]
+  ++ lib.optionals enableJingle [
+    farstream
+    gst-libav
+    (gst-plugins-good.override { gtkSupport = true; })
+    libnice
+  ]
+  ++ lib.optional enableSecrets libsecret
+  ++ lib.optional enableSpelling libspelling
+  ++ lib.optional enableUPnP gupnp-igd
+  ++ lib.optional enableAppIndicator libappindicator-gtk3
+  ++ lib.optional enableSoundNotifications gsound;
+
+  nativeBuildInputs = [
+    gettext
+    wrapGAppsHook3
+    gobject-introspection
+    libadwaita
+  ];
+
+  dontWrapGApps = true;
+
+  preBuild = ''
+    python make.py build --dist unix
+  '';
+
+  postInstall = ''
+    python make.py install --dist unix --prefix=$out
+  '';
+
+  preFixup = ''
+    makeWrapperArgs+=("''${gappsWrapperArgs[@]}")
+  '';
+
+  propagatedBuildInputs =
+    with python3.pkgs;
+    [
+      nbxmpp
+      dbus-python
+      pillow
+      css-parser
+      precis-i18n
+      keyring
+      setuptools
+      packaging
+      gssapi
+      omemo-dr
+      qrcode
+      sqlalchemy
+      emoji
+      httpx
+      h2
+      truststore
+      pysequoia
+    ]
+    ++ httpx.optional-dependencies.socks
+    ++ lib.optional enableRST docutils
+    ++ extraPythonPackages python3.pkgs;
+
+  nativeCheckInputs = [
+    python3.pkgs.pytestCheckHook
+  ];
+
+  # necessary for wrapGAppsHook3
+  strictDeps = false;
+
+  meta = {
+    homepage = "http://gajim.org/";
+    description = "XMPP chat client";
+    longDescription = "Gajim aims to be an easy to use and fully-featured XMPP client. Just chat with your friends or family, easily share pictures and thoughts or discuss the news with your groups.";
+    changelog = "https://dev.gajim.org/gajim/gajim/-/blob/${finalAttrs.version}/ChangeLog";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [
+      raskin
+      hlad
+      vbgl
+      haansn08
+    ];
+    donationPage = "https://liberapay.com/Gajim";
+    downloadPage = "http://gajim.org/download/";
+    platforms = lib.platforms.linux;
+    mainProgram = "gajim";
+    identifiers.cpeParts = lib.meta.cpeFullVersionWithVendor "gajim" finalAttrs.version;
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index aabb698ddef4..9d4f45ca89dc 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10591,11 +10591,6 @@ with pkgs;
 
   faust = faust2;
 
-  gajim = callPackage ../applications/networking/instant-messengers/gajim {
-    inherit (gst_all_1) gstreamer gst-plugins-base gst-libav;
-    gst-plugins-good = gst_all_1.gst-plugins-good.override { gtkSupport = true; };
-  };
-
   helmfile-wrapped = helmfile.override {
     inherit (kubernetes-helm-wrapped.passthru) pluginsDir;
   };
