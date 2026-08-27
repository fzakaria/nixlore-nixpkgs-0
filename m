From: "Naxdy" <naxdy@naxdy.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] linphonePackages.bc-zxing-cpp: init at 1.4.0-unstable-2026-08-08
Date: Thu, 27 Aug 2026 14:04:15 +0000
Message-ID: <557062.patch.fe53116553b5@nixpkgs.nixlore.dev>
In-Reply-To: <557062@nixpkgs.nixlore.dev>
References: <557062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557062/commits/fe53116553b5e9c5e2db6f17b6ba38b47f16f5a8
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: oh-my-pi / DeepSeek V4 Flash 0731
(cherry picked from commit 1c73436b36ada692ce5e20170822f90354e85c5c)
---
 .../linphone/bc-zxing-cpp/default.nix         | 55 +++++++++++++++++++
 1 file changed, 55 insertions(+)
 create mode 100644 pkgs/applications/networking/instant-messengers/linphone/bc-zxing-cpp/default.nix

diff --git a/pkgs/applications/networking/instant-messengers/linphone/bc-zxing-cpp/default.nix b/pkgs/applications/networking/instant-messengers/linphone/bc-zxing-cpp/default.nix
new file mode 100644
index 000000000000..b68d3ac8fa08
--- /dev/null
+++ b/pkgs/applications/networking/instant-messengers/linphone/bc-zxing-cpp/default.nix
@@ -0,0 +1,55 @@
+{
+  lib,
+  cmake,
+  fetchFromGitLab,
+  stdenv,
+  libzint,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "zxing-cpp";
+  # Version taken from CMakeLists.txt - likely not actively updated
+  version = "1.4.0-unstable-2026-08-08";
+
+  src = fetchFromGitLab {
+    domain = "gitlab.linphone.org";
+    group = "BC";
+    owner = "public/external";
+    repo = "zxing-cpp";
+    rev = "722123ad0cadee0e4c313f80eac5162a9f8d7d73";
+    sha256 = "sha256-GhrrIk2Kph6H5qs0g01b98F1Xzh/6vCS3+p+q0mhqcQ=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+  ];
+
+  buildInputs = [
+    libzint
+  ];
+
+  cmakeFlags = [
+    "-DZXING_BLACKBOX_TESTS=OFF"
+    "-DZXING_DEPENDENCIES=LOCAL"
+    "-DZXING_EXAMPLES=OFF"
+    "-DZXING_USE_BUNDLED_ZINT=OFF"
+  ];
+
+  # The BC fork's zxing.pc.in joins @CMAKE_INSTALL_LIBDIR@/INCLUDEDIR@ onto a
+  # hardcoded "/" prefix, and never includes GNUInstallDirs, causing us to run into
+  # https://github.com/NixOS/nixpkgs/issues/144170
+  postPatch = ''
+    substituteInPlace CMakeLists.txt \
+      --replace-fail '# PC file generation.' 'include (GNUInstallDirs)'
+    substituteInPlace zxing.pc.in \
+      --replace-fail 'libdir=''${exec_prefix}/@CMAKE_INSTALL_LIBDIR@' 'libdir=@CMAKE_INSTALL_FULL_LIBDIR@' \
+      --replace-fail 'includedir=''${prefix}/@CMAKE_INSTALL_INCLUDEDIR@' 'includedir=@CMAKE_INSTALL_FULL_INCLUDEDIR@'
+  '';
+
+  meta = {
+    homepage = "https://gitlab.linphone.org/BC/public/external/zxing-cpp";
+    description = "BelledonneCommunications' fork of zxing-cpp";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ naxdy ];
+    platforms = lib.platforms.unix;
+  };
+})
