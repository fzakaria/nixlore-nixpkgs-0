From: "winston" <hey@winston.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] libfoundry: init at 1.0.1
Date: Sun, 08 Mar 2026 01:40:25 +0000
Message-ID: <497761.patch.3d734e056930@nixpkgs.nixlore.dev>
In-Reply-To: <497761@nixpkgs.nixlore.dev>
References: <497761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497761/commits/3d734e056930f7b0897af567f232aa2c22700659
X-GitHub-Login: nekowinston
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libfoundry/host_sdk_filename_nixos.patch  |  16 +++
 pkgs/by-name/li/libfoundry/package.nix        | 117 ++++++++++++++++++
 2 files changed, 133 insertions(+)
 create mode 100644 pkgs/by-name/li/libfoundry/host_sdk_filename_nixos.patch
 create mode 100644 pkgs/by-name/li/libfoundry/package.nix

diff --git a/pkgs/by-name/li/libfoundry/host_sdk_filename_nixos.patch b/pkgs/by-name/li/libfoundry/host_sdk_filename_nixos.patch
new file mode 100644
index 000000000000..49324b494801
--- /dev/null
+++ b/pkgs/by-name/li/libfoundry/host_sdk_filename_nixos.patch
@@ -0,0 +1,16 @@
+diff --git a/plugins/fallbacks/host-sdk/plugin-host-sdk.c b/plugins/fallbacks/host-sdk/plugin-host-sdk.c
+index d3deb4fd..98ea0875 100644
+--- a/plugins/fallbacks/host-sdk/plugin-host-sdk.c
++++ b/plugins/fallbacks/host-sdk/plugin-host-sdk.c
+@@ -111,5 +111,11 @@ plugin_host_sdk_build_filename (PluginHostSdk  *self,
+   if (g_path_is_absolute (joined))
+     return g_steal_pointer (&joined);
+ 
++  if (g_strcmp0(g_get_os_info(G_OS_INFO_KEY_NAME), "NixOS") == 0) {
++    GString *str = g_string_new(joined);
++    g_string_replace(str, "usr/share", "run/current-system/sw/share", 0);
++    joined = g_string_free(str, FALSE);
++  }
++
+   return g_build_filename ("/", joined, NULL);
+ }
diff --git a/pkgs/by-name/li/libfoundry/package.nix b/pkgs/by-name/li/libfoundry/package.nix
new file mode 100644
index 000000000000..2b7f769773b4
--- /dev/null
+++ b/pkgs/by-name/li/libfoundry/package.nix
@@ -0,0 +1,117 @@
+{
+  stdenv,
+  lib,
+  cmark,
+  editorconfig-core-c,
+  fetchurl,
+  flatpak,
+  gi-docgen,
+  glib,
+  gnome,
+  gobject-introspection,
+  gom,
+  gtk4,
+  gtksourceview5,
+  json-glib,
+  libdex,
+  libgit2,
+  libpeas2,
+  libsoup_3,
+  libspelling,
+  libssh2,
+  libsysprof-capture,
+  libxml2,
+  libyaml,
+  meson,
+  ninja,
+  pkg-config,
+  template-glib,
+  vte-gtk4,
+  webkitgtk_6_0,
+  wrapGAppsNoGuiHook,
+  withGtk ? true,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "libfoundry${lib.optionalString withGtk "-gtk"}";
+  version = "1.0.1";
+
+  outputs = [
+    "out"
+    "dev"
+    "devdoc"
+  ];
+
+  src = fetchurl {
+    url = "mirror://gnome/sources/foundry/${lib.versions.majorMinor finalAttrs.version}/foundry-${finalAttrs.version}.tar.xz";
+    hash = "sha256-wHaJBv6zTdWBmeKFRHOeohe714g+WPJPEjIphryJkzk=";
+  };
+
+  patches = [
+    ./host_sdk_filename_nixos.patch
+  ];
+
+  nativeBuildInputs = [
+    gi-docgen
+    gobject-introspection
+    meson
+    ninja
+    pkg-config
+    wrapGAppsNoGuiHook
+  ];
+
+  buildInputs = [
+    editorconfig-core-c
+    flatpak
+    gom
+    libgit2
+    libsoup_3
+    libssh2
+    libsysprof-capture
+    libxml2
+    libyaml
+    template-glib
+  ]
+  ++ lib.optionals withGtk [
+    cmark
+    gtk4
+    gtksourceview5
+    libspelling
+    vte-gtk4
+    webkitgtk_6_0
+  ];
+
+  propagatedBuildInputs = [
+    glib
+    json-glib
+    libdex
+    libpeas2
+  ];
+
+  strictDeps = true;
+
+  mesonFlags = [
+    (lib.mesonBool "docs" true)
+    (lib.mesonBool "gtk" withGtk)
+  ];
+
+  postFixup = ''
+    # Cannot be in postInstall, otherwise _multioutDocs hook in preFixup will move right back.
+    moveToOutput "share/doc" "$devdoc"
+  '';
+
+  passthru.updateScript = gnome.updateScript {
+    packageName = "foundry";
+    attrPath = "libfoundry";
+  };
+
+  meta = {
+    description = "Command line tool and library that can be used to build developer tools";
+    mainProgram = "foundry";
+    homepage = "https://gitlab.gnome.org/GNOME/foundry";
+    changelog = "https://gitlab.gnome.org/GNOME/foundry/-/blob/${finalAttrs.version}/NEWS?ref_type=tags";
+    license = lib.licenses.lgpl21Plus;
+    teams = [ lib.teams.gnome ];
+    platforms = lib.platforms.linux;
+  };
+})
