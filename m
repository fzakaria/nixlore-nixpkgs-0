From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 29/53] python314Packages.pymonoprice: fix Python 3.14 compat
Date: Wed, 04 Mar 2026 01:57:27 +0000
Message-ID: <496442.patch.459640755a93@nixpkgs.nixlore.dev>
In-Reply-To: <496442@nixpkgs.nixlore.dev>
References: <496442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496442/commits/459640755a93132899584a87ff947871b80d74f6
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pymonoprice/default.nix    |  5 +++++
 .../pymonoprice/python-3.14-compat.patch      | 22 +++++++++++++++++++
 2 files changed, 27 insertions(+)
 create mode 100644 pkgs/development/python-modules/pymonoprice/python-3.14-compat.patch

diff --git a/pkgs/development/python-modules/pymonoprice/default.nix b/pkgs/development/python-modules/pymonoprice/default.nix
index d1e878ab473e..805fdf7441ed 100644
--- a/pkgs/development/python-modules/pymonoprice/default.nix
+++ b/pkgs/development/python-modules/pymonoprice/default.nix
@@ -20,6 +20,11 @@ buildPythonPackage rec {
     hash = "sha256-kyFOWG/Jvn+h9ludzd2Zul9/lkwPxReH76nnDIGD+fM=";
   };
 
+  patches = [
+    # https://github.com/etsinko/pymonoprice/pull/14
+    ./python-3.14-compat.patch
+  ];
+
   build-system = [ setuptools ];
 
   dependencies = [
diff --git a/pkgs/development/python-modules/pymonoprice/python-3.14-compat.patch b/pkgs/development/python-modules/pymonoprice/python-3.14-compat.patch
new file mode 100644
index 000000000000..ffae01884836
--- /dev/null
+++ b/pkgs/development/python-modules/pymonoprice/python-3.14-compat.patch
@@ -0,0 +1,22 @@
+From 834cb4f51555f3e027ad0632970e0fdd8ec38a85 Mon Sep 17 00:00:00 2001
+From: =?UTF-8?q?Sandro=20J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
+Date: Thu, 5 Mar 2026 03:19:19 +0100
+Subject: [PATCH] Fix Python 3.14 compatibility
+
+---
+ tests/test_monoprice.py | 2 +-
+ 2 files changed, 4 insertions(+), 4 deletions(-)
+
+diff --git a/tests/test_monoprice.py b/tests/test_monoprice.py
+index 60def3b..3039895 100644
+--- a/tests/test_monoprice.py
++++ b/tests/test_monoprice.py
+@@ -332,7 +332,7 @@ class TestAsyncMonoprice(TestMonoprice):
+ 
+     def setUp(self):
+         self.responses = {}
+-        loop = asyncio.get_event_loop()
++        loop = asyncio.new_event_loop()
+         monoprice = loop.run_until_complete(get_async_monoprice(create_dummy_port(self.responses)))
+ 
+         # Dummy monoprice that converts async to sync
