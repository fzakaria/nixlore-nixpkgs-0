From: "Michael Evans" <michaelgrahamevans@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] webfontkitgenerator: rename to webfont-bundler
Date: Sat, 26 Jul 2025 12:42:14 +0000
Message-ID: <428595.patch.6734b696a580@nixpkgs.nixlore.dev>
In-Reply-To: <428595@nixpkgs.nixlore.dev>
References: <428595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428595/commits/6734b696a580142679b7ff958453bba4ab887837
X-GitHub-Login: michaelgrahamevans
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/release-notes/rl-2511.section.md          |  4 +
 pkgs/by-name/we/webfont-bundler/package.nix   | 82 +++++++++++++++++++
 .../we/webfontkitgenerator/package.nix        | 82 -------------------
 pkgs/top-level/aliases.nix                    |  1 +
 4 files changed, 87 insertions(+), 82 deletions(-)
 create mode 100644 pkgs/by-name/we/webfont-bundler/package.nix
 delete mode 100644 pkgs/by-name/we/webfontkitgenerator/package.nix

diff --git a/doc/release-notes/rl-2511.section.md b/doc/release-notes/rl-2511.section.md
index c7cfe224b1a5..e44914555dbe 100644
--- a/doc/release-notes/rl-2511.section.md
+++ b/doc/release-notes/rl-2511.section.md
@@ -37,6 +37,10 @@
 
 - `tooling-language-server` has been renamed to `deputy` (both the package and binary), following the rename of the upstream project.
 
+- `webfontkitgenerator` has been renamed to `webfont-bundler`, following the rename of the upstream project.
+  The binary name remains `webfontkitgenerator`.
+  The `webfontkitgenerator` package is an alias to `webfont-bundler`.
+
 - `lima` package now only includes the guest agent for the host's architecture by default. If your guest VM's architecture differs from your Lima host's, you'll need to enable the `lima-additional-guestagents` package by setting `withAdditionalGuestAgents = true` when overriding lima with this input.
 
 - `vmware-horizon-client` was renamed to `omnissa-horizon-client`, following [VMware's sale of their end-user business to Omnissa](https://www.omnissa.com/insights/introducing-omnissa-the-former-vmware-end-user-computing-business/). The binary has been renamed from `vmware-view` to `horizon-client`.
diff --git a/pkgs/by-name/we/webfont-bundler/package.nix b/pkgs/by-name/we/webfont-bundler/package.nix
new file mode 100644
index 000000000000..6b8018c6d2a2
--- /dev/null
+++ b/pkgs/by-name/we/webfont-bundler/package.nix
@@ -0,0 +1,82 @@
+{
+  appstream-glib,
+  blueprint-compiler,
+  desktop-file-utils,
+  fetchFromGitHub,
+  gettext,
+  glib-networking,
+  gobject-introspection,
+  gtk4,
+  gtksourceview5,
+  lib,
+  libadwaita,
+  libsoup_3,
+  meson,
+  ninja,
+  nix-update-script,
+  pkg-config,
+  python3,
+  python3Packages,
+  stdenv,
+  wrapGAppsHook4,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "webfont-bundler";
+  version = "1.3.0";
+
+  src = fetchFromGitHub {
+    owner = "rafaelmardojai";
+    repo = "webfont-kit-generator";
+    tag = finalAttrs.version;
+    hash = "sha256-5TFsUSY6pJc/OwOklw5YocrleL9nzxKMVS1Bt6LPI/Q=";
+  };
+
+  nativeBuildInputs = [
+    appstream-glib
+    blueprint-compiler
+    desktop-file-utils
+    gettext
+    gobject-introspection
+    gtk4 # For gtk4-update-icon-cache
+    meson
+    ninja
+    pkg-config
+    wrapGAppsHook4
+  ];
+
+  buildInputs = [
+    glib-networking
+    gtk4
+    gtksourceview5
+    libadwaita
+    libsoup_3
+    (python3.withPackages (
+      ps: with ps; [
+        brotli
+        fonttools
+        pygobject3
+      ]
+    ))
+  ];
+
+  propagatedBuildInputs = [
+    python3Packages.pygobject3
+    python3Packages.brotli
+  ];
+
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
+  meta = with lib; {
+    description = "Create @font-face kits easily";
+    longDescription = "Webfont Bundler is a simple utility that allows you to generate woff, woff2 and the necessary CSS boilerplate from non-web font formats (otf and ttf).";
+    changelog = "https://github.com/rafaelmardojai/webfont-kit-generator/releases/tag/${finalAttrs.version}";
+    mainProgram = "webfontkitgenerator";
+    homepage = "https://apps.gnome.org/WebfontKitGenerator/";
+    license = licenses.gpl3Plus;
+    maintainers = with maintainers; [ benediktbroich ];
+    teams = [ teams.gnome-circle ];
+    platforms = platforms.unix;
+  };
+})
diff --git a/pkgs/by-name/we/webfontkitgenerator/package.nix b/pkgs/by-name/we/webfontkitgenerator/package.nix
deleted file mode 100644
index bb636522ba54..000000000000
--- a/pkgs/by-name/we/webfontkitgenerator/package.nix
+++ /dev/null
@@ -1,82 +0,0 @@
-{
-  appstream-glib,
-  blueprint-compiler,
-  desktop-file-utils,
-  fetchFromGitHub,
-  gettext,
-  glib-networking,
-  gobject-introspection,
-  gtk4,
-  gtksourceview5,
-  lib,
-  libadwaita,
-  libsoup_3,
-  meson,
-  ninja,
-  nix-update-script,
-  pkg-config,
-  python3,
-  python3Packages,
-  stdenv,
-  wrapGAppsHook4,
-}:
-stdenv.mkDerivation (finalAttrs: {
-  pname = "webfont-kit-generator";
-  version = "1.3.0";
-
-  src = fetchFromGitHub {
-    owner = "rafaelmardojai";
-    repo = "webfont-kit-generator";
-    tag = finalAttrs.version;
-    hash = "sha256-5TFsUSY6pJc/OwOklw5YocrleL9nzxKMVS1Bt6LPI/Q=";
-  };
-
-  nativeBuildInputs = [
-    appstream-glib
-    blueprint-compiler
-    desktop-file-utils
-    gettext
-    gobject-introspection
-    gtk4 # For gtk4-update-icon-cache
-    meson
-    ninja
-    pkg-config
-    wrapGAppsHook4
-  ];
-
-  buildInputs = [
-    glib-networking
-    gtk4
-    gtksourceview5
-    libadwaita
-    libsoup_3
-    (python3.withPackages (
-      ps: with ps; [
-        brotli
-        fonttools
-        pygobject3
-      ]
-    ))
-  ];
-
-  propagatedBuildInputs = [
-    python3Packages.pygobject3
-    python3Packages.brotli
-  ];
-
-  passthru = {
-    updateScript = nix-update-script { };
-  };
-
-  meta = with lib; {
-    description = "Create @font-face kits easily";
-    longDescription = "Webfont Bundler is a simple utility that allows you to generate woff, woff2 and the necessary CSS boilerplate from non-web font formats (otf and ttf).";
-    changelog = "https://github.com/rafaelmardojai/webfont-kit-generator/releases/tag/${finalAttrs.version}";
-    mainProgram = "webfontkitgenerator";
-    homepage = "https://apps.gnome.org/WebfontKitGenerator/";
-    license = licenses.gpl3Plus;
-    maintainers = with maintainers; [ benediktbroich ];
-    teams = [ teams.gnome-circle ];
-    platforms = platforms.unix;
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 18301d2969b1..09c52b521864 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -2139,6 +2139,7 @@ mapAliases {
   ''; # Add 2023-07-29
   waypoint = throw "waypoint has been removed from nixpkgs as the upstream project was archived"; # Added 2024-04-24
   wcurl = throw "'wcurl' has been removed due to being bundled with 'curl'"; # Added 2025-07-04
+  webfontkitgenerator = webfont-bundler; # Added 2025-07-27
   webkitgtk = throw "'webkitgtk' attribute has been removed from nixpkgs, use attribute with ABI version set explicitly"; # Added 2025-06-11
   webmetro = throw "'webmetro' has been removed due to lack of upstream maintenance"; # Added 2025-01-25
   wg-bond = throw "'wg-bond' has been removed due to lack of upstream maintenance"; # Added 2025-01-25
