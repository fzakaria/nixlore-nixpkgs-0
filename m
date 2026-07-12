From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/14] python3Packages.dbus-python: Switch to `finalAttrs` pattern
Date: Sun, 12 Jul 2026 19:43:37 +0000
Message-ID: <541162.patch.bd7d39cc94a3@nixpkgs.nixlore.dev>
In-Reply-To: <541162@nixpkgs.nixlore.dev>
References: <541162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541162/commits/bd7d39cc94a38a94a2b021863a93c1ef1f0b1a87
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It was not supported when 6ffea0de4c13c1987adec5e06f369514c1b15eb2 was introduced.
---
 .../python-modules/dbus-python/default.nix    | 158 +++++++++---------
 1 file changed, 79 insertions(+), 79 deletions(-)

diff --git a/pkgs/development/python-modules/dbus-python/default.nix b/pkgs/development/python-modules/dbus-python/default.nix
index ed518d645081..fe04c86a5a55 100644
--- a/pkgs/development/python-modules/dbus-python/default.nix
+++ b/pkgs/development/python-modules/dbus-python/default.nix
@@ -16,83 +16,83 @@
   dbus-glib,
 }:
 
-lib.fix (
-  finalPackage:
-  buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
+  pname = "dbus-python";
+  version = "1.4.0";
+  pyproject = true;
+
+  disabled = isPyPy;
+
+  outputs = [
+    "out"
+    "dev"
+  ];
+
+  src = fetchPypi {
     pname = "dbus-python";
-    version = "1.4.0";
-    pyproject = true;
-
-    disabled = isPyPy;
-
-    outputs = [
-      "out"
-      "dev"
-    ];
-
-    src = fetchPypi {
-      inherit pname version;
-      hash = "sha256-mRZm5Jj2Db8+Sbi3Z49VWbimUDT99hquYs3s232Jx3A=";
-    };
-
-    patches = [
-      # reduce required dependencies
-      # https://gitlab.freedesktop.org/dbus/dbus-python/-/merge_requests/23
-      (fetchpatch {
-        url = "https://gitlab.freedesktop.org/dbus/dbus-python/-/commit/d5e19698a8d6e1485f05b67a5b2daa2392819aaf.patch";
-        hash = "sha256-Rmj/ByRLiLnIF3JsMBElJugxsG8IARcBdixLhoWgIYU=";
-      })
-    ];
-
-    postPatch = ''
-      # we provide patchelf natively, not through the python package
-      sed -i '/patchelf/d' pyproject.toml
-
-      patchShebangs test/*.sh
-    '';
-
-    nativeBuildInputs = [
-      dbus # build systems checks for `dbus-run-session` in PATH
-      meson
-      meson-python
-      pkg-config
-    ];
-
-    buildInputs = [
-      dbus
-      dbus-glib
-    ];
-
-    mesonFlags = [ (lib.mesonBool "tests" finalPackage.doInstallCheck) ];
-
-    # workaround bug in meson-python
-    # https://github.com/mesonbuild/meson-python/issues/240
-    postInstall = ''
-      mkdir -p $dev/lib
-      mv $out/${python.sitePackages}/.dbus_python.mesonpy.libs/pkgconfig/ $dev/lib
-    '';
-
-    # make sure the Cflags in the pkgconfig file are correct and make the structure backwards compatible
-    postFixup = ''
-      ln -s $dev/include/*/dbus_python/dbus-1.0/ $dev/include/dbus-1.0
-    '';
-
-    nativeCheckInputs = [ dbus.out ];
-
-    checkPhase = ''
-      runHook preCheck
-
-      meson test -C build --no-rebuild --print-errorlogs --timeout-multiplier 0
-
-      runHook postCheck
-    '';
-
-    meta = {
-      description = "Python DBus bindings";
-      homepage = "https://gitlab.freedesktop.org/dbus/dbus-python";
-      license = lib.licenses.mit;
-      platforms = dbus.meta.platforms;
-      maintainers = [ ];
-    };
-  }
-)
+    inherit (finalAttrs) version;
+    hash = "sha256-mRZm5Jj2Db8+Sbi3Z49VWbimUDT99hquYs3s232Jx3A=";
+  };
+
+  patches = [
+    # reduce required dependencies
+    # https://gitlab.freedesktop.org/dbus/dbus-python/-/merge_requests/23
+    (fetchpatch {
+      url = "https://gitlab.freedesktop.org/dbus/dbus-python/-/commit/d5e19698a8d6e1485f05b67a5b2daa2392819aaf.patch";
+      hash = "sha256-Rmj/ByRLiLnIF3JsMBElJugxsG8IARcBdixLhoWgIYU=";
+    })
+  ];
+
+  postPatch = ''
+    # we provide patchelf natively, not through the python package
+    sed -i '/patchelf/d' pyproject.toml
+
+    patchShebangs test/*.sh
+  '';
+
+  nativeBuildInputs = [
+    dbus # build systems checks for `dbus-run-session` in PATH
+    meson
+    meson-python
+    pkg-config
+  ];
+
+  buildInputs = [
+    dbus
+    dbus-glib
+  ];
+
+  mesonFlags = [
+    (lib.mesonBool "tests" finalAttrs.finalPackage.doInstallCheck)
+  ];
+
+  # workaround bug in meson-python
+  # https://github.com/mesonbuild/meson-python/issues/240
+  postInstall = ''
+    mkdir -p $dev/lib
+    mv $out/${python.sitePackages}/.dbus_python.mesonpy.libs/pkgconfig/ $dev/lib
+  '';
+
+  # make sure the Cflags in the pkgconfig file are correct and make the structure backwards compatible
+  postFixup = ''
+    ln -s $dev/include/*/dbus_python/dbus-1.0/ $dev/include/dbus-1.0
+  '';
+
+  nativeCheckInputs = [ dbus.out ];
+
+  checkPhase = ''
+    runHook preCheck
+
+    meson test -C build --no-rebuild --print-errorlogs --timeout-multiplier 0
+
+    runHook postCheck
+  '';
+
+  meta = {
+    description = "Python DBus bindings";
+    homepage = "https://gitlab.freedesktop.org/dbus/dbus-python";
+    license = lib.licenses.mit;
+    platforms = dbus.meta.platforms;
+    maintainers = [ ];
+  };
+})
