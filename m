From: "Mio" <mio@mio19.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] open-bamboo-networking: init at 1.1.0
Date: Wed, 08 Jul 2026 22:46:52 +0000
Message-ID: <539738.patch.84448cc42330@nixpkgs.nixlore.dev>
In-Reply-To: <539738@nixpkgs.nixlore.dev>
References: <539738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539738/commits/84448cc42330ee767defb0bced659e6a2d3a7c76
X-GitHub-Login: mio-aotearoa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../op/open-bamboo-networking/package.nix     | 88 +++++++++++++++++++
 1 file changed, 88 insertions(+)
 create mode 100644 pkgs/by-name/op/open-bamboo-networking/package.nix

diff --git a/pkgs/by-name/op/open-bamboo-networking/package.nix b/pkgs/by-name/op/open-bamboo-networking/package.nix
new file mode 100644
index 000000000000..7a5b0f7ef20e
--- /dev/null
+++ b/pkgs/by-name/op/open-bamboo-networking/package.nix
@@ -0,0 +1,88 @@
+# Copyright (c) 2024 Tom Sievers
+# SPDX-License-Identifier: MIT
+#
+# NixOS packaging logic is originally inspired by and adapted from:
+# https://codeberg.org/TomSievers/open-bamboo-networking-nixos.git
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  pkg-config,
+  openssl,
+  zlib,
+  curl,
+  uthash,
+  client ? "bambu_studio",
+  pluginVersion ? "02.05.00.99",
+}:
+
+let
+  mosquittoSrc = fetchFromGitHub {
+    owner = "eclipse";
+    repo = "mosquitto";
+    rev = "v2.1.2";
+    hash = "sha256-Zl55yjuzQY2fyaKs/zLaJ7a3OONKTDQPaT+DpPURdZI=";
+  };
+
+  cJsonSrc = fetchFromGitHub {
+    owner = "DaveGamble";
+    repo = "cJSON";
+    rev = "v1.7.18";
+    hash = "sha256-UgUWc/+Zie2QNijxKK5GFe4Ypk97EidG8nTiiHhn5Ys=";
+  };
+in
+stdenv.mkDerivation rec {
+  pname = "open-bamboo-networking-${client}";
+  version = "1.1.0";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "ClusterM";
+    repo = "open-bamboo-networking";
+    rev = "v${version}";
+    hash = "sha256-bxkOwCnlKu2fA3cEiTZq15anSwLkuJIyko19wqul6Fw=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+  ];
+
+  buildInputs = [
+    openssl
+    zlib
+    curl
+    uthash
+  ];
+
+  cmakeFlags = [
+    "-DOBN_VERSION=${pluginVersion}"
+    "-DOBN_CLIENT_TYPE=${client}"
+    "-DOBN_PATCH_CLIENT_CONF=OFF"
+    "-DOBN_BUILD_TESTS=OFF"
+
+    # Prefer a staged Nix install, not ~/.config/BambuStudio
+    "-DCMAKE_INSTALL_PREFIX=${placeholder "out"}"
+    "-DFETCHCONTENT_SOURCE_DIR_CJSON=${cJsonSrc}"
+  ];
+
+  preConfigure = ''
+    cp -r ${mosquittoSrc} $TMPDIR/source/mosquitto-src
+    chmod -R u+w $TMPDIR/source/mosquitto-src
+
+    cmakeFlagsArray+=(
+      "-DFETCHCONTENT_SOURCE_DIR_ECLIPSE_MOSQUITTO=$TMPDIR/source/mosquitto-src"
+    )
+  '';
+
+  meta = {
+    description = "Open-source Bambu/Orca network plugin replacement";
+    homepage = "https://github.com/ClusterM/open-bamboo-networking";
+    license = lib.licenses.agpl3Only;
+    maintainers = with lib.maintainers; [ mio ];
+    platforms = lib.platforms.linux;
+  };
+}
