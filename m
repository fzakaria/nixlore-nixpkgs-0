From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 090/100] gweather-locations: init at 2025.1
Date: Thu, 19 Mar 2026 11:27:14 +0000
Message-ID: <501286.patch.e63ec1667715@nixpkgs.nixlore.dev>
In-Reply-To: <501286@nixpkgs.nixlore.dev>
References: <501286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501286/commits/e63ec16677151af16005924ed513914752213ab0
X-GitHub-Login: vitorpavani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Based on the libgweather packaging.

The git tag is 2026.1 but meson.build still says 2025.1, this should be fixed in next bump I guess.
---
 .../by-name/gw/gweather-locations/package.nix | 62 +++++++++++++++++++
 1 file changed, 62 insertions(+)
 create mode 100644 pkgs/by-name/gw/gweather-locations/package.nix

diff --git a/pkgs/by-name/gw/gweather-locations/package.nix b/pkgs/by-name/gw/gweather-locations/package.nix
new file mode 100644
index 000000000000..c0f6c7c571f2
--- /dev/null
+++ b/pkgs/by-name/gw/gweather-locations/package.nix
@@ -0,0 +1,62 @@
+{
+  stdenvNoCC,
+  lib,
+  fetchurl,
+  makeWrapper,
+  gettext,
+  meson,
+  ninja,
+  python3,
+  buildPackages,
+  gnome,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "gweather-locations";
+  version = "2025.1";
+
+  outputs = [
+    "out"
+    "dev"
+  ];
+
+  src = fetchurl {
+    url = "mirror://gnome/sources/gweather-locations/${lib.versions.major finalAttrs.version}/gweather-locations-${finalAttrs.version}.tar.xz";
+    hash = "sha256-VgnuBM9qxMx3IfMkG9jWn/6/DxtgIQ+t2IyGmkuITYc=";
+  };
+
+  strictDeps = true;
+
+  depsBuildBuild = [
+    makeWrapper
+  ];
+
+  nativeBuildInputs = [
+    gettext
+    meson
+    ninja
+    (python3.pythonOnBuildForHost.withPackages (ps: [ ps.pygobject3 ]))
+  ];
+
+  postPatch = ''
+    patchShebangs --build build-aux/gen_locations_variant.py
+    wrapProgram $PWD/build-aux/gen_locations_variant.py \
+      --prefix GI_TYPELIB_PATH : ${lib.getLib buildPackages.glib}/lib/girepository-1.0
+  '';
+
+  __structuredAttrs = true;
+
+  passthru = {
+    updateScript = gnome.updateScript {
+      packageName = "gweather-locations";
+    };
+  };
+
+  meta = {
+    description = "GWeather locations database";
+    homepage = "https://gitlab.gnome.org/GNOME/gweather-locations";
+    platforms = lib.platforms.unix;
+    license = lib.licenses.gpl2Plus;
+    teams = [ lib.teams.gnome ];
+  };
+})
