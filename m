From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dino: migrate to by-name
Date: Tue, 26 May 2026 14:07:10 +0000
Message-ID: <524456.patch.785fcc8edcec@nixpkgs.nixlore.dev>
In-Reply-To: <524456@nixpkgs.nixlore.dev>
References: <524456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524456/commits/785fcc8edcec64ee191010697cf648be7fb3090f
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../instant-messengers/dino/default.nix       | 120 -----------------
 pkgs/by-name/di/dino/package.nix              | 124 ++++++++++++++++++
 pkgs/top-level/all-packages.nix               |   8 --
 3 files changed, 124 insertions(+), 128 deletions(-)
 delete mode 100644 pkgs/applications/networking/instant-messengers/dino/default.nix
 create mode 100644 pkgs/by-name/di/dino/package.nix

diff --git a/pkgs/applications/networking/instant-messengers/dino/default.nix b/pkgs/applications/networking/instant-messengers/dino/default.nix
deleted file mode 100644
index d343c7dedc2c..000000000000
--- a/pkgs/applications/networking/instant-messengers/dino/default.nix
+++ /dev/null
@@ -1,120 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  vala,
-  ninja,
-  wrapGAppsHook4,
-  pkg-config,
-  gettext,
-  gobject-introspection,
-  glib,
-  gdk-pixbuf,
-  gtk4,
-  glib-networking,
-  libadwaita,
-  libcanberra,
-  libnotify,
-  libsoup_3,
-  libgee,
-  libomemo-c,
-  libgcrypt,
-  meson,
-  sqlite,
-  gpgme,
-  qrencode,
-  icu,
-  srtp,
-  libnice,
-  gnutls,
-  gstreamer,
-  gst-plugins-base,
-  gst-plugins-good,
-  webrtc-audio-processing,
-}:
-
-# Upstream is very deliberate about which features are enabled per default or are automatically enabled.
-# Everything that is disabled per default has to been seen experimental and should not be enabled without strong reasoning.
-# see https://github.com/NixOS/nixpkgs/issues/469614#issuecomment-3649662176
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "dino";
-  version = "0.5.1";
-
-  src = fetchFromGitHub {
-    owner = "dino";
-    repo = "dino";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-TgXPJP+Xm8LrO2d8yMu6aCCypuBRKNtYuZAb0dYfhng=";
-  };
-
-  postPatch = ''
-    echo ${finalAttrs.version} > VERSION
-  '';
-
-  nativeBuildInputs = [
-    vala
-    meson
-    ninja
-    pkg-config
-    wrapGAppsHook4
-    gettext
-    gobject-introspection
-  ];
-
-  buildInputs = [
-    qrencode
-    glib
-    glib-networking # required for TLS support
-    libadwaita
-    libgee
-    sqlite
-    gdk-pixbuf
-    gtk4
-    libnotify
-    gpgme
-    libgcrypt
-    libsoup_3
-    icu
-    libcanberra
-    libomemo-c
-    srtp
-    libnice
-    gnutls
-    gstreamer
-    gst-plugins-base
-    gst-plugins-good # contains rtpbin, required for VP9
-    webrtc-audio-processing
-  ];
-
-  doCheck = true;
-
-  # Undefined symbols for architecture arm64: "_gpg_strerror"
-  env = lib.optionalAttrs stdenv.hostPlatform.isDarwin {
-    NIX_LDFLAGS = "-lgpg-error";
-  };
-
-  # Dino looks for plugins with a .so filename extension, even on macOS where
-  # .dylib is appropriate, and despite the fact that it builds said plugins with
-  # that as their filename extension
-  #
-  # Therefore, on macOS rename all of the plugins to use correct names that Dino
-  # will load
-  #
-  # See https://github.com/dino/dino/wiki/macOS
-  postFixup = lib.optionalString stdenv.hostPlatform.isDarwin ''
-    cd "$out/lib/dino/plugins/"
-    for f in *.dylib; do
-      mv "$f" "$(basename "$f" .dylib).so"
-    done
-  '';
-
-  meta = {
-    description = "Modern Jabber/XMPP Client using GTK/Vala";
-    mainProgram = "dino";
-    homepage = "https://github.com/dino/dino";
-    license = lib.licenses.gpl3Plus;
-    platforms = lib.platforms.linux ++ lib.platforms.darwin;
-    maintainers = with lib.maintainers; [ qyliss ];
-  };
-})
diff --git a/pkgs/by-name/di/dino/package.nix b/pkgs/by-name/di/dino/package.nix
new file mode 100644
index 000000000000..7188b8965453
--- /dev/null
+++ b/pkgs/by-name/di/dino/package.nix
@@ -0,0 +1,124 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  vala,
+  ninja,
+  wrapGAppsHook4,
+  pkg-config,
+  gettext,
+  gobject-introspection,
+  glib,
+  gdk-pixbuf,
+  gtk4,
+  glib-networking,
+  libadwaita,
+  libcanberra,
+  libnotify,
+  libsoup_3,
+  libgee,
+  libomemo-c,
+  libgcrypt,
+  meson,
+  sqlite,
+  gpgme,
+  qrencode,
+  icu,
+  srtp,
+  libnice,
+  gnutls,
+  gst_all_1,
+  webrtc-audio-processing,
+}:
+
+# Upstream is very deliberate about which features are enabled per default or are automatically enabled.
+# Everything that is disabled per default has to been seen experimental and should not be enabled without strong reasoning.
+# see https://github.com/NixOS/nixpkgs/issues/469614#issuecomment-3649662176
+let
+  inherit (gst_all_1)
+    gstreamer
+    gst-plugins-base
+    ;
+  gst-plugins-good = gst_all_1.gst-plugins-good.override { gtkSupport = true; };
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "dino";
+  version = "0.5.1";
+
+  src = fetchFromGitHub {
+    owner = "dino";
+    repo = "dino";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-TgXPJP+Xm8LrO2d8yMu6aCCypuBRKNtYuZAb0dYfhng=";
+  };
+
+  postPatch = ''
+    echo ${finalAttrs.version} > VERSION
+  '';
+
+  nativeBuildInputs = [
+    vala
+    meson
+    ninja
+    pkg-config
+    wrapGAppsHook4
+    gettext
+    gobject-introspection
+  ];
+
+  buildInputs = [
+    qrencode
+    glib
+    glib-networking # required for TLS support
+    libadwaita
+    libgee
+    sqlite
+    gdk-pixbuf
+    gtk4
+    libnotify
+    gpgme
+    libgcrypt
+    libsoup_3
+    icu
+    libcanberra
+    libomemo-c
+    srtp
+    libnice
+    gnutls
+    gstreamer
+    gst-plugins-base
+    gst-plugins-good # contains rtpbin, required for VP9
+    webrtc-audio-processing
+  ];
+
+  doCheck = true;
+
+  # Undefined symbols for architecture arm64: "_gpg_strerror"
+  env = lib.optionalAttrs stdenv.hostPlatform.isDarwin {
+    NIX_LDFLAGS = "-lgpg-error";
+  };
+
+  # Dino looks for plugins with a .so filename extension, even on macOS where
+  # .dylib is appropriate, and despite the fact that it builds said plugins with
+  # that as their filename extension
+  #
+  # Therefore, on macOS rename all of the plugins to use correct names that Dino
+  # will load
+  #
+  # See https://github.com/dino/dino/wiki/macOS
+  postFixup = lib.optionalString stdenv.hostPlatform.isDarwin ''
+    cd "$out/lib/dino/plugins/"
+    for f in *.dylib; do
+      mv "$f" "$(basename "$f" .dylib).so"
+    done
+  '';
+
+  meta = {
+    description = "Modern Jabber/XMPP Client using GTK/Vala";
+    mainProgram = "dino";
+    homepage = "https://github.com/dino/dino";
+    license = lib.licenses.gpl3Plus;
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
+    maintainers = with lib.maintainers; [ qyliss ];
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 40a7918d215f..b001e8c4fea5 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1698,14 +1698,6 @@ with pkgs;
     plugins = lib.filter (p: p ? pluginName) (builtins.attrValues discourse.plugins);
   };
 
-  dino = callPackage ../applications/networking/instant-messengers/dino {
-    inherit (gst_all_1)
-      gstreamer
-      gst-plugins-base
-      ;
-    gst-plugins-good = gst_all_1.gst-plugins-good.override { gtkSupport = true; };
-  };
-
   inherit (ocamlPackages) dot-merlin-reader;
 
   inherit (ocamlPackages) dune-release;
