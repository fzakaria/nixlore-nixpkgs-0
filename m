From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/19] libsoup_2_4: drop
Date: Sun, 07 Jun 2026 22:46:47 +0000
Message-ID: <529295.patch.7ab90434751f@nixpkgs.nixlore.dev>
In-Reply-To: <529295@nixpkgs.nixlore.dev>
References: <529295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529295/commits/7ab90434751fa1dbd05f0ed8f9ace7bd1d3c5ad9
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

libsoup is end-of-life, and has many known unfixed security issues. The
package was marked vulnerable in July 2025, and all in-tree consumers
have either been migrated off, marked broken, or dropped. There remains
very little reason to keep this package around.
---
 .../development/libraries/libsoup/default.nix | 169 ------------------
 pkgs/top-level/aliases.nix                    |   1 +
 pkgs/top-level/all-packages.nix               |   2 -
 .../top-level/pkg-config/pkg-config-data.json |   5 -
 4 files changed, 1 insertion(+), 176 deletions(-)
 delete mode 100644 pkgs/development/libraries/libsoup/default.nix

diff --git a/pkgs/development/libraries/libsoup/default.nix b/pkgs/development/libraries/libsoup/default.nix
deleted file mode 100644
index d8710b19efb7..000000000000
--- a/pkgs/development/libraries/libsoup/default.nix
+++ /dev/null
@@ -1,169 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchurl,
-  fetchpatch,
-  glib,
-  libxml2,
-  meson,
-  ninja,
-  pkg-config,
-  gnome,
-  libsysprof-capture,
-  gobject-introspection,
-  vala,
-  libpsl,
-  brotli,
-  gnomeSupport ? true,
-  sqlite,
-  buildPackages,
-  withIntrospection ?
-    lib.meta.availableOn stdenv.hostPlatform gobject-introspection
-    && stdenv.hostPlatform.emulatorAvailable buildPackages,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "libsoup";
-  version = "2.74.3";
-
-  outputs = [
-    "out"
-    "dev"
-  ];
-
-  src = fetchurl {
-    url = "mirror://gnome/sources/libsoup/${lib.versions.majorMinor version}/libsoup-${version}.tar.xz";
-    sha256 = "sha256-5Ld8Qc/EyMWgNfzcMgx7xs+3XvfFoDQVPfFBP6HZLxM=";
-  };
-
-  patches = [
-    (fetchpatch {
-      name = "CVE-2024-52530.patch";
-      url = "https://gitlab.gnome.org/GNOME/libsoup/-/commit/04df03bc092ac20607f3e150936624d4f536e68b.patch";
-      hash = "sha256-WRLiW2B/xxr3hW0nmeRNrXtZL44S0nTptPRdTqBV8Iw=";
-    })
-    (fetchpatch {
-      name = "CVE-2024-52531_1.patch";
-      url = "https://git.launchpad.net/ubuntu/+source/libsoup2.4/patch/?id=4ce2f2dc8ba0c458edce0f039a087fb3ac57787e";
-      hash = "sha256-wg1qz8xHcnTiinBTF0ECMkrsD8W6M4IbiKGgbJ1gp9o=";
-    })
-    (fetchpatch {
-      name = "CVE-2024-52531_2.patch";
-      url = "https://git.launchpad.net/ubuntu/+source/libsoup2.4/patch/?id=5866d63aed3500700c5f1d2868ff689bb2ba8b82";
-      hash = "sha256-e/VXtKX+agCw+ESGbgQ83NaVNbB3jLTxL7+VgNGbZ7U=";
-    })
-    (fetchpatch {
-      name = "CVE-2024-52532_1.patch";
-      url = "https://git.launchpad.net/ubuntu/+source/libsoup2.4/patch/?id=98e096a0d2142e3c63de2cca7d4023f9c52ed2c6";
-      hash = "sha256-h7k+HpcKlsVYlAONxTOiupMhsMkf2v246ouxLejurcY=";
-    })
-    (fetchpatch {
-      name = "CVE-2024-52532_2.patch";
-      url = "https://git.launchpad.net/ubuntu/+source/libsoup2.4/patch/?id=030e72420e8271299c324273f393d92f6d4bb53e";
-      hash = "sha256-0BEJpEKgjmKACf53lHMglxhmevKsSXR4ejEoTtr4wII=";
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
-    glib
-  ]
-  ++ lib.optionals withIntrospection [
-    gobject-introspection
-    vala
-  ];
-
-  buildInputs = [
-    sqlite
-    libpsl
-    glib.out
-    brotli
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isLinux [
-    libsysprof-capture
-  ];
-
-  propagatedBuildInputs = [
-    glib
-    libxml2
-  ];
-
-  mesonFlags = [
-    "-Dtls_check=false" # glib-networking is a runtime dependency, not a compile-time dependency
-    "-Dgssapi=disabled"
-    "-Dvapi=${if withIntrospection then "enabled" else "disabled"}"
-    "-Dintrospection=${if withIntrospection then "enabled" else "disabled"}"
-    "-Dgnome=${lib.boolToString gnomeSupport}"
-    "-Dntlm=disabled"
-  ]
-  ++ lib.optionals (!stdenv.hostPlatform.isLinux) [
-    "-Dsysprof=disabled"
-  ];
-
-  env.NIX_CFLAGS_COMPILE = "-lpthread";
-
-  doCheck = false; # ERROR:../tests/socket-test.c:37:do_unconnected_socket_test: assertion failed (res == SOUP_STATUS_OK): (2 == 200)
-  separateDebugInfo = true;
-
-  postPatch = ''
-    # fixes finding vapigen when cross-compiling
-    # the commit is in 3.0.6
-    # https://gitlab.gnome.org/GNOME/libsoup/-/commit/5280e936d0a76f94dbc5d8489cfbdc0a06343f65
-    substituteInPlace meson.build \
-      --replace "required: vapi_opt)" "required: vapi_opt, native: false)"
-
-    patchShebangs libsoup/
-  '';
-
-  passthru = {
-    updateScript = gnome.updateScript {
-      attrPath = "libsoup_2_4";
-      packageName = "libsoup";
-      versionPolicy = "odd-unstable";
-      freeze = true;
-    };
-  };
-
-  meta = {
-    description = "HTTP client/server library for GNOME";
-    homepage = "https://gitlab.gnome.org/GNOME/libsoup";
-    license = lib.licenses.lgpl2Plus;
-    platforms = lib.platforms.unix ++ lib.platforms.windows;
-    pkgConfigModules = [
-      "libsoup-2.4"
-      "libsoup-gnome-2.4"
-    ];
-    knownVulnerabilities = [
-      ''
-        libsoup 2 is EOL, with many known unfixed CVEs.
-        The last release happened 2023-10-11,
-        with few security backports since and no stable release.
-
-        Vulnerabilities likely include (incomplete list):
-        - CVE-2025-4948: https://gitlab.gnome.org/GNOME/libsoup/-/issues/449
-        - CVE-2025-46421: https://gitlab.gnome.org/GNOME/libsoup/-/issues/439
-        - CVE-2025-32914: https://gitlab.gnome.org/GNOME/libsoup/-/issues/436
-        - CVE-2025-32913: https://gitlab.gnome.org/GNOME/libsoup/-/issues/435
-        - CVE-2025-32912: https://gitlab.gnome.org/GNOME/libsoup/-/issues/434
-        - CVE-2025-32911: https://gitlab.gnome.org/GNOME/libsoup/-/issues/433
-        - CVE-2025-32910: https://gitlab.gnome.org/GNOME/libsoup/-/issues/432
-        - CVE-2025-32909: https://gitlab.gnome.org/GNOME/libsoup/-/issues/431
-        - CVE-2025-32907: https://gitlab.gnome.org/GNOME/libsoup/-/issues/428
-        - CVE-2025-32053: https://gitlab.gnome.org/GNOME/libsoup/-/issues/426
-        - CVE-2025-32052: https://gitlab.gnome.org/GNOME/libsoup/-/issues/425
-        - CVE-2025-32050: https://gitlab.gnome.org/GNOME/libsoup/-/issues/424
-        - CVE-2024-52531: https://gitlab.gnome.org/GNOME/libsoup/-/issues/423
-        - CVE-2025-2784: https://gitlab.gnome.org/GNOME/libsoup/-/issues/422
-
-        These vulnerabilities were fixed in libsoup 3,
-        with the vulnerable code present in libsoup 2 versions.
-      ''
-    ];
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 88297921e6ee..892f0c8b0c09 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1196,6 +1196,7 @@ mapAliases {
   libSM = libsm; # Added 2026-02-04
   libsmartcols = warnAlias "'util-linux' should be used instead of 'libsmartcols'" util-linux; # Added 2025-09-03
   libsoup = throw "'libsoup' has been renamed to/replaced by 'libsoup_2_4'"; # Converted to throw 2025-10-27
+  libsoup_2_4 = throw "'libsoup_2_4' has been removed as it was end-of-life and has many known unfixed security issues. Consider migrating to 'libsoup_3' instead"; # Added 2026-06-07
   libtap = throw "libtap has been removed, as it was unused and deprecated by its author in favour of cmocka"; # Added 2025-09-16
   libtcod = throw "'libtcod' has been removed due to being unused and having an incompatible build-system"; # Added 2025-10-04
   libtensorflow-bin = throw "'libtensorflow-bin' has been renamed to/replaced by 'libtensorflow'"; # Converted to throw 2025-10-27
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6030ccf0a383..387694a1c554 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6440,8 +6440,6 @@ with pkgs;
 
   libsigcxx30 = callPackage ../development/libraries/libsigcxx/3.0.nix { };
 
-  libsoup_2_4 = callPackage ../development/libraries/libsoup { };
-
   libsoup_3 = callPackage ../development/libraries/libsoup/3.x.nix { };
 
   libtorrent-rasterbar = libtorrent-rasterbar-2_0_x;
diff --git a/pkgs/top-level/pkg-config/pkg-config-data.json b/pkgs/top-level/pkg-config/pkg-config-data.json
index 1218479881a0..fd362323c12b 100644
--- a/pkgs/top-level/pkg-config/pkg-config-data.json
+++ b/pkgs/top-level/pkg-config/pkg-config-data.json
@@ -566,11 +566,6 @@
         "libsodium"
       ]
     },
-    "libsoup-gnome-2.4": {
-      "attrPath": [
-        "libsoup_2_4"
-      ]
-    },
     "libssh2": {
       "attrPath": [
         "libssh2"
