From: =?utf-8?b?TWFyY28gIkNhcHlwYXJhIiBLw7ZwY2tl?= <hello@capypara.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 002/100] ministream: init at 0.99.1
Date: Thu, 03 Sep 2026 11:48:36 +0000
Message-ID: <559510.patch.90c397e1d5e7@nixpkgs.nixlore.dev>
In-Reply-To: <559510@nixpkgs.nixlore.dev>
References: <559510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559510/commits/90c397e1d5e783ca956e0217e0c28ff105e22f99
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.gnome.org/GNOME/ministream

Introduced as a lightweight replacement for appstream for libadwaita.
---
 pkgs/by-name/mi/ministream/package.nix | 76 ++++++++++++++++++++++++++
 1 file changed, 76 insertions(+)
 create mode 100644 pkgs/by-name/mi/ministream/package.nix

diff --git a/pkgs/by-name/mi/ministream/package.nix b/pkgs/by-name/mi/ministream/package.nix
new file mode 100644
index 000000000000..51e50bd5a934
--- /dev/null
+++ b/pkgs/by-name/mi/ministream/package.nix
@@ -0,0 +1,76 @@
+{
+  lib,
+  stdenv,
+  buildPackages,
+  fetchurl,
+  meson,
+  ninja,
+  pkg-config,
+  glib,
+  testers,
+  gnome,
+  gobject-introspection,
+  withIntrospection ?
+    lib.meta.availableOn stdenv.hostPlatform gobject-introspection
+    && stdenv.hostPlatform.emulatorAvailable buildPackages,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "ministream";
+  version = "0.99.1";
+
+  src = fetchurl {
+    url = "mirror://gnome/sources/ministream/${lib.versions.majorMinor finalAttrs.version}/ministream-${finalAttrs.version}.tar.xz";
+    hash = "sha256-TIY7WI+pofjgu0akNXysVzdoLYLQkilxVokUX8NKrYM=";
+  };
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    pkg-config
+  ]
+  ++ lib.optionals withIntrospection [
+    gobject-introspection
+  ];
+
+  buildInputs = [
+    glib
+  ];
+
+  mesonFlags = [
+    (lib.mesonEnable "as-compare" false)
+    (lib.mesonEnable "introspection" withIntrospection)
+    (lib.mesonBool "tests" finalAttrs.finalPackage.doCheck)
+  ];
+
+  doCheck = true;
+
+  passthru = {
+    tests.pkg-config = testers.hasPkgConfigModules {
+      package = finalAttrs.finalPackage;
+      versionCheck = true;
+    };
+    updateScript = gnome.updateScript {
+      packageName = "ministream";
+    };
+  };
+
+  meta = {
+    description = "Subset of libappstream for libadwaita";
+    longDescription = ''
+      Ministream is a small subset of libappstream, intended to be used by
+      libadwaita to automatically populate its AboutDialog with data
+      contained in the application's AppStream manifest. Unlike libappstream,
+      this library only depends on GLib.
+    '';
+    homepage = "https://gitlab.gnome.org/GNOME/ministream";
+    changelog = "https://gitlab.gnome.org/GNOME/ministream/-/blob/${finalAttrs.version}/NEWS";
+    license = lib.licenses.lgpl21Plus;
+    teams = [ lib.teams.gnome ];
+    platforms = lib.platforms.unix;
+    pkgConfigModules = [ "ministream" ];
+  };
+})
