From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/19] gssdp: drop
Date: Sun, 07 Jun 2026 22:46:39 +0000
Message-ID: <529295.patch.aa960730ff8d@nixpkgs.nixlore.dev>
In-Reply-To: <529295@nixpkgs.nixlore.dev>
References: <529295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529295/commits/aa960730ff8d95b3baaedef9ca2014be324ab13c
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

GSSDP 1.4, which the `gssdp` name refers to, is unmaintained upstream
and depends on the insecure libsoup 2.4. In the process of its removal,
we drop this as well. `gssdp` has two in-tree dependents: `hqplayerd`
and `gupnp`. The former has been already been marked broken and the
latter has been dropped. All other consumers have already migrated to
`gssdp_1_6`.
---
 pkgs/by-name/gs/gssdp/package.nix | 109 ------------------------------
 pkgs/top-level/aliases.nix        |   1 +
 2 files changed, 1 insertion(+), 109 deletions(-)
 delete mode 100644 pkgs/by-name/gs/gssdp/package.nix

diff --git a/pkgs/by-name/gs/gssdp/package.nix b/pkgs/by-name/gs/gssdp/package.nix
deleted file mode 100644
index 41ef85ad7d16..000000000000
--- a/pkgs/by-name/gs/gssdp/package.nix
+++ /dev/null
@@ -1,109 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchpatch2,
-  fetchurl,
-  meson,
-  ninja,
-  pkg-config,
-  gobject-introspection,
-  vala,
-  gi-docgen,
-  python3,
-  libsoup_2_4,
-  glib,
-  gnome,
-  gssdp-tools,
-  buildPackages,
-  withIntrospection ?
-    lib.meta.availableOn stdenv.hostPlatform gobject-introspection
-    && stdenv.hostPlatform.emulatorAvailable buildPackages,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "gssdp";
-  version = "1.4.1";
-
-  outputs = [
-    "out"
-    "dev"
-  ]
-  ++ lib.optionals withIntrospection [ "devdoc" ];
-
-  src = fetchurl {
-    url = "mirror://gnome/sources/gssdp/${lib.versions.majorMinor version}/gssdp-${version}.tar.xz";
-    sha256 = "VySWVDV9PVGxQDFRaaJMBnHeeqUsb3XIxcmr1Ao1JSk=";
-  };
-
-  patches = [
-    (fetchpatch2 {
-      # https://gitlab.gnome.org/GNOME/gssdp/-/merge_requests/11
-      url = "https://gitlab.gnome.org/GNOME/gssdp/-/commit/db9d02c22005be7e5e81b43a3ab777250bd7b27b.diff";
-      hash = "sha256-DJQrg6MhzpX8R0QaNnqdwA1+v8xncDU8jcX+I3scW1M=";
-    })
-  ];
-
-  strictDeps = true;
-
-  depsBuildBuild = [
-    pkg-config
-  ];
-
-  nativeBuildInputs = [
-    meson
-    ninja
-    pkg-config
-    glib
-    python3
-  ]
-  ++ lib.optionals withIntrospection [
-    gobject-introspection
-    vala
-    gi-docgen
-  ];
-
-  buildInputs = [
-    libsoup_2_4
-  ];
-
-  propagatedBuildInputs = [
-    glib
-  ];
-
-  mesonFlags = [
-    "-Dsniffer=false"
-    (lib.mesonBool "gtk_doc" withIntrospection)
-    (lib.mesonBool "introspection" withIntrospection)
-    (lib.mesonBool "vapi" withIntrospection)
-  ];
-
-  # Bail out! GLib-GIO-FATAL-CRITICAL: g_inet_address_to_string: assertion 'G_IS_INET_ADDRESS (address)' failed
-  doCheck = !stdenv.hostPlatform.isDarwin;
-
-  postFixup = lib.optionalString withIntrospection ''
-    # Move developer documentation to devdoc output.
-    # Cannot be in postInstall, otherwise _multioutDocs hook in preFixup will move right back.
-    find -L "$out/share/doc" -type f -regex '.*\.devhelp2?' -print0 \
-      | while IFS= read -r -d ''' file; do
-        moveToOutput "$(dirname "''${file/"$out/"/}")" "$devdoc"
-    done
-  '';
-
-  passthru = {
-    updateScript = gnome.updateScript {
-      packageName = "gssdp";
-      freeze = true;
-    };
-
-    tests = {
-      inherit gssdp-tools;
-    };
-  };
-
-  meta = {
-    description = "GObject-based API for handling resource discovery and announcement over SSDP";
-    homepage = "http://www.gupnp.org/";
-    license = lib.licenses.lgpl2Plus;
-    platforms = lib.platforms.all;
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 4a62527df9f5..dde0ea124056 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -950,6 +950,7 @@ mapAliases {
   grub4dos = throw "'grub4dos' has been removed due to being broken for more than a year; see RFC 180"; # Added 2026-02-05
   gscrabble = throw "'gscrabble' has been removed, as it is unmaintained upstream, and broken in nixpkgs"; # Added 2026-01-03
   gsettings-qt = lomiri.gsettings-qt; # Added 2025-12-06
+  gssdp = throw "'gssdp' (version 1.4) has been removed as it was unmaintained upstream and depended on libsoup 2.4. Consider using `gssdp_1_6` instead"; # Added 2026-06-07
   gtkcord4 = throw "'gtkcord4' has been renamed to/replaced by 'dissent'"; # Converted to throw 2025-10-27
   gtkextra = throw "'gtkextra' has been removed due to lack of maintenance upstream."; # Added 2025-06-10
   gtkgnutella = gtk-gnutella; # Added 2026-05-21
