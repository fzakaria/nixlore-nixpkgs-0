From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/43] vpn-slice: migrate to by-name
Date: Mon, 11 May 2026 22:15:50 +0000
Message-ID: <519173.patch.7ee9cc34ad1f@nixpkgs.nixlore.dev>
In-Reply-To: <519173@nixpkgs.nixlore.dev>
References: <519173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519173/commits/7ee9cc34ad1fc4400167ba63a90f1fdb33f1eea7
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vp/vpn-slice/package.nix       | 58 ++++++++++++++++++++
 pkgs/tools/networking/vpn-slice/default.nix | 61 ---------------------
 pkgs/top-level/all-packages.nix             |  2 -
 3 files changed, 58 insertions(+), 63 deletions(-)
 create mode 100644 pkgs/by-name/vp/vpn-slice/package.nix
 delete mode 100644 pkgs/tools/networking/vpn-slice/default.nix

diff --git a/pkgs/by-name/vp/vpn-slice/package.nix b/pkgs/by-name/vp/vpn-slice/package.nix
new file mode 100644
index 000000000000..c50740670c9a
--- /dev/null
+++ b/pkgs/by-name/vp/vpn-slice/package.nix
@@ -0,0 +1,58 @@
+{
+  lib,
+  stdenv,
+  python3Packages,
+  nix-update-script,
+  fetchFromGitHub,
+  iproute2,
+  iptables,
+  unixtools,
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "vpn-slice";
+  version = "0.16.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "dlenski";
+    repo = "vpn-slice";
+    rev = "v${version}";
+    sha256 = "sha256-T6VULLNRLWO4OcAsuTmhty6H4EhinyxQSg0dfv2DUJs=";
+  };
+
+  postPatch =
+    lib.optionalString stdenv.hostPlatform.isDarwin ''
+      substituteInPlace vpn_slice/mac.py \
+        --replace-fail "'/sbin/route'" "'${unixtools.route}/bin/route'"
+    ''
+    + lib.optionalString stdenv.hostPlatform.isLinux ''
+      substituteInPlace vpn_slice/linux.py \
+        --replace-fail "'/sbin/ip'" "'${iproute2}/bin/ip'" \
+        --replace-fail "'/sbin/iptables'" "'${iptables}/bin/iptables'"
+    '';
+
+  build-system = [
+    python3Packages.setuptools
+  ];
+
+  dependencies = [
+    python3Packages.setuptools # can be removed with next package update, upstream no longer has a dependency on distutils
+    python3Packages.setproctitle
+    python3Packages.dnspython
+  ];
+
+  doCheck = false;
+
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
+  meta = {
+    homepage = "https://github.com/dlenski/vpn-slice";
+    description = "vpnc-script replacement for easy and secure split-tunnel VPN setup";
+    mainProgram = "vpn-slice";
+    license = lib.licenses.gpl3;
+    maintainers = [ ];
+  };
+}
diff --git a/pkgs/tools/networking/vpn-slice/default.nix b/pkgs/tools/networking/vpn-slice/default.nix
deleted file mode 100644
index 6d4abb23d99f..000000000000
--- a/pkgs/tools/networking/vpn-slice/default.nix
+++ /dev/null
@@ -1,61 +0,0 @@
-{
-  lib,
-  stdenv,
-  buildPythonApplication,
-  nix-update-script,
-  fetchFromGitHub,
-  dnspython,
-  iproute2,
-  iptables,
-  setproctitle,
-  setuptools,
-  unixtools,
-}:
-
-buildPythonApplication rec {
-  pname = "vpn-slice";
-  version = "0.16.1";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "dlenski";
-    repo = "vpn-slice";
-    rev = "v${version}";
-    sha256 = "sha256-T6VULLNRLWO4OcAsuTmhty6H4EhinyxQSg0dfv2DUJs=";
-  };
-
-  postPatch =
-    lib.optionalString stdenv.hostPlatform.isDarwin ''
-      substituteInPlace vpn_slice/mac.py \
-        --replace-fail "'/sbin/route'" "'${unixtools.route}/bin/route'"
-    ''
-    + lib.optionalString stdenv.hostPlatform.isLinux ''
-      substituteInPlace vpn_slice/linux.py \
-        --replace-fail "'/sbin/ip'" "'${iproute2}/bin/ip'" \
-        --replace-fail "'/sbin/iptables'" "'${iptables}/bin/iptables'"
-    '';
-
-  build-system = [
-    setuptools
-  ];
-
-  dependencies = [
-    setuptools # can be removed with next package update, upstream no longer has a dependency on distutils
-    setproctitle
-    dnspython
-  ];
-
-  doCheck = false;
-
-  passthru = {
-    updateScript = nix-update-script { };
-  };
-
-  meta = {
-    homepage = "https://github.com/dlenski/vpn-slice";
-    description = "vpnc-script replacement for easy and secure split-tunnel VPN setup";
-    mainProgram = "vpn-slice";
-    license = lib.licenses.gpl3;
-    maintainers = [ ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d59b53f7e9af..7ca1df695131 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3348,8 +3348,6 @@ with pkgs;
   voxtype-vulkan = callPackage ../by-name/vo/voxtype/package.nix { vulkanSupport = true; };
   voxtype-onnx = callPackage ../by-name/vo/voxtype/package.nix { onnxSupport = true; };
 
-  vpn-slice = python3Packages.callPackage ../tools/networking/vpn-slice { };
-
   openconnectPackages = callPackage ../tools/networking/openconnect { };
 
   inherit (openconnectPackages) openconnect openconnect_openssl;
