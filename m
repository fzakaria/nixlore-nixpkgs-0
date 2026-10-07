From: "rnhmjoj" <rnhmjoj@eurofusion.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/18] vapoursynth-mvtools: move under python3Packages
Date: Wed, 07 Oct 2026 07:00:58 +0000
Message-ID: <571200.patch.3c4d0f022949@nixpkgs.nixlore.dev>
In-Reply-To: <571200@nixpkgs.nixlore.dev>
References: <571200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571200/commits/3c4d0f022949d8d47db9f663c61e9fb39f137fc5
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../va/vapoursynth-mvtools/package.nix        | 50 ------------------
 .../vapoursynth-mvtools/default.nix           | 51 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 3 files changed, 53 insertions(+), 50 deletions(-)
 delete mode 100644 pkgs/by-name/va/vapoursynth-mvtools/package.nix
 create mode 100644 pkgs/development/python-modules/vapoursynth-mvtools/default.nix

diff --git a/pkgs/by-name/va/vapoursynth-mvtools/package.nix b/pkgs/by-name/va/vapoursynth-mvtools/package.nix
deleted file mode 100644
index e4df361bac06..000000000000
--- a/pkgs/by-name/va/vapoursynth-mvtools/package.nix
+++ /dev/null
@@ -1,50 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchPypi,
-  python3Packages,
-  vapoursynth,
-  pkg-config,
-  nasm,
-  fftwFloat,
-}:
-
-python3Packages.buildPythonPackage (finalAttrs: {
-  pname = "vapoursynth-mvtools";
-  version = "29";
-  pyproject = true;
-
-  src = fetchPypi {
-    pname = "vapoursynth_mvtools";
-    inherit (finalAttrs) version;
-    hash = "sha256-4XTunwe8xAWMVyVZVy3lxE46hHsI3WWFIKkTCicsWH4=";
-  };
-
-  # Fails with undefined symbols if on
-  mesonFlags = [ "-Db_lto=false" ];
-
-  postPatch = ''
-    substituteInPlace src/MVDepan.cpp --replace-fail isfinite std::isfinite
-  '';
-
-  build-system = [
-    python3Packages.meson-python
-  ];
-
-  nativeBuildInputs = [
-    nasm
-    pkg-config
-  ];
-
-  buildInputs = [
-    vapoursynth
-    fftwFloat
-  ];
-
-  meta = {
-    description = "Set of filters for motion estimation and compensation";
-    homepage = "https://github.com/dubhatervapoursynth/vapoursynth-mvtools";
-    license = lib.licenses.gpl2;
-    maintainers = with lib.maintainers; [ rnhmjoj ];
-  };
-})
diff --git a/pkgs/development/python-modules/vapoursynth-mvtools/default.nix b/pkgs/development/python-modules/vapoursynth-mvtools/default.nix
new file mode 100644
index 000000000000..ddf771849144
--- /dev/null
+++ b/pkgs/development/python-modules/vapoursynth-mvtools/default.nix
@@ -0,0 +1,51 @@
+{
+  lib,
+  stdenv,
+  fetchPypi,
+  buildPythonPackage,
+  vapoursynth,
+  meson-python,
+  pkg-config,
+  nasm,
+  fftwFloat,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "vapoursynth-mvtools";
+  version = "29";
+  pyproject = true;
+
+  src = fetchPypi {
+    pname = "vapoursynth_mvtools";
+    inherit (finalAttrs) version;
+    hash = "sha256-4XTunwe8xAWMVyVZVy3lxE46hHsI3WWFIKkTCicsWH4=";
+  };
+
+  # Fails with undefined symbols if on
+  mesonFlags = [ "-Db_lto=false" ];
+
+  postPatch = ''
+    substituteInPlace src/MVDepan.cpp --replace-fail isfinite std::isfinite
+  '';
+
+  build-system = [
+    meson-python
+  ];
+
+  nativeBuildInputs = [
+    nasm
+    pkg-config
+  ];
+
+  buildInputs = [
+    vapoursynth
+    fftwFloat
+  ];
+
+  meta = {
+    description = "Set of filters for motion estimation and compensation";
+    homepage = "https://github.com/dubhatervapoursynth/vapoursynth-mvtools";
+    license = lib.licenses.gpl2;
+    maintainers = with lib.maintainers; [ rnhmjoj ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 7ff612475985..3fc57620e3af 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -22668,6 +22668,8 @@ self: super: with self; {
 
   vapoursynth = callPackage ../development/python-modules/vapoursynth { };
 
+  vapoursynth-mvtools = callPackage ../development/python-modules/vapoursynth-mvtools { };
+
   variants = callPackage ../development/python-modules/variants { };
 
   varint = callPackage ../development/python-modules/varint { };
