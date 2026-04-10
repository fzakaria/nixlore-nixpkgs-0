From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/59] octavePackages.fits: migrate to by-name
Date: Fri, 10 Apr 2026 00:40:38 +0000
Message-ID: <508480.patch.effef50cfb32@nixpkgs.nixlore.dev>
In-Reply-To: <508480@nixpkgs.nixlore.dev>
References: <508480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508480/commits/effef50cfb324c1033c5b87e76b21bb1db0ced01
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/fi/fits/package.nix               | 44 +++++++++++++++++++
 .../octave-modules/fits/default.nix           | 44 -------------------
 pkgs/top-level/octave-packages.nix            |  2 -
 3 files changed, 44 insertions(+), 46 deletions(-)
 create mode 100644 pkgs/development/octave-modules/by-name/fi/fits/package.nix
 delete mode 100644 pkgs/development/octave-modules/fits/default.nix

diff --git a/pkgs/development/octave-modules/by-name/fi/fits/package.nix b/pkgs/development/octave-modules/by-name/fi/fits/package.nix
new file mode 100644
index 000000000000..190a80d740f2
--- /dev/null
+++ b/pkgs/development/octave-modules/by-name/fi/fits/package.nix
@@ -0,0 +1,44 @@
+{
+  buildOctavePackage,
+  lib,
+  fetchurl,
+  cfitsio,
+  hdf5,
+  pkg-config,
+}:
+
+buildOctavePackage rec {
+  pname = "fits";
+  version = "1.0.7";
+
+  src = fetchurl {
+    url = "mirror://sourceforge/octave/${pname}-${version}.tar.gz";
+    sha256 = "0jab5wmrpifqphmrfkqcyrlpc0h4y4m735yc3avqqjajz1rl24lm";
+  };
+
+  # Found here: https://build.opensuse.org/package/view_file/science/octave-forge-fits/octave-forge-fits.spec?expand=1
+  patchPhase = ''
+    sed -i -s -e 's/D_NINT/octave::math::x_nint/g' src/*.cc
+  '';
+
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  buildInputs = [
+    hdf5
+  ];
+
+  propagatedBuildInputs = [
+    cfitsio
+  ];
+
+  meta = {
+    homepage = "https://gnu-octave.github.io/packages/fits/";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ ravenjoad ];
+    description = "Functions for reading, and writing FITS (Flexible Image Transport System) files using cfitsio";
+    # Hasn't been updated since 2015, and fails to build with octave >= 10.1.0
+    broken = true;
+  };
+}
diff --git a/pkgs/development/octave-modules/fits/default.nix b/pkgs/development/octave-modules/fits/default.nix
deleted file mode 100644
index 190a80d740f2..000000000000
--- a/pkgs/development/octave-modules/fits/default.nix
+++ /dev/null
@@ -1,44 +0,0 @@
-{
-  buildOctavePackage,
-  lib,
-  fetchurl,
-  cfitsio,
-  hdf5,
-  pkg-config,
-}:
-
-buildOctavePackage rec {
-  pname = "fits";
-  version = "1.0.7";
-
-  src = fetchurl {
-    url = "mirror://sourceforge/octave/${pname}-${version}.tar.gz";
-    sha256 = "0jab5wmrpifqphmrfkqcyrlpc0h4y4m735yc3avqqjajz1rl24lm";
-  };
-
-  # Found here: https://build.opensuse.org/package/view_file/science/octave-forge-fits/octave-forge-fits.spec?expand=1
-  patchPhase = ''
-    sed -i -s -e 's/D_NINT/octave::math::x_nint/g' src/*.cc
-  '';
-
-  nativeBuildInputs = [
-    pkg-config
-  ];
-
-  buildInputs = [
-    hdf5
-  ];
-
-  propagatedBuildInputs = [
-    cfitsio
-  ];
-
-  meta = {
-    homepage = "https://gnu-octave.github.io/packages/fits/";
-    license = lib.licenses.gpl3Plus;
-    maintainers = with lib.maintainers; [ ravenjoad ];
-    description = "Functions for reading, and writing FITS (Flexible Image Transport System) files using cfitsio";
-    # Hasn't been updated since 2015, and fails to build with octave >= 10.1.0
-    broken = true;
-  };
-}
diff --git a/pkgs/top-level/octave-packages.nix b/pkgs/top-level/octave-packages.nix
index 901fc6bff349..891ed953c0e6 100644
--- a/pkgs/top-level/octave-packages.nix
+++ b/pkgs/top-level/octave-packages.nix
@@ -65,8 +65,6 @@ makeScope newScope (
         writeRequiredOctavePackagesHook
         ;
 
-      fits = callPackage ../development/octave-modules/fits { };
-
       financial = callPackage ../development/octave-modules/financial { };
 
       fpl = callPackage ../development/octave-modules/fpl { };
