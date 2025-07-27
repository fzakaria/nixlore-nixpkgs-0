From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.sipsimple: init at 5.3.3.2
Date: Sun, 27 Jul 2025 17:56:14 +0000
Message-ID: <428896.patch.bc5fb869bb6d@nixpkgs.nixlore.dev>
In-Reply-To: <428896@nixpkgs.nixlore.dev>
References: <428896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428896/commits/bc5fb869bb6d461d31d346e69c3c42fbe4d24375
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

NGI project.

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 .../python-modules/sipsimple/default.nix      | 136 ++++++++++++++++++
 pkgs/top-level/python-packages.nix            |   2 +
 2 files changed, 138 insertions(+)
 create mode 100644 pkgs/development/python-modules/sipsimple/default.nix

diff --git a/pkgs/development/python-modules/sipsimple/default.nix b/pkgs/development/python-modules/sipsimple/default.nix
new file mode 100644
index 000000000000..9f8368984ef3
--- /dev/null
+++ b/pkgs/development/python-modules/sipsimple/default.nix
@@ -0,0 +1,136 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  fetchurl,
+  fetchpatch,
+  cython,
+  setuptools,
+  alsa-lib,
+  ffmpeg,
+  libopus,
+  libuuid,
+  libv4l,
+  libvpx,
+  opencore-amr,
+  openssl,
+  pkg-config,
+  sqlite,
+  x264,
+  python3-application,
+}:
+
+let
+  extDeps = {
+    pjsip = rec {
+      # Hardcoded in get_dependencies.sh, checked at buildtime
+      # need tarball specifically for buildscript to detect it
+      version = "2.10";
+      src = fetchurl {
+        url = "https://github.com/pjsip/pjproject/archive/${version}.tar.gz";
+        hash = "sha256-k2pMW5hgG1IyVGOjl93xGrQQbGp7BPjcfN03fvu1l94=";
+      };
+    };
+    zrtpcpp = rec {
+      # Hardcoded in get_dependencies.sh, NOT checked at buildtime
+      rev = "6b3cd8e6783642292bad0c21e3e5e5ce45ff3e03";
+      src = fetchFromGitHub {
+        owner = "wernerd";
+        repo = "ZRTPCPP";
+        inherit rev;
+        hash = "sha256-kJlGPVA+yfn7fuRjXU0p234VcZBAf1MU4gRKuPotfog=";
+      };
+    };
+  };
+in
+buildPythonPackage rec {
+  pname = "python3-sipsimple";
+  version = "5.3.3.2";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "AGProjects";
+    repo = "python3-sipsimple";
+    tag = "${version}-mac";
+    hash = "sha256-kDXVzLmgfXxm8phKrV7DvPuZ9O2iNFo1s6Lc0jcc/dM=";
+  };
+
+  patches = [
+    # Remove when version > 5.3.3.2-mac
+    (fetchpatch {
+      name = "0001-python3-sipsimple-port-to-cython-3.patch";
+      url = "https://github.com/AGProjects/python3-sipsimple/commit/ccbbbb0225b2417bdf6ae07da96bffe367e242be.patch";
+      hash = "sha256-MBiM9/yS5yX9QoZT7p76PI2rbBr22fZw6TAT4tw9iZk=";
+    })
+  ];
+
+  postPatch = ''
+    substituteInPlace get_dependencies.sh \
+      --replace-fail 'sudo apt' 'echo Skipping sudo apt'
+  '';
+
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  build-system = [
+    cython
+    setuptools
+  ];
+
+  buildInputs = [
+    alsa-lib
+    ffmpeg
+    libopus
+    libuuid
+    libv4l
+    libvpx
+    opencore-amr
+    openssl
+    sqlite
+    x264
+  ];
+
+  dependencies = [
+    python3-application
+  ];
+
+  preConfigure = ''
+    ln -s ${passthru.extDeps.pjsip.src} deps/${passthru.extDeps.pjsip.version}.tar.gz
+    cp -r --no-preserve=all ${passthru.extDeps.zrtpcpp.src} deps/ZRTPCPP
+
+    bash ./get_dependencies.sh
+
+    # Fails to link some static libs due to missing -lc DSO. Just use the compiler frontend instead of raw ld.
+    substituteInPlace deps/pjsip/build/rules.mak \
+      --replace-fail '$(LD)' "$CC"
+
+    # Incompatible pointers (not const)
+    substituteInPlace deps/pjsip/pjmedia/src/pjmedia-codec/ffmpeg_vid_codecs.c \
+      --replace-fail '&payload,' '(const pj_uint8_t **)&payload,'
+  '';
+
+  # no upstream tests exist
+  doCheck = false;
+
+  pythonImportsCheck = [ "sipsimple" ];
+
+  passthru = {
+    inherit extDeps;
+  };
+
+  meta = {
+    description = "SIP SIMPLE SDK written in Python";
+    homepage = "https://sipsimpleclient.org/";
+    downloadPage = "https://github.com/AGProjects/python3-sipsimple";
+    license = lib.licenses.gpl3Plus;
+    teams = [ lib.teams.ngi ];
+    maintainers = [ lib.maintainers.ethancedwards8 ];
+    badPlatforms = [
+      # ../../webrtc/src/webrtc//modules/audio_processing/aec/aec_core_sse2.c:15:10: fatal error: emmintrin.h: No such file or directory
+      "aarch64-linux"
+    ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index c85cb1d2f56b..a3a403feda2b 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -16481,6 +16481,8 @@ self: super: with self; {
 
   siphashc = callPackage ../development/python-modules/siphashc { };
 
+  sipsimple = callPackage ../development/python-modules/sipsimple { };
+
   sipyco = callPackage ../development/python-modules/sipyco { };
 
   sirius = toPythonModule (
