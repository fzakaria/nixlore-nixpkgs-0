From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] various: migrate toPythonApplication entries to by-name
Date: Tue, 12 May 2026 05:03:49 +0000
Message-ID: <519258.patch.c3924164e868@nixpkgs.nixlore.dev>
In-Reply-To: <519258@nixpkgs.nixlore.dev>
References: <519258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519258/commits/c3924164e86882371da58b660e774f2f2de153a3
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 pkgs/by-name/na/napalm/package.nix            | 10 ++++
 pkgs/by-name/nv/nvchecker/package.nix         |  8 +++
 .../py/python-matter-server/package.nix       |  7 +++
 pkgs/by-name/qe/qemu-python-utils/package.nix |  8 +++
 pkgs/by-name/tr/trezorctl/package.nix         |  7 +++
 pkgs/by-name/vi/vivisect/package.nix          |  9 ++++
 pkgs/top-level/all-packages.nix               | 53 -------------------
 7 files changed, 49 insertions(+), 53 deletions(-)
 create mode 100644 pkgs/by-name/na/napalm/package.nix
 create mode 100644 pkgs/by-name/nv/nvchecker/package.nix
 create mode 100644 pkgs/by-name/py/python-matter-server/package.nix
 create mode 100644 pkgs/by-name/qe/qemu-python-utils/package.nix
 create mode 100644 pkgs/by-name/tr/trezorctl/package.nix
 create mode 100644 pkgs/by-name/vi/vivisect/package.nix

diff --git a/pkgs/by-name/na/napalm/package.nix b/pkgs/by-name/na/napalm/package.nix
new file mode 100644
index 000000000000..74ea89a83b93
--- /dev/null
+++ b/pkgs/by-name/na/napalm/package.nix
@@ -0,0 +1,10 @@
+{ python3Packages }:
+with python3Packages;
+toPythonApplication (
+  napalm.overridePythonAttrs (attrs: {
+    # add community frontends that depend on the napalm python package
+    dependencies = attrs.dependencies ++ [
+      napalm-hp-procurve
+    ];
+  })
+)
diff --git a/pkgs/by-name/nv/nvchecker/package.nix b/pkgs/by-name/nv/nvchecker/package.nix
new file mode 100644
index 000000000000..d3f4cb91ef7f
--- /dev/null
+++ b/pkgs/by-name/nv/nvchecker/package.nix
@@ -0,0 +1,8 @@
+{ python3Packages }:
+with python3Packages;
+toPythonApplication (
+  nvchecker.overridePythonAttrs (oldAttrs: {
+    propagatedBuildInputs =
+      oldAttrs.dependencies ++ lib.concatAttrValues oldAttrs.optional-dependencies;
+  })
+)
diff --git a/pkgs/by-name/py/python-matter-server/package.nix b/pkgs/by-name/py/python-matter-server/package.nix
new file mode 100644
index 000000000000..ada26c60e73c
--- /dev/null
+++ b/pkgs/by-name/py/python-matter-server/package.nix
@@ -0,0 +1,7 @@
+{ python3Packages }:
+with python3Packages;
+toPythonApplication (
+  python-matter-server.overridePythonAttrs (oldAttrs: {
+    dependencies = oldAttrs.dependencies ++ oldAttrs.optional-dependencies.server;
+  })
+)
diff --git a/pkgs/by-name/qe/qemu-python-utils/package.nix b/pkgs/by-name/qe/qemu-python-utils/package.nix
new file mode 100644
index 000000000000..661c137cf5db
--- /dev/null
+++ b/pkgs/by-name/qe/qemu-python-utils/package.nix
@@ -0,0 +1,8 @@
+{ python3Packages }:
+with python3Packages;
+toPythonApplication (
+  qemu.override {
+    fuseSupport = true;
+    tuiSupport = true;
+  }
+)
diff --git a/pkgs/by-name/tr/trezorctl/package.nix b/pkgs/by-name/tr/trezorctl/package.nix
new file mode 100644
index 000000000000..a6be3196247d
--- /dev/null
+++ b/pkgs/by-name/tr/trezorctl/package.nix
@@ -0,0 +1,7 @@
+{ python3Packages }:
+with python3Packages;
+toPythonApplication (
+  trezor.overridePythonAttrs (oldAttrs: {
+    dependencies = oldAttrs.dependencies ++ oldAttrs.optional-dependencies.full;
+  })
+)
diff --git a/pkgs/by-name/vi/vivisect/package.nix b/pkgs/by-name/vi/vivisect/package.nix
new file mode 100644
index 000000000000..21fc5c82eb01
--- /dev/null
+++ b/pkgs/by-name/vi/vivisect/package.nix
@@ -0,0 +1,9 @@
+{ python3Packages }:
+with python3Packages;
+toPythonApplication (
+  vivisect.override {
+    # https://github.com/vivisect/vivisect/issues/683
+    # gui currently requires qt5 webengine, which has been removed
+    # withGui = true;
+  }
+)
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 971134452858..03d7998089bb 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2673,15 +2673,6 @@ with pkgs;
     nomad_1_11
     ;
 
-  nvchecker =
-    with python3Packages;
-    toPythonApplication (
-      nvchecker.overridePythonAttrs (oldAttrs: {
-        propagatedBuildInputs =
-          oldAttrs.dependencies ++ lib.concatAttrValues oldAttrs.optional-dependencies;
-      })
-    );
-
   nvfetcher = haskell.lib.compose.justStaticExecutables haskellPackages.nvfetcher;
 
   op-geth = callPackage ../applications/blockchains/optimism/geth.nix { };
@@ -3062,14 +3053,6 @@ with pkgs;
 
   trackma-qt = trackma.override { withQT = true; };
 
-  trezorctl =
-    with python3Packages;
-    toPythonApplication (
-      trezor.overridePythonAttrs (oldAttrs: {
-        dependencies = oldAttrs.dependencies ++ oldAttrs.optional-dependencies.full;
-      })
-    );
-
   translatelocally-models = recurseIntoAttrs (callPackages ../misc/translatelocally-models { });
 
   ttfautohint-nox = ttfautohint.override { enableGUI = false; };
@@ -5303,14 +5286,6 @@ with pkgs;
 
   mavproxy = python3Packages.callPackage ../applications/science/robotics/mavproxy { };
 
-  python-matter-server =
-    with python3Packages;
-    toPythonApplication (
-      python-matter-server.overridePythonAttrs (oldAttrs: {
-        dependencies = oldAttrs.dependencies ++ oldAttrs.optional-dependencies.server;
-      })
-    );
-
   mold = wrapBintoolsWith {
     bintools = mold-unwrapped;
     extraBuildCommands = ''
@@ -7547,17 +7522,6 @@ with pkgs;
     mullvad
     ;
 
-  napalm =
-    with python3Packages;
-    toPythonApplication (
-      napalm.overridePythonAttrs (attrs: {
-        # add community frontends that depend on the napalm python package
-        dependencies = attrs.dependencies ++ [
-          napalm-hp-procurve
-        ];
-      })
-    );
-
   nginx = nginxStable;
 
   nginxStable = callPackage ../servers/http/nginx/stable.nix {
@@ -9476,13 +9440,6 @@ with pkgs;
 
   eiskaltdcpp = libsForQt5.callPackage ../applications/networking/p2p/eiskaltdcpp { };
 
-  qemu-python-utils = python3Packages.toPythonApplication (
-    python3Packages.qemu.override {
-      fuseSupport = true;
-      tuiSupport = true;
-    }
-  );
-
   qemu-utils = qemu.override {
     toolsOnly = true;
   };
@@ -11310,16 +11267,6 @@ with pkgs;
 
   vimb = wrapFirefox vimb-unwrapped { };
 
-  vivisect =
-    with python3Packages;
-    toPythonApplication (
-      vivisect.override {
-        # https://github.com/vivisect/vivisect/issues/683
-        # gui currently requires qt5 webengine, which has been removed
-        # withGui = true;
-      }
-    );
-
   wibo = pkgsi686Linux.callPackage ../applications/emulators/wibo { };
 
   winePackagesFor = wineBuild: callPackage ./wine-packages.nix { inherit wineBuild; };
