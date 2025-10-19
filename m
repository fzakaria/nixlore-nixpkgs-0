From: =?utf-8?q?Roch=C3=A9_Compaan?= <roche@sixfeetup.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] ziti-edge-tunnel: init at 1.18.2
Date: Sun, 19 Oct 2025 10:59:17 +0000
Message-ID: <453502.patch.adb9966a6ef9@nixpkgs.nixlore.dev>
In-Reply-To: <453502@nixpkgs.nixlore.dev>
References: <453502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453502/commits/adb9966a6ef93aeac996b43d5ebca954b344c14d
X-GitHub-Login: andrewzah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See: https://github.com/openziti/ziti-tunnel-sdk-c

Co-authored-by: Andrew Zah <zah@andrewzah.com>
---
 pkgs/by-name/zi/ziti-edge-tunnel/package.nix | 134 +++++++++++++++++++
 1 file changed, 134 insertions(+)
 create mode 100644 pkgs/by-name/zi/ziti-edge-tunnel/package.nix

diff --git a/pkgs/by-name/zi/ziti-edge-tunnel/package.nix b/pkgs/by-name/zi/ziti-edge-tunnel/package.nix
new file mode 100644
index 000000000000..b38ea2ecee6a
--- /dev/null
+++ b/pkgs/by-name/zi/ziti-edge-tunnel/package.nix
@@ -0,0 +1,134 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  json_c,
+  libsodium,
+  libuv,
+  llhttp,
+  openssl,
+  pkg-config,
+  protobufc,
+  systemd,
+  versionCheckHook,
+  zlib,
+  stc,
+}:
+
+let
+  inherit (lib) cmakeBool cmakeFeature;
+
+  ziti_sdk_src = fetchFromGitHub {
+    owner = "openziti";
+    repo = "ziti-sdk-c";
+    tag = "1.18.2";
+    hash = "sha256-2hikN/Xm9M1cTWgWgW0sqmDawCq5EiX/TbtjtTnKIdY=";
+  };
+  lwip_src = fetchFromGitHub {
+    owner = "lwip-tcpip";
+    repo = "lwip";
+    rev = "STABLE-2_2_1_RELEASE";
+    hash = "sha256-8TYbUgHNv9SV3l203WVfbwDEHFonDAQqdykiX9OoM34=";
+  };
+  lwip_contrib_src = fetchFromGitHub {
+    owner = "netfoundry";
+    repo = "lwip-contrib";
+    rev = "STABLE-2_1_0_RELEASE";
+    hash = "sha256-Ypn/QfkiTGoKLCQ7SXozk4D/QIdo4lyza4yq3tAoP/0=";
+  };
+  subcommand_c_src = fetchFromGitHub {
+    owner = "openziti";
+    repo = "subcommands.c";
+    rev = "87350797774530b6ba9c00017f0f53dd57e6c38e";
+    hash = "sha256-Gz0/b9jcC1I0fmguSMkV0xiqKWq7vzUVT0Bd1F4iqkA=";
+  };
+  tlsuv_src = fetchFromGitHub {
+    owner = "openziti";
+    repo = "tlsuv";
+    rev = "v0.42.3";
+    hash = "sha256-otDCYZbfZMubWaMNYibplmFr0CypW0WBttmAMzH8mgQ=";
+  };
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "ziti-edge-tunnel";
+  version = "1.18.3";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "openziti";
+    repo = "ziti-tunnel-sdk-c";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-tQzDJfIlbrV/wGPqKbVREIvqoo+AHktqSkZ0jq70SJ8=";
+  };
+
+  postPatch = ''
+    # Patch hardcoded paths to systemd tools
+    substituteInPlace programs/ziti-edge-tunnel/netif_driver/linux/resolvers.h \
+      --replace-fail '"/usr/bin/busctl"' '"${systemd}/bin/busctl"' \
+      --replace-fail '"/usr/bin/resolvectl"' '"${systemd}/bin/resolvectl"' \
+      --replace-fail '"/usr/bin/systemd-resolve"' '"${systemd}/bin/systemd-resolve"'
+  '';
+
+  preConfigure = ''
+    # Copy dependencies
+    cp -r ${lwip_src} ./deps/lwip
+
+    chmod -R +w ./deps/
+  '';
+
+  cmakeFlags = [
+    (cmakeBool "ENABLE_VCPKG" false)
+    (cmakeBool "DISABLE_SEMVER_VERIFICATION" true)
+    (cmakeBool "DISABLE_LIBSYSTEMD_FEATURE" true) # Disable direct integration to use resolvectl fallback
+    (cmakeFeature "ZITI_SDK_DIR" "${ziti_sdk_src}")
+    (cmakeFeature "ZITI_SDK_VERSION" ziti_sdk_src.tag)
+    # Ensure a concrete version is embedded; upstream library stringifies ZITI_VERSION
+    (cmakeFeature "CMAKE_C_FLAGS" "-DZITI_VERSION=v${finalAttrs.version}")
+    (cmakeFeature "CMAKE_CXX_FLAGS" "-DZITI_VERSION=v${finalAttrs.version}")
+    (cmakeFeature "CMAKE_C_FLAGS" "-DGIT_VERSION=${finalAttrs.version}")
+    (cmakeFeature "CMAKE_CXX_FLAGS" "-DGIT_VERSION=${finalAttrs.version}")
+    (cmakeBool "FETCHCONTENT_FULLY_DISCONNECTED" true)
+    (cmakeFeature "FETCHCONTENT_SOURCE_DIR_LWIP" "../../deps/lwip")
+    (cmakeFeature "FETCHCONTENT_SOURCE_DIR_LWIP-CONTRIB" "${lwip_contrib_src}")
+    (cmakeFeature "FETCHCONTENT_SOURCE_DIR_SUBCOMMAND" "${subcommand_c_src}")
+    (cmakeFeature "FETCHCONTENT_SOURCE_DIR_TLSUV" "${tlsuv_src}")
+    (cmakeFeature "DOXYGEN_OUTPUT_DIR" "/tmp/doxygen")
+    (cmakeFeature "CMAKE_BUILD_TYPE" "release")
+  ];
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+  ];
+
+  buildInputs = [
+    stc
+    json_c
+    libsodium
+    libuv
+    llhttp
+    openssl
+    protobufc
+    zlib
+  ];
+
+  runtimeDependencies = [
+    systemd # For the resolvectl command at runtime
+  ];
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "version";
+
+  meta = {
+    description = "Provides protocol translation and other common functions that are useful to Ziti Tunnelers";
+    changelog = "https://github.com/openziti/ziti-tunnel-sdk-c/releases/tag/v${finalAttrs.version}";
+    homepage = "https://openziti.io/";
+    maintainers = with lib.maintainers; [ andrewzah ];
+    license = lib.licenses.asl20;
+    mainProgram = "ziti-edge-tunnel";
+  };
+})
