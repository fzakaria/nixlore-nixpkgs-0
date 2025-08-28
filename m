From: "kyehn" <kyehn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xinput-calibrator: 0.7.5 -> 0.8.0
Date: Thu, 28 Aug 2025 09:03:49 +0000
Message-ID: <437841.patch.c13b20205140@nixpkgs.nixlore.dev>
In-Reply-To: <437841@nixpkgs.nixlore.dev>
References: <437841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437841/commits/c13b2020514036718171d1c674e71eef1e09591a
X-GitHub-Login: kyehn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xi/xinput-calibrator/package.nix | 48 ++++++++++++++++++
 pkgs/by-name/xi/xinput_calibrator/package.nix | 50 -------------------
 pkgs/top-level/aliases.nix                    |  1 +
 3 files changed, 49 insertions(+), 50 deletions(-)
 create mode 100644 pkgs/by-name/xi/xinput-calibrator/package.nix
 delete mode 100644 pkgs/by-name/xi/xinput_calibrator/package.nix

diff --git a/pkgs/by-name/xi/xinput-calibrator/package.nix b/pkgs/by-name/xi/xinput-calibrator/package.nix
new file mode 100644
index 000000000000..af2c8a1a8a0f
--- /dev/null
+++ b/pkgs/by-name/xi/xinput-calibrator/package.nix
@@ -0,0 +1,48 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitLab,
+  desktop-file-utils,
+  pkg-config,
+  meson,
+  ninja,
+  xorg,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "xinput-calibrator";
+  version = "0.8.0";
+
+  src = fetchFromGitLab {
+    domain = "gitlab.freedesktop.org";
+    owner = "xorg/app";
+    repo = "xinput-calibrator";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-BxLBLv6g3hfj2ydIliZitGK/oYepvz1LYknvSWnNG58=";
+  };
+
+  nativeBuildInputs = [
+    desktop-file-utils
+    pkg-config
+    meson
+    ninja
+  ];
+
+  buildInputs = [
+    xorg.libX11
+    xorg.libXi
+    xorg.libXrandr
+  ];
+
+  meta = {
+    homepage = "https://gitlab.freedesktop.org/xorg/app/xinput-calibrator";
+    description = "Generic touchscreen calibration program for X.Org";
+    license = with lib.licenses; [
+      cc-by-sa-30 # icon
+      mit
+    ];
+    maintainers = [ lib.maintainers.flosse ];
+    platforms = lib.platforms.linux;
+    mainProgram = "xinput_calibrator";
+  };
+})
diff --git a/pkgs/by-name/xi/xinput_calibrator/package.nix b/pkgs/by-name/xi/xinput_calibrator/package.nix
deleted file mode 100644
index e54ab099c874..000000000000
--- a/pkgs/by-name/xi/xinput_calibrator/package.nix
+++ /dev/null
@@ -1,50 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  libXi,
-  xorgproto,
-  autoconf,
-  automake,
-  libtool,
-  m4,
-  pkg-config,
-  xorg,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "xinput_calibrator";
-  version = "0.7.5";
-
-  src = fetchFromGitHub {
-    owner = "tias";
-    repo = "xinput_calibrator";
-    rev = "v${version}";
-    sha256 = "5ZkNw+CKNUcPt1PY5PLzB/OT2wcf5n3UcaQlmMcwRVE=";
-  };
-
-  preConfigure = "./autogen.sh --with-gui=X11";
-
-  nativeBuildInputs = [
-    pkg-config
-    autoconf
-    automake
-  ];
-  buildInputs = [
-    xorgproto
-    libXi
-    libtool
-    m4
-    xorg.libX11
-    xorg.libXext
-  ];
-
-  meta = {
-    homepage = "https://github.com/tias/xinput_calibrator";
-    description = "Generic touchscreen calibration program for X.Org";
-    license = lib.licenses.mit;
-    maintainers = [ lib.maintainers.flosse ];
-    platforms = lib.platforms.linux;
-    mainProgram = "xinput_calibrator";
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 2d3fcb430b0a..d8d9a149cbcd 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -2480,6 +2480,7 @@ mapAliases {
   xflux = throw "'xflux' has been removed as it was unmaintained"; # Added 2025-08-22
   xineLib = throw "'xineLib' has been renamed to/replaced by 'xine-lib'"; # Converted to throw 2024-10-17
   xineUI = throw "'xineUI' has been renamed to/replaced by 'xine-ui'"; # Converted to throw 2024-10-17
+  xinput_calibrator = xinput-calibrator; # Added 2025-08-28
   xjump = throw "'xjump' has been removed as it is unmaintained"; # Added 2025-08-22
   xlsxgrep = throw "'xlsxgrep' has been dropped due to lack of maintenance."; # Added 2024-11-01
   xmlada = gnatPackages.xmlada; # Added 2024-02-25
