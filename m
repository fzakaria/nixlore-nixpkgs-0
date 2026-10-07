From: "rnhmjoj" <rnhmjoj@eurofusion.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/18] vapoursynth-eedi3: unstable-2019-09-30 -> 10
Date: Wed, 07 Oct 2026 07:01:02 +0000
Message-ID: <571200.patch.871e0fd5de60@nixpkgs.nixlore.dev>
In-Reply-To: <571200@nixpkgs.nixlore.dev>
References: <571200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571200/commits/871e0fd5de60433d386ffd3c613660733e691cb3
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/va/vapoursynth-eedi3/package.nix | 55 -------------------
 .../vapoursynth-eedi3/default.nix             | 42 ++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 3 files changed, 44 insertions(+), 55 deletions(-)
 delete mode 100644 pkgs/by-name/va/vapoursynth-eedi3/package.nix
 create mode 100644 pkgs/development/python-modules/vapoursynth-eedi3/default.nix

diff --git a/pkgs/by-name/va/vapoursynth-eedi3/package.nix b/pkgs/by-name/va/vapoursynth-eedi3/package.nix
deleted file mode 100644
index 79c146701e1d..000000000000
--- a/pkgs/by-name/va/vapoursynth-eedi3/package.nix
+++ /dev/null
@@ -1,55 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  meson,
-  ninja,
-  pkg-config,
-  boost,
-  vapoursynth,
-  opencl-headers,
-  ocl-icd,
-  openclSupport ? true,
-}:
-
-stdenv.mkDerivation {
-  pname = "vapoursynth-eedi3";
-  version = "unstable-2019-09-30";
-
-  src = fetchFromGitHub {
-    owner = "HolyWu";
-    repo = "VapourSynth-EEDI3";
-    rev = "d11bdb37c7a7118cd095b53d9f8fbbac02a06ac0";
-    hash = "sha256-MIUf6sOnJ2uqGw3ixEHy1ijzlLFkQauwtm1vfgmYmcg=";
-  };
-
-  nativeBuildInputs = [
-    meson
-    ninja
-    pkg-config
-  ];
-
-  buildInputs = [
-    boost
-    vapoursynth
-  ]
-  ++ lib.optionals openclSupport [
-    ocl-icd
-    opencl-headers
-  ];
-
-  postPatch = ''
-    substituteInPlace meson.build \
-      --replace-fail "vapoursynth_dep.get_pkgconfig_variable('libdir')" "get_option('libdir')"
-  '';
-
-  mesonFlags = [ (lib.mesonBool "opencl" openclSupport) ];
-
-  meta = {
-    description = "Filter for VapourSynth";
-    homepage = "https://github.com/HolyWu/VapourSynth-EEDI3";
-    license = lib.licenses.gpl2Plus;
-    maintainers = with lib.maintainers; [ snaki ];
-    platforms = lib.platforms.x86_64;
-  };
-}
diff --git a/pkgs/development/python-modules/vapoursynth-eedi3/default.nix b/pkgs/development/python-modules/vapoursynth-eedi3/default.nix
new file mode 100644
index 000000000000..96f95b42bf44
--- /dev/null
+++ b/pkgs/development/python-modules/vapoursynth-eedi3/default.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildPythonPackage,
+  meson-python,
+  vapoursynth,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "vapoursynth-eedi3";
+  version = "10";
+
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "HolyWu";
+    repo = "VapourSynth-EEDI3";
+    rev = "r${finalAttrs.version}";
+    hash = "sha256-figlALEzlATwuwFNo5rGcMjunt2W5R/hQHjwsveNbdY=";
+  };
+
+  build-system = [ meson-python ];
+
+  buildInputs = [ vapoursynth ];
+
+  postPatch = ''
+    # Fix missing FLT_MAX
+    sed -i EEDI3/EEDI3.h -e '3i #include <cfloat>'
+  '';
+
+  mesonFlags = [
+    "-Db_lto=false" # fails with undefined symbols if on
+  ];
+
+  meta = {
+    description = "Filter for VapourSynth";
+    homepage = "https://github.com/HolyWu/VapourSynth-EEDI3";
+    license = lib.licenses.gpl2Plus;
+    maintainers = with lib.maintainers; [ snaki ];
+    platforms = lib.platforms.x86_64;
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index ef42f9937364..cc81a10d33e8 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -22672,6 +22672,8 @@ self: super: with self; {
 
   vapoursynth-mvtools = callPackage ../development/python-modules/vapoursynth-mvtools { };
 
+  vapoursynth-eedi3 = callPackage ../development/python-modules/vapoursynth-eedi3 { };
+
   variants = callPackage ../development/python-modules/variants { };
 
   varint = callPackage ../development/python-modules/varint { };
