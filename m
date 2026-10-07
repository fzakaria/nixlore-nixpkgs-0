From: "rnhmjoj" <rnhmjoj@eurofusion.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/18] vapoursynth-bestsource: 13 -> 23
Date: Wed, 07 Oct 2026 07:01:04 +0000
Message-ID: <571200.patch.a7b68db18123@nixpkgs.nixlore.dev>
In-Reply-To: <571200@nixpkgs.nixlore.dev>
References: <571200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571200/commits/a7b68db181232a9da1d94c19a774f2ec1e99de45
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../va/vapoursynth-bestsource/package.nix     | 64 ----------------
 .../vapoursynth-bestsource/default.nix        | 73 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 3 files changed, 75 insertions(+), 64 deletions(-)
 delete mode 100644 pkgs/by-name/va/vapoursynth-bestsource/package.nix
 create mode 100644 pkgs/development/python-modules/vapoursynth-bestsource/default.nix

diff --git a/pkgs/by-name/va/vapoursynth-bestsource/package.nix b/pkgs/by-name/va/vapoursynth-bestsource/package.nix
deleted file mode 100644
index bff856f32a55..000000000000
--- a/pkgs/by-name/va/vapoursynth-bestsource/package.nix
+++ /dev/null
@@ -1,64 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  meson,
-  ninja,
-  pkg-config,
-  vapoursynth,
-  ffmpeg,
-  xxhash,
-  gitUpdater,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "vapoursynth-bestsource";
-  version = "13";
-
-  outputs = [
-    "out"
-    "dev"
-  ];
-
-  src = fetchFromGitHub {
-    fetchSubmodules = true;
-    owner = "vapoursynth";
-    repo = "bestsource";
-    tag = "R${finalAttrs.version}";
-    hash = "sha256-c+FMFWICDS8Plj6GE2vvhWPmf56Vk10j41HUK1q20/U=";
-  };
-
-  nativeBuildInputs = [
-    meson
-    ninja
-    pkg-config
-  ];
-
-  buildInputs = [
-    vapoursynth
-    (ffmpeg.override { withLcms2 = true; })
-    xxhash
-  ];
-
-  postPatch = ''
-    substituteInPlace meson.build \
-      --replace-fail "vapoursynth_dep.get_variable(pkgconfig: 'libdir')" "get_option('libdir')"
-  '';
-
-  passthru.updateScript = gitUpdater {
-    rev-prefix = "R";
-    ignoredVersions = "*-RC*";
-  };
-
-  meta = {
-    description = "Wrapper library around FFmpeg that ensures sample and frame accurate access to audio and video";
-    homepage = "https://github.com/vapoursynth/bestsource";
-    license = with lib.licenses; [
-      mit
-      wtfpl
-      gpl2Plus
-    ];
-    maintainers = with lib.maintainers; [ snaki ];
-    platforms = lib.platforms.all;
-  };
-})
diff --git a/pkgs/development/python-modules/vapoursynth-bestsource/default.nix b/pkgs/development/python-modules/vapoursynth-bestsource/default.nix
new file mode 100644
index 000000000000..4b57c08796a4
--- /dev/null
+++ b/pkgs/development/python-modules/vapoursynth-bestsource/default.nix
@@ -0,0 +1,73 @@
+{
+  lib,
+  pkgs,
+  buildPythonPackage,
+  fetchFromGitHub,
+  meson-python,
+  ninja,
+  pkg-config,
+  vapoursynth,
+  ffmpeg,
+  xxhash,
+  libp2p,
+  gitUpdater,
+  vulkan-headers,
+  avisynthplus,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "vapoursynth-bestsource";
+  version = "23";
+
+  pyproject = true;
+
+  outputs = [
+    "out"
+    "dev"
+  ];
+
+  src = fetchFromGitHub {
+    fetchSubmodules = true;
+    owner = "vapoursynth";
+    repo = "bestsource";
+    tag = "R${finalAttrs.version}";
+    hash = "sha256-ID0s4eIcRC0RKx6i15vufjq+AdSvSnaaUFjdvsvMzBc=";
+  };
+
+  postPatch = ''
+    substituteInPlace meson.build --replace-fail avisynthplus avisynth
+  '';
+
+  build-system = [ meson-python ];
+
+  nativeBuildInputs = [
+    ninja
+    pkg-config
+  ];
+
+  buildInputs = [
+    vapoursynth
+    (ffmpeg.override { withLcms2 = true; })
+    pkgs.xxhash
+    libp2p
+    vulkan-headers
+    avisynthplus.dev
+  ];
+
+  passthru.updateScript = gitUpdater {
+    rev-prefix = "R";
+    ignoredVersions = "*-RC*";
+  };
+
+  meta = {
+    description = "Wrapper library around FFmpeg that ensures sample and frame accurate access to audio and video";
+    homepage = "https://github.com/vapoursynth/bestsource";
+    license = with lib.licenses; [
+      mit
+      wtfpl
+      gpl2Plus
+    ];
+    maintainers = with lib.maintainers; [ snaki ];
+    platforms = lib.platforms.all;
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index cc81a10d33e8..6ef63482a0f4 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -22674,6 +22674,8 @@ self: super: with self; {
 
   vapoursynth-eedi3 = callPackage ../development/python-modules/vapoursynth-eedi3 { };
 
+  vapoursynth-bestsource = callPackage ../development/python-modules/vapoursynth-bestsource { };
+
   variants = callPackage ../development/python-modules/variants { };
 
   varint = callPackage ../development/python-modules/varint { };
