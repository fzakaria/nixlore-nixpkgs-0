From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/10] python314Packages.aubio-ledfx: init at 0.4.11 and replace python3Packages.aubio
Date: Thu, 23 Apr 2026 01:18:54 +0000
Message-ID: <512613.patch.e7c071f1da22@nixpkgs.nixlore.dev>
In-Reply-To: <512613@nixpkgs.nixlore.dev>
References: <512613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512613/commits/e7c071f1da22ef37eb4d7f2117ef9e3ea1dd297b
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/aubio-ledfx/default.nix    | 59 +++++++++++++++++++
 .../python-modules/aubio/default.nix          | 54 -----------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 +-
 4 files changed, 61 insertions(+), 55 deletions(-)
 create mode 100644 pkgs/development/python-modules/aubio-ledfx/default.nix
 delete mode 100644 pkgs/development/python-modules/aubio/default.nix

diff --git a/pkgs/development/python-modules/aubio-ledfx/default.nix b/pkgs/development/python-modules/aubio-ledfx/default.nix
new file mode 100644
index 000000000000..91a0842961f1
--- /dev/null
+++ b/pkgs/development/python-modules/aubio-ledfx/default.nix
@@ -0,0 +1,59 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  ffmpeg-headless,
+  libsamplerate,
+  libsndfile,
+  meson-python,
+  numpy,
+  pkg-config,
+  pytestCheckHook,
+  rubberband,
+  setuptools,
+  stdenv,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "aubio-ledfx";
+  version = "0.4.11";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "LedFx";
+    repo = "aubio-ledfx";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-ec6QiTj1AOza+ggJPl3EULNDB/rrpCDZW0HaSywy/4E=";
+  };
+
+  build-system = [
+    meson-python
+    setuptools
+  ];
+
+  dependencies = [ numpy ];
+
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs = [
+    libsamplerate
+    libsndfile
+  ]
+  ++ lib.optionals stdenv.targetPlatform.isLinux [
+    ffmpeg-headless
+  ]
+  ++ lib.optionals (!stdenv.targetPlatform.isLinux) [
+    rubberband
+  ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  pythonImportsCheck = [ "aubio" ];
+
+  meta = {
+    description = "Collection of tools for music analysis";
+    homepage = "https://github.com/LedFx/aubio-ledfx";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ SuperSandro2000 ];
+  };
+})
diff --git a/pkgs/development/python-modules/aubio/default.nix b/pkgs/development/python-modules/aubio/default.nix
deleted file mode 100644
index 13fac161b8bf..000000000000
--- a/pkgs/development/python-modules/aubio/default.nix
+++ /dev/null
@@ -1,54 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-  fetchpatch,
-  setuptools,
-  numpy,
-  pytestCheckHook,
-  stdenv,
-  darwin,
-}:
-
-buildPythonPackage rec {
-  pname = "aubio";
-  version = "0.4.9";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "aubio";
-    repo = "aubio";
-    rev = version;
-    hash = "sha256-RvzhB1kQNP0IbAygwH2RBi/kSyuFPAHgsiCATPeMHTo=";
-  };
-
-  patches = [
-    (fetchpatch {
-      # fix "incompatible function pointer types initializing 'PyUFuncGenericFunction'"
-      name = "const-function-signature.patch";
-      url = "https://github.com/aubio/aubio/commit/95ff046c698156f21e2ca0d1d8a02c23ab76969f.patch";
-      hash = "sha256-qKcIPjpcZUizSN/t96WOiOn+IlsrlC0+g7gW77KejH0=";
-    })
-  ];
-
-  build-system = [ setuptools ];
-
-  dependencies = [ numpy ];
-
-  nativeCheckInputs = [ pytestCheckHook ];
-
-  pythonImportsCheck = [ "aubio" ];
-
-  disabledTests = [
-    # https://github.com/aubio/aubio/issues/413
-    "test_assign_cvec_phas_slice"
-  ];
-
-  meta = {
-    description = "Library for audio and music analysis";
-    homepage = "https://aubio.org";
-    changelog = "https://github.com/aubio/aubio/blob/${version}/ChangeLog";
-    license = lib.licenses.gpl3Plus;
-    maintainers = [ ];
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 6e18b1443885..0daa00db4ef9 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -94,6 +94,7 @@ mapAliases {
   async_stagger = throw "'async_stagger' has been renamed to/replaced by 'async-stagger'"; # Converted to throw 2025-10-29
   asyncio-nats-client = throw "'asyncio-nats-client' has been renamed to/replaced by 'nats-py'"; # Converted to throw 2025-10-29
   atsim_potentials = throw "'atsim_potentials' has been renamed to/replaced by 'atsim-potentials'"; # Converted to throw 2025-10-29
+  aubio = throw "'aubio' only direct user LedFX switched to a fork named 'aubio-ledfx', hence the aubio package has been replaced."; # Added 2026-04-20
   audio-metadata = throw "'audio-metadata' has been removed as it's unmaintained since 2020"; # Added 2026-03-12
   autotrash = throw "'autotrash' has been renamed to/replaced by 'super.pkgs.autotrash'"; # Converted to throw 2025-10-29
   av_13 = throw "'av_13' has been renamed to/replaced by 'av'"; # Added 2026-02-01
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index e8558e3a9521..2afb090434e2 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1220,7 +1220,7 @@ self: super: with self; {
 
   attrs-strict = callPackage ../development/python-modules/attrs-strict { };
 
-  aubio = callPackage ../development/python-modules/aubio { };
+  aubio-ledfx = callPackage ../development/python-modules/aubio-ledfx { };
 
   audible = callPackage ../development/python-modules/audible { };
 
