From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/53] python3Packages.pyserial-asyncio-fast: fix 3.14 compat
Date: Wed, 04 Mar 2026 01:57:10 +0000
Message-ID: <496442.patch.1a5507d7b30b@nixpkgs.nixlore.dev>
In-Reply-To: <496442@nixpkgs.nixlore.dev>
References: <496442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496442/commits/1a5507d7b30b7e58a672a48ac512ba6a271772b1
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../pyserial-asyncio-fast/default.nix              |  6 ++----
 .../pyserial-asyncio-fast/python3.14-compat.patch  | 14 ++++++++++++++
 2 files changed, 16 insertions(+), 4 deletions(-)
 create mode 100644 pkgs/development/python-modules/pyserial-asyncio-fast/python3.14-compat.patch

diff --git a/pkgs/development/python-modules/pyserial-asyncio-fast/default.nix b/pkgs/development/python-modules/pyserial-asyncio-fast/default.nix
index f8a1c4c8c780..962cc7a478a8 100644
--- a/pkgs/development/python-modules/pyserial-asyncio-fast/default.nix
+++ b/pkgs/development/python-modules/pyserial-asyncio-fast/default.nix
@@ -2,7 +2,6 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  pythonAtLeast,
 
   # build-system
   setuptools,
@@ -20,9 +19,6 @@ buildPythonPackage rec {
   version = "0.16";
   pyproject = true;
 
-  # https://github.com/home-assistant-libs/pyserial-asyncio-fast/pull/37
-  disabled = pythonAtLeast "3.14";
-
   src = fetchFromGitHub {
     owner = "bdraco";
     repo = "pyserial-asyncio-fast";
@@ -30,6 +26,8 @@ buildPythonPackage rec {
     hash = "sha256-bEJySiVVy77vSF/M5f3WGxjeay/36vU8oBbmkpDCFrI=";
   };
 
+  patches = [ ./python3.14-compat.patch ];
+
   build-system = [ setuptools ];
 
   dependencies = [ pyserial ];
diff --git a/pkgs/development/python-modules/pyserial-asyncio-fast/python3.14-compat.patch b/pkgs/development/python-modules/pyserial-asyncio-fast/python3.14-compat.patch
new file mode 100644
index 000000000000..d46469723e04
--- /dev/null
+++ b/pkgs/development/python-modules/pyserial-asyncio-fast/python3.14-compat.patch
@@ -0,0 +1,14 @@
+diff --git a/test/test_asyncio.py b/test/test_asyncio.py
+index f14bc0b..f2034ef 100644
+--- a/test/test_asyncio.py
++++ b/test/test_asyncio.py
+@@ -34,7 +34,8 @@ class Test_asyncio(unittest.TestCase):
+     """Test asyncio related functionality"""
+ 
+     def setUp(self):
+-        self.loop = asyncio.get_event_loop()
++        self.loop = asyncio.new_event_loop()
++        asyncio.set_event_loop(self.loop)
+         # create a closed serial port
+ 
+     def tearDown(self):
