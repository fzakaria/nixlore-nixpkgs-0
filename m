From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/19] gupnp: drop
Date: Sun, 07 Jun 2026 22:46:38 +0000
Message-ID: <529295.patch.1e7e61c6c3f8@nixpkgs.nixlore.dev>
In-Reply-To: <529295@nixpkgs.nixlore.dev>
References: <529295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529295/commits/1e7e61c6c3f84360dc0459be0d15d059fbf2de3b
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

GUPnP 1.4, which the `gupnp` name refers to, is unmaintained upstream
and depends on the insecure libsoup 2.4. In the process of its removal,
we drop this as well. `gupnp` has a single in-tree dependent,
`hqplayerd`, which has been marked broken. All other consumers have
already migrated to `gupnp_1_6`.
---
 ...eclare-header-dependencies-as-public.patch |  55 ---------
 pkgs/by-name/gu/gupnp/package.nix             | 107 ------------------
 pkgs/top-level/aliases.nix                    |   1 +
 3 files changed, 1 insertion(+), 162 deletions(-)
 delete mode 100644 pkgs/by-name/gu/gupnp/0001-pkg-config-Declare-header-dependencies-as-public.patch
 delete mode 100644 pkgs/by-name/gu/gupnp/package.nix

diff --git a/pkgs/by-name/gu/gupnp/0001-pkg-config-Declare-header-dependencies-as-public.patch b/pkgs/by-name/gu/gupnp/0001-pkg-config-Declare-header-dependencies-as-public.patch
deleted file mode 100644
index 46a2dae382d2..000000000000
--- a/pkgs/by-name/gu/gupnp/0001-pkg-config-Declare-header-dependencies-as-public.patch
+++ /dev/null
@@ -1,55 +0,0 @@
-From a3461f69222ef23b2edd411c5fc8daefea556a2c Mon Sep 17 00:00:00 2001
-From: Jan Tojnar <jtojnar@gmail.com>
-Date: Wed, 20 Oct 2021 20:55:29 +0200
-Subject: [PATCH] pkg-config: Declare header dependencies as public
-MIME-Version: 1.0
-Content-Type: text/plain; charset=UTF-8
-Content-Transfer-Encoding: 8bit
-
-The headers include libsoup and libxml2 headers but those libraries are only
-listed in Requires.private. This does not matter for upstream pkg-config
-because it uses Cflags from libraries in Requires.private as well but as our
-pkg-config is patched to only use Requires.private for static linking.
-
-Let’s add libsoup-2.4 and libxml-2.0 to Requires rather than Requires.private
-to make the reverse dependencies correctly find their headers.
----
- libgupnp/meson.build | 2 +-
- meson.build          | 3 ++-
- 2 files changed, 3 insertions(+), 2 deletions(-)
-
-diff --git a/libgupnp/meson.build b/libgupnp/meson.build
-index cb8a102..5fda9d8 100644
---- a/libgupnp/meson.build
-+++ b/libgupnp/meson.build
-@@ -129,7 +129,7 @@ pkg.generate(
-     libgupnp,
-     subdirs: 'gupnp-1.2',
-     name : 'gupnp-1.2',
--    requires : ['glib-2.0', 'gio-2.0', 'gssdp-1.2'],
-+    requires : ['glib-2.0', 'gio-2.0', 'gssdp-1.2', 'libsoup-2.4 >= ' + libsoup_version, 'libxml-2.0'],
-     description : 'GObject-based UPnP library',
-     version : meson.project_version(),
-     filebase : 'gupnp-1.2'
-diff --git a/meson.build b/meson.build
-index 3790bcf..c96a983 100644
---- a/meson.build
-+++ b/meson.build
-@@ -25,12 +25,13 @@ gssdp_dep = dependency('gssdp-1.2', version : '>= 1.3.0', default_options: ['sni
- 
- gio_unix = dependency('gio-unix-2.0', version: '>= 2.44', required: host_machine.system() != 'windows')
- 
-+libsoup_version = '2.48.0'
- dependencies = [
-     dependency('glib-2.0', version : '>= ' + glib_version),
-     dependency('gio-2.0', version : '>= ' + glib_version),
-     dependency('gmodule-2.0', version : '>= ' + glib_version),
-     dependency('gobject-2.0', version : '>= ' + glib_version),
--    dependency('libsoup-2.4', version : '>= 2.48.0'),
-+    dependency('libsoup-2.4', version : '>= ' + libsoup_version),
-     gssdp_dep,
-     dependency('libxml-2.0'),
- ]
--- 
-2.33.0
-
diff --git a/pkgs/by-name/gu/gupnp/package.nix b/pkgs/by-name/gu/gupnp/package.nix
deleted file mode 100644
index 74d70e05e5f8..000000000000
--- a/pkgs/by-name/gu/gupnp/package.nix
+++ /dev/null
@@ -1,107 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchurl,
-  fetchpatch2,
-  meson,
-  ninja,
-  pkg-config,
-  gobject-introspection,
-  vala,
-  gtk-doc,
-  docbook_xsl,
-  docbook_xml_dtd_412,
-  docbook_xml_dtd_45,
-  glib,
-  gssdp,
-  libsoup_2_4,
-  libxml2,
-  libuuid,
-  gnome,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "gupnp";
-  version = "1.4.4";
-
-  outputs = [
-    "out"
-    "dev"
-  ]
-  ++ lib.optionals (stdenv.buildPlatform == stdenv.hostPlatform) [ "devdoc" ];
-
-  src = fetchurl {
-    url = "mirror://gnome/sources/gupnp/${lib.versions.majorMinor version}/${pname}-${version}.tar.xz";
-    sha256 = "sha256-N2GxXLBjYh+Efz7/t9djfwMXUA/Ka9oeGQT3OSF1Ch8=";
-  };
-
-  patches = [
-    # Bring .pc file in line with our patched pkg-config.
-    ./0001-pkg-config-Declare-header-dependencies-as-public.patch
-
-    # Unbreak build with Meson 1.2.0
-    # https://gitlab.gnome.org/GNOME/gupnp/-/merge_requests/33
-    (fetchpatch2 {
-      name = "meson-1.2-fix.patch";
-      url = "https://gitlab.gnome.org/GNOME/gupnp/-/commit/85c0244cfbf933d3e90d50ab68394c68d86f9ed5.patch";
-      hash = "sha256-poDhkEgDTpgGnTbbZLPwx8Alf0h81vmzJyx3izWmDGw=";
-    })
-
-    # Fix build against libxml2 2.11
-    # https://gitlab.gnome.org/GNOME/gupnp/-/merge_requests/34
-    (fetchpatch2 {
-      name = "libxml2-2.11-fix.patch";
-      url = "https://gitlab.gnome.org/GNOME/gupnp/-/commit/bc56f02b0f89e96f2bd74af811903d9931965f58.patch";
-      hash = "sha256-KCHlq7Es+WLIWKgIgGVTaHarVQIiZPEi5r6nMAhXTgY=";
-    })
-  ];
-
-  depsBuildBuild = [
-    pkg-config
-  ];
-
-  nativeBuildInputs = [
-    meson
-    ninja
-    pkg-config
-    gobject-introspection
-    vala
-    gtk-doc
-    docbook_xsl
-    docbook_xml_dtd_412
-    docbook_xml_dtd_45
-  ];
-
-  buildInputs = [
-    libuuid
-  ];
-
-  propagatedBuildInputs = [
-    glib
-    gssdp
-    libsoup_2_4
-    libxml2
-  ];
-
-  mesonFlags = [
-    "-Dgtk_doc=${lib.boolToString (stdenv.buildPlatform == stdenv.hostPlatform)}"
-  ];
-
-  # Bail out! ERROR:../tests/test-bugs.c:168:test_on_timeout: code should not be reached
-  doCheck = !stdenv.hostPlatform.isDarwin;
-
-  passthru = {
-    updateScript = gnome.updateScript {
-      packageName = "gupnp";
-      freeze = true;
-    };
-  };
-
-  meta = {
-    homepage = "http://www.gupnp.org/";
-    description = "Implementation of the UPnP specification";
-    mainProgram = "gupnp-binding-tool-1.2";
-    license = lib.licenses.lgpl2Plus;
-    platforms = lib.platforms.unix;
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 72f8e29ebc7b..4a62527df9f5 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -957,6 +957,7 @@ mapAliases {
   gui-for-clash = throw "'gui-for-clash' has been removed, as it is unmaintained"; # Added 2026-05-28
   guile-disarchive = throw "'guile-disarchive' has been renamed to/replaced by 'disarchive'"; # Converted to throw 2025-10-27
   guile-sdl = throw "guile-sdl has been removed, as it was broken"; # Added 2025-08-25
+  gupnp = throw "'gupnp' (version 1.4) has been removed as it was unmaintained upstream and depended on libsoup 2.4. Consider using 'gupnp_1_6' instead"; # Added 2026-06-07
   gutenprintBin = gutenprint-bin; # Added 2025-08-21
   gwrap = warnAlias "The 'gwrap' alias has been removed. The correct name of the package is 'g-wrap'" g-wrap; # Added 2026-01-25
   gxneur = throw "'gxneur' has been removed due to lack of maintenance and reliance on gnome2 and 2to3."; # Added 2025-08-17
