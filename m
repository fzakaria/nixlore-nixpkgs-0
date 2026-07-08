From: "Mio" <mio@mio19.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] open-bamboo-networking: init at 2.0.0
Date: Wed, 08 Jul 2026 23:42:54 +0000
Message-ID: <539750.patch.54e48082744c@nixpkgs.nixlore.dev>
In-Reply-To: <539750@nixpkgs.nixlore.dev>
References: <539750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539750/commits/54e48082744c9e45ea9e3aa5d3026f485b3b98a9
X-GitHub-Login: mio-aotearoa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Cursor <cursoragent@cursor.com>
---
 .../op/open-bamboo-networking/package.nix     | 76 +++++++++++++++++++
 1 file changed, 76 insertions(+)
 create mode 100644 pkgs/by-name/op/open-bamboo-networking/package.nix

diff --git a/pkgs/by-name/op/open-bamboo-networking/package.nix b/pkgs/by-name/op/open-bamboo-networking/package.nix
new file mode 100644
index 000000000000..da07feae3e88
--- /dev/null
+++ b/pkgs/by-name/op/open-bamboo-networking/package.nix
@@ -0,0 +1,76 @@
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
+  mosquitto,
+  cjson,
+  client ? "bambu_studio", # or "orca_slicer"
+  pluginVersion ? "02.05.00.99",
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "open-bamboo-networking";
+  version = "2.0.0";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "ClusterM";
+    repo = "open-bamboo-networking";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-NAnPEGgctcfE6Hq+E1xagTAMswFnjqupPlkFdrBqzGo=";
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
+    (lib.cmakeFeature "OBN_VERSION" pluginVersion)
+    (lib.cmakeFeature "OBN_CLIENT_TYPE" client)
+    (lib.cmakeBool "OBN_RELEASE" true)
+    (lib.cmakeBool "OBN_PATCH_CLIENT_CONF" false)
+    (lib.cmakeBool "OBN_BUILD_TESTS" false)
+    # Prefer a staged Nix install, not ~/.config/BambuStudio
+    (lib.cmakeFeature "CMAKE_INSTALL_PREFIX" "${placeholder "out"}")
+    (lib.cmakeFeature "FETCHCONTENT_SOURCE_DIR_CJSON" "${cjson.src}")
+  ];
+
+  preConfigure = ''
+    cp -r ${mosquitto.src} $TMPDIR/source/mosquitto-src
+    chmod -R u+w $TMPDIR/source/mosquitto-src
+
+    cmakeFlagsArray+=(
+      "-DFETCHCONTENT_SOURCE_DIR_ECLIPSE_MOSQUITTO=$TMPDIR/source/mosquitto-src"
+    )
+  '';
+
+  meta = {
+    changelog = "https://github.com/ClusterM/open-bamboo-networking/releases/tag/v${finalAttrs.version}";
+    description = "Open-source Bambu/Orca network plugin replacement";
+    homepage = "https://github.com/ClusterM/open-bamboo-networking";
+    license = lib.licenses.agpl3Only;
+    maintainers = with lib.maintainers; [ mio ];
+    platforms = lib.platforms.linux;
+  };
+})
