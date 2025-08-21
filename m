From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 26/31] jack-example-tools: move to by-name
Date: Thu, 21 Aug 2025 08:34:22 +0000
Message-ID: <435514.patch.6c7ad09fd633@nixpkgs.nixlore.dev>
In-Reply-To: <435514@nixpkgs.nixlore.dev>
References: <435514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435514/commits/6c7ad09fd633982a5d9731fe38cc094bac63d452
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/ja/jack-example-tools/package.nix | 71 +++++++++++++++++++
 pkgs/misc/jackaudio/tools.nix                 | 71 -------------------
 pkgs/top-level/all-packages.nix               |  5 --
 3 files changed, 71 insertions(+), 76 deletions(-)
 create mode 100644 pkgs/by-name/ja/jack-example-tools/package.nix
 delete mode 100644 pkgs/misc/jackaudio/tools.nix

diff --git a/pkgs/by-name/ja/jack-example-tools/package.nix b/pkgs/by-name/ja/jack-example-tools/package.nix
new file mode 100644
index 000000000000..dc7faf4849fa
--- /dev/null
+++ b/pkgs/by-name/ja/jack-example-tools/package.nix
@@ -0,0 +1,71 @@
+{
+  stdenv,
+  lib,
+
+  fetchFromGitHub,
+
+  pkg-config,
+  meson,
+  ninja,
+
+  jack2,
+  alsa-lib,
+  libopus,
+  libsamplerate,
+  libsndfile,
+  readline,
+  zita-alsa-pcmi,
+  zita-resampler,
+
+  enableAlsa ? stdenv.hostPlatform.isLinux,
+}:
+
+stdenv.mkDerivation (final: {
+  pname = "jack-example-tools";
+  version = "4";
+
+  src = fetchFromGitHub {
+    owner = "jackaudio";
+    repo = "jack-example-tools";
+    rev = "tags/${final.version}";
+    hash = "sha256-5jmynNxwNVLxEZ1MaqQUG6kRwipDkjhrdDCbZHtmAHk=";
+  };
+
+  postPatch = ''
+    patchShebangs scripts
+  '';
+
+  nativeBuildInputs = [
+    pkg-config
+    meson
+    ninja
+  ];
+  buildInputs = [
+    jack2
+    (libopus.override { withCustomModes = true; })
+    libsamplerate
+    libsndfile
+    readline
+  ]
+  ++ lib.optionals enableAlsa [
+    alsa-lib
+    zita-alsa-pcmi
+    zita-resampler
+  ];
+
+  mesonFlags = [
+    (lib.mesonEnable "alsa_in_out" enableAlsa)
+    (lib.mesonEnable "zalsa" enableAlsa)
+  ];
+
+  # no tests defined, but prepare for some in the future.
+  doCheck = true;
+
+  meta = with lib; {
+    description = "Official examples and tools from the JACK project";
+    homepage = "https://jackaudio.org";
+    license = licenses.gpl2Plus;
+    platforms = platforms.unix;
+    maintainers = [ ];
+  };
+})
diff --git a/pkgs/misc/jackaudio/tools.nix b/pkgs/misc/jackaudio/tools.nix
deleted file mode 100644
index 976cab0e16c8..000000000000
--- a/pkgs/misc/jackaudio/tools.nix
+++ /dev/null
@@ -1,71 +0,0 @@
-{
-  stdenv,
-  lib,
-
-  fetchFromGitHub,
-
-  pkg-config,
-  meson,
-  ninja,
-
-  jack,
-  alsa-lib,
-  libopus,
-  libsamplerate,
-  libsndfile,
-  readline,
-  zita-alsa-pcmi,
-  zita-resampler,
-
-  enableAlsa ? stdenv.hostPlatform.isLinux,
-}:
-
-stdenv.mkDerivation (final: {
-  pname = "jack-example-tools";
-  version = "4";
-
-  src = fetchFromGitHub {
-    owner = "jackaudio";
-    repo = "jack-example-tools";
-    rev = "tags/${final.version}";
-    hash = "sha256-5jmynNxwNVLxEZ1MaqQUG6kRwipDkjhrdDCbZHtmAHk=";
-  };
-
-  postPatch = ''
-    patchShebangs scripts
-  '';
-
-  nativeBuildInputs = [
-    pkg-config
-    meson
-    ninja
-  ];
-  buildInputs = [
-    jack
-    libopus
-    libsamplerate
-    libsndfile
-    readline
-  ]
-  ++ lib.optionals enableAlsa [
-    alsa-lib
-    zita-alsa-pcmi
-    zita-resampler
-  ];
-
-  mesonFlags = [
-    (lib.mesonEnable "alsa_in_out" enableAlsa)
-    (lib.mesonEnable "zalsa" enableAlsa)
-  ];
-
-  # no tests defined, but prepare for some in the future.
-  doCheck = true;
-
-  meta = with lib; {
-    description = "Official examples and tools from the JACK project";
-    homepage = "https://jackaudio.org";
-    license = licenses.gpl2Plus;
-    platforms = platforms.unix;
-    maintainers = [ ];
-  };
-})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f1fdc283adb9..25162d3d5113 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -15398,11 +15398,6 @@ with pkgs;
 
   libjack2 = jack2.override { prefix = "lib"; };
 
-  jack-example-tools = callPackage ../misc/jackaudio/tools.nix {
-    libopus = libopus.override { withCustomModes = true; };
-    jack = jack2;
-  };
-
   jack-autoconnect = libsForQt5.callPackage ../applications/audio/jack-autoconnect { };
   jack_autoconnect = jack-autoconnect;
 
