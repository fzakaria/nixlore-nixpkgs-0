From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] netpbm2osbadgeicons: init at 1.0.0
Date: Mon, 09 Feb 2026 19:19:51 +0000
Message-ID: <488831.patch.39e072bd27c9@nixpkgs.nixlore.dev>
In-Reply-To: <488831@nixpkgs.nixlore.dev>
References: <488831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488831/commits/39e072bd27c9714a91adba67e7c3b2c7543dab6e
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ne/netpbm2osbadgeicons/package.nix        | 53 +++++++++++++++++++
 1 file changed, 53 insertions(+)
 create mode 100644 pkgs/by-name/ne/netpbm2osbadgeicons/package.nix

diff --git a/pkgs/by-name/ne/netpbm2osbadgeicons/package.nix b/pkgs/by-name/ne/netpbm2osbadgeicons/package.nix
new file mode 100644
index 000000000000..ccea91b4c97e
--- /dev/null
+++ b/pkgs/by-name/ne/netpbm2osbadgeicons/package.nix
@@ -0,0 +1,53 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  ctestCheckHook,
+  netpbm,
+  valgrind,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "netpbm2osbadgeicons";
+  version = "1.0.0";
+
+  src = fetchFromGitHub {
+    owner = "OPNA2608";
+    repo = "netpbm2osbadgeicons";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-qbkw4jF5/sB9VB59trrNqvojYhUitfN34a0QXYA2v10=";
+  };
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    cmake
+  ];
+
+  buildInputs = [
+    netpbm
+  ];
+
+  nativeCheckInputs = [
+    ctestCheckHook
+    valgrind
+  ];
+
+  cmakeFlags = [
+    (lib.strings.cmakeBool "NETPBM2OSBADGEICONS_WERROR" true)
+    (lib.strings.cmakeBool "NETPBM2OSBADGEICONS_TEST_VALGRIND" true)
+  ];
+
+  doCheck = stdenv.buildPlatform.canExecute stdenv.hostPlatform;
+
+  meta = {
+    description = "Convert Netpbm images to OS-BADGE-ICONS information";
+    homepage = "https://github.com/OPNA2608/netpbm2osbadgeicons";
+    license = lib.licenses.gpl3Plus;
+    mainProgram = "netpbm2osbadgeicons";
+    maintainers = [ lib.maintainers.OPNA2608 ];
+    platforms = lib.platforms.all;
+  };
+})
