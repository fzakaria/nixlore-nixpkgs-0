From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/32] libao: move to pkgs/by-name
Date: Sat, 17 Jan 2026 00:06:28 +0000
Message-ID: <480855.patch.689ca79d015c@nixpkgs.nixlore.dev>
In-Reply-To: <480855@nixpkgs.nixlore.dev>
References: <480855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480855/commits/689ca79d015c0536f396eb97a47aebdfeb1c47d9
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 pkgs/by-name/li/libao/package.nix            | 72 ++++++++++++++++++++
 pkgs/development/libraries/libao/default.nix | 71 -------------------
 pkgs/top-level/all-packages.nix              |  4 --
 3 files changed, 72 insertions(+), 75 deletions(-)
 create mode 100644 pkgs/by-name/li/libao/package.nix
 delete mode 100644 pkgs/development/libraries/libao/default.nix

diff --git a/pkgs/by-name/li/libao/package.nix b/pkgs/by-name/li/libao/package.nix
new file mode 100644
index 000000000000..7e19c4782258
--- /dev/null
+++ b/pkgs/by-name/li/libao/package.nix
@@ -0,0 +1,72 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  fetchpatch,
+  autoreconfHook,
+  pkg-config,
+  libpulseaudio,
+  alsa-lib,
+  libcap,
+  config,
+  usePulseAudio ? config.pulseaudio or (lib.meta.availableOn stdenv.hostPlatform libpulseaudio),
+}:
+
+stdenv.mkDerivation rec {
+  version = "1.2.2";
+  pname = "libao";
+
+  # the github mirror is more up to date than downloads.xiph.org
+  src = fetchFromGitHub {
+    owner = "xiph";
+    repo = "libao";
+    rev = version;
+    sha256 = "0svgk4sc9kdhcsfyvbvgm5vpbg3sfr6z5rliflrw49v3x2i4vxq5";
+  };
+
+  patches = [
+    # add header time.h for nanosecond
+    (fetchpatch {
+      name = "nanosecond-header.patch";
+      url = "https://github.com/xiph/libao/commit/1f998f5d6d77674dad01b181811638578ad68242.patch";
+      hash = "sha256-cvlyhQq1YS4pVya44LfsKD1R6iSOONsHJGRbP5LlanQ=";
+    })
+  ];
+
+  configureFlags = [
+    "--disable-broken-oss"
+    "--enable-alsa-mmap"
+  ];
+
+  outputs = [
+    "out"
+    "dev"
+    "man"
+    "doc"
+  ];
+
+  buildInputs =
+    [ ]
+    ++ lib.optional usePulseAudio libpulseaudio
+    ++ lib.optionals stdenv.hostPlatform.isLinux [
+      alsa-lib
+      libcap
+    ];
+
+  nativeBuildInputs = [
+    autoreconfHook
+    pkg-config
+  ];
+
+  meta = {
+    longDescription = ''
+      Libao is Xiph.org's cross-platform audio library that allows
+      programs to output audio using a simple API on a wide variety of
+      platforms.
+    '';
+    homepage = "https://xiph.org/ao/";
+    license = lib.licenses.gpl2;
+    maintainers = [ ];
+    platforms = with lib.platforms; unix;
+  };
+}
diff --git a/pkgs/development/libraries/libao/default.nix b/pkgs/development/libraries/libao/default.nix
deleted file mode 100644
index 9363e18da240..000000000000
--- a/pkgs/development/libraries/libao/default.nix
+++ /dev/null
@@ -1,71 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchFromGitHub,
-  fetchpatch,
-  autoreconfHook,
-  pkg-config,
-  libpulseaudio,
-  alsa-lib,
-  libcap,
-  usePulseAudio,
-}:
-
-stdenv.mkDerivation rec {
-  version = "1.2.2";
-  pname = "libao";
-
-  # the github mirror is more up to date than downloads.xiph.org
-  src = fetchFromGitHub {
-    owner = "xiph";
-    repo = "libao";
-    rev = version;
-    sha256 = "0svgk4sc9kdhcsfyvbvgm5vpbg3sfr6z5rliflrw49v3x2i4vxq5";
-  };
-
-  patches = [
-    # add header time.h for nanosecond
-    (fetchpatch {
-      name = "nanosecond-header.patch";
-      url = "https://github.com/xiph/libao/commit/1f998f5d6d77674dad01b181811638578ad68242.patch";
-      hash = "sha256-cvlyhQq1YS4pVya44LfsKD1R6iSOONsHJGRbP5LlanQ=";
-    })
-  ];
-
-  configureFlags = [
-    "--disable-broken-oss"
-    "--enable-alsa-mmap"
-  ];
-
-  outputs = [
-    "out"
-    "dev"
-    "man"
-    "doc"
-  ];
-
-  buildInputs =
-    [ ]
-    ++ lib.optional usePulseAudio libpulseaudio
-    ++ lib.optionals stdenv.hostPlatform.isLinux [
-      alsa-lib
-      libcap
-    ];
-
-  nativeBuildInputs = [
-    autoreconfHook
-    pkg-config
-  ];
-
-  meta = {
-    longDescription = ''
-      Libao is Xiph.org's cross-platform audio library that allows
-      programs to output audio using a simple API on a wide variety of
-      platforms.
-    '';
-    homepage = "https://xiph.org/ao/";
-    license = lib.licenses.gpl2;
-    maintainers = [ ];
-    platforms = with lib.platforms; unix;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d4ff0f2b6fc1..7fa419238954 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7126,10 +7126,6 @@ with pkgs;
 
   lcms = lcms2;
 
-  libao = callPackage ../development/libraries/libao {
-    usePulseAudio = config.pulseaudio or (lib.meta.availableOn stdenv.hostPlatform libpulseaudio);
-  };
-
   libappindicator-gtk2 = libappindicator.override { gtkVersion = "2"; };
   libappindicator-gtk3 = libappindicator.override { gtkVersion = "3"; };
   libasn1c = callPackage ../servers/osmocom/libasn1c/default.nix { };
