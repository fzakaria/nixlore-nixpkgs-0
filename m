From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 34/38] vpn-slice: migrate to by-name
Date: Mon, 15 Jun 2026 15:53:10 +0000
Message-ID: <532002.patch.2396dea895c2@nixpkgs.nixlore.dev>
In-Reply-To: <532002@nixpkgs.nixlore.dev>
References: <532002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532002/commits/2396dea895c26a3621efe444e8f1f880193bd55c
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit ced166d25f031097b42dc91fc381b6cbd3ba5c15)
---
 pkgs/by-name/vp/vpn-slice/package.nix       | 58 +++++++++++++++++++++
 pkgs/tools/networking/vpn-slice/default.nix | 58 ---------------------
 pkgs/top-level/all-packages.nix             |  2 -
 3 files changed, 58 insertions(+), 60 deletions(-)
 create mode 100644 pkgs/by-name/vp/vpn-slice/package.nix
 delete mode 100644 pkgs/tools/networking/vpn-slice/default.nix

diff --git a/pkgs/by-name/vp/vpn-slice/package.nix b/pkgs/by-name/vp/vpn-slice/package.nix
new file mode 100644
index 000000000000..6c534086972c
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
+  build-system = with python3Packages; [
+    setuptools
+  ];
+
+  dependencies = with python3Packages; [
+    setuptools # can be removed with next package update, upstream no longer has a dependency on distutils
+    setproctitle
+    dnspython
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
index 6c534086972c..000000000000
--- a/pkgs/tools/networking/vpn-slice/default.nix
+++ /dev/null
@@ -1,58 +0,0 @@
-{
-  lib,
-  stdenv,
-  python3Packages,
-  nix-update-script,
-  fetchFromGitHub,
-  iproute2,
-  iptables,
-  unixtools,
-}:
-
-python3Packages.buildPythonApplication rec {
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
-  build-system = with python3Packages; [
-    setuptools
-  ];
-
-  dependencies = with python3Packages; [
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
index be443fd8aed9..bc8b0cc4c062 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3219,8 +3219,6 @@ with pkgs;
   voxtype-vulkan = callPackage ../by-name/vo/voxtype/package.nix { vulkanSupport = true; };
   voxtype-onnx = callPackage ../by-name/vo/voxtype/package.nix { onnxSupport = true; };
 
-  vpn-slice = callPackage ../tools/networking/vpn-slice { };
-
   openconnectPackages = callPackage ../tools/networking/openconnect { };
 
   inherit (openconnectPackages) openconnect openconnect_openssl;
