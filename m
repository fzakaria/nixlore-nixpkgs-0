From: "GraysonTinker" <graysontinker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] fldigi: migrate to by-name
Date: Thu, 16 Apr 2026 14:05:14 +0000
Message-ID: <510598.patch.cec5030c0ba6@nixpkgs.nixlore.dev>
In-Reply-To: <510598@nixpkgs.nixlore.dev>
References: <510598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510598/commits/cec5030c0ba696d97effca8c37680c015b39be1e
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/radio/fldigi/default.nix | 69 ----------------------
 pkgs/by-name/fl/fldigi/package.nix         | 69 ++++++++++++++++++++++
 pkgs/top-level/all-packages.nix            |  4 --
 3 files changed, 69 insertions(+), 73 deletions(-)
 delete mode 100644 pkgs/applications/radio/fldigi/default.nix
 create mode 100644 pkgs/by-name/fl/fldigi/package.nix

diff --git a/pkgs/applications/radio/fldigi/default.nix b/pkgs/applications/radio/fldigi/default.nix
deleted file mode 100644
index 99a47f15b7f2..000000000000
--- a/pkgs/applications/radio/fldigi/default.nix
+++ /dev/null
@@ -1,69 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  hamlib,
-  fltk_1_3,
-  libjpeg,
-  libpng,
-  portaudio,
-  libsndfile,
-  libsamplerate,
-  libpulseaudio,
-  libxinerama,
-  gettext,
-  pkg-config,
-  alsa-lib,
-  udev,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "fldigi";
-  version = "4.2.11";
-
-  src = fetchurl {
-    url = "mirror://sourceforge/${pname}/${pname}-${version}.tar.gz";
-    hash = "sha256-dis3D/6crnc6KgO1EtC3JC5+kEB8EdWrvS0xrmUBZk8=";
-  };
-
-  nativeBuildInputs = [ pkg-config ];
-
-  buildInputs = [
-    libxinerama
-    gettext
-    hamlib
-    fltk_1_3
-    libjpeg
-    libpng
-    portaudio
-    libsndfile
-    libsamplerate
-  ]
-  ++ lib.optionals (stdenv.hostPlatform.isLinux) [
-    libpulseaudio
-    alsa-lib
-    udev
-  ];
-
-  env.CXXFLAGS = lib.concatStringsSep " " (
-    lib.optionals stdenv.cc.isClang [
-      "-std=c++14"
-    ]
-    ++ lib.optionals stdenv.hostPlatform.isDarwin [
-      "-Wno-error=unguarded-availability"
-    ]
-  );
-
-  enableParallelBuilding = true;
-
-  meta = {
-    description = "Digital modem program";
-    homepage = "https://sourceforge.net/projects/fldigi/";
-    license = lib.licenses.gpl3Plus;
-    maintainers = with lib.maintainers; [
-      relrod
-      ftrvxmtrx
-    ];
-    platforms = lib.platforms.unix;
-  };
-}
diff --git a/pkgs/by-name/fl/fldigi/package.nix b/pkgs/by-name/fl/fldigi/package.nix
new file mode 100644
index 000000000000..ce45fc6315ab
--- /dev/null
+++ b/pkgs/by-name/fl/fldigi/package.nix
@@ -0,0 +1,69 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  hamlib_4,
+  fltk_1_3,
+  libjpeg,
+  libpng,
+  portaudio,
+  libsndfile,
+  libsamplerate,
+  libpulseaudio,
+  libxinerama,
+  gettext,
+  pkg-config,
+  alsa-lib,
+  udev,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "fldigi";
+  version = "4.2.11";
+
+  src = fetchurl {
+    url = "mirror://sourceforge/${finalAttrs.pname}/${finalAttrs.pname}-${finalAttrs.version}.tar.gz";
+    hash = "sha256-dis3D/6crnc6KgO1EtC3JC5+kEB8EdWrvS0xrmUBZk8=";
+  };
+
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs = [
+    libxinerama
+    gettext
+    hamlib_4
+    fltk_1_3
+    libjpeg
+    libpng
+    portaudio
+    libsndfile
+    libsamplerate
+  ]
+  ++ lib.optionals (stdenv.hostPlatform.isLinux) [
+    libpulseaudio
+    alsa-lib
+    udev
+  ];
+
+  env.CXXFLAGS = lib.concatStringsSep " " (
+    lib.optionals stdenv.cc.isClang [
+      "-std=c++14"
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      "-Wno-error=unguarded-availability"
+    ]
+  );
+
+  enableParallelBuilding = true;
+
+  meta = {
+    description = "Digital modem program";
+    homepage = "https://sourceforge.net/projects/fldigi/";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [
+      relrod
+      ftrvxmtrx
+    ];
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 019be4c8520e..190019dcc06a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9343,10 +9343,6 @@ with pkgs;
 
   firewalld-gui = firewalld.override { withGui = true; };
 
-  fldigi = callPackage ../applications/radio/fldigi {
-    hamlib = hamlib_4;
-  };
-
   fossil = callPackage ../applications/version-management/fossil {
     sqlite = sqlite.override { enableDeserialize = true; };
   };
