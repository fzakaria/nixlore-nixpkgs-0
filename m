From: "Yaroslav Bolyukin" <iam@lach.pw>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/33] qubes-app-linux-usb-proxy: init at 1.3.1
Date: Wed, 11 Sep 2024 15:55:46 +0000
Message-ID: <341215.patch.e980e181b166@nixpkgs.nixlore.dev>
In-Reply-To: <341215@nixpkgs.nixlore.dev>
References: <341215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341215/commits/e980e181b166672bb49ecb270752b7f73acc663c
X-GitHub-Login: CertainLach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../qubes-app-linux-usb-proxy/default.nix     | 94 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 96 insertions(+)

diff --git a/pkgs/development/python-modules/qubes-app-linux-usb-proxy/default.nix b/pkgs/development/python-modules/qubes-app-linux-usb-proxy/default.nix
index e69de29bb2d1..1000c8f9a993 100644
--- a/pkgs/development/python-modules/qubes-app-linux-usb-proxy/default.nix
+++ b/pkgs/development/python-modules/qubes-app-linux-usb-proxy/default.nix
@@ -0,0 +1,94 @@
+{
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  distutils,
+  stdenv,
+  patsh,
+  pkgs,
+  usbguard,
+  systemd,
+  wrapPython,
+}:
+let
+  inherit (pkgs) qubes-core-qubesdb hwdata;
+  version = "1.3.1";
+  src = fetchFromGitHub {
+    owner = "QubesOS";
+    repo = "qubes-app-linux-usb-proxy";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-i06Q6AcSxDvyjE5zott/+p2fm0cminqeHx5f/Yx+tRU=";
+  };
+
+  sys-usb = stdenv.mkDerivation {
+    inherit version src;
+    pname = "qubes-app-linux-usb-proxy-sys-usb";
+    format = "custom";
+
+    nativeBuildInputs = [
+      patsh
+      wrapPython
+    ];
+
+    buildInputs = [
+      qubes-core-qubesdb
+      usbguard
+      systemd # udevadm
+    ];
+
+    patchPhase = ''
+      substituteInPlace qubes-rpc/qubes.USB{,Attach} \
+        --replace-fail "/usr/lib/qubes/" "$out/lib/qubes/"
+      substituteInPlace src/usb-export \
+        --replace-fail "/usr/lib/qubes/" "$out/lib/qubes/"
+    '';
+
+    buildPhase = "true";
+
+    installTargets = ["install-vm"];
+    postInstall = ''
+      mv $out/usr/* $out/
+      rm -d $out/usr
+
+      for script in usb-detach-all usb-export usb-import; do
+        patsh -f $out/lib/qubes/$script -s ${builtins.storeDir}
+      done
+      wrapPythonProgramsIn $out/lib/qubes
+
+      rm $out/etc/qubes/suspend-pre.d/usb-detach-all.sh
+      ln -sf $out/lib/qubes/usb-detach-all $out/etc/qubes/suspend-pre.d/usb-detach-all.sh
+    '';
+
+    installFlags = [ "DESTDIR=$(out)" "PREFIX=" ];
+  };
+in
+buildPythonPackage {
+  inherit version src;
+  pname = "qubes-app-linux-usb-proxy";
+  format = "custom";
+
+  patchPhase = ''
+    substituteInPlace Makefile \
+      --replace-fail "python3 setup.py install" "python3 setup.py install --prefix=."
+    substituteInPlace qubesusbproxy/core3ext.py \
+      --replace-fail "/usr/share/hwdata" "${hwdata}/share/hwdata"
+  '';
+
+  passthru = {
+    inherit sys-usb;
+  };
+
+  nativeBuildInputs = [
+    setuptools
+    distutils
+  ];
+
+  buildPhase = "python3 setup.py build";
+
+  dontUsePypaInstall = true;
+  installTargets = ["install-dom0"];
+
+  makeFlags = [ "DESTDIR=$(out)" ];
+
+  pythonImportsCheck = [ "qubesusbproxy" ];
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 0f4179318e50..b9891b276883 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -13278,6 +13278,8 @@ self: super: with self; {
 
   quaternion = callPackage ../development/python-modules/quaternion { };
 
+  qubes-app-linux-usb-proxy = callPackage ../development/python-modules/qubes-app-linux-usb-proxy { };
+
   qubes-core-admin = callPackage ../development/python-modules/qubes-core-admin { };
 
   qubes-core-admin-client = callPackage ../development/python-modules/qubes-core-admin-client { };
