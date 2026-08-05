From: "Ryan Omasta" <git@ryand.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.stoatpy: init at 1.2.1-unstable-2026-05-03
Date: Wed, 05 Aug 2026 07:52:59 +0000
Message-ID: <549433.patch.e37e4ae3c3db@nixpkgs.nixlore.dev>
In-Reply-To: <549433@nixpkgs.nixlore.dev>
References: <549433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549433/commits/e37e4ae3c3dbfe4e2609d641659d5a178d7a06ee
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ryan Omasta <git@ryand.ca>
---
 .../python-modules/stoatpy/default.nix        | 68 +++++++++++++++++++
 .../python-modules/stoatpy/fix-tests.patch    | 22 ++++++
 pkgs/top-level/python-packages.nix            |  2 +
 3 files changed, 92 insertions(+)
 create mode 100644 pkgs/development/python-modules/stoatpy/default.nix
 create mode 100644 pkgs/development/python-modules/stoatpy/fix-tests.patch

diff --git a/pkgs/development/python-modules/stoatpy/default.nix b/pkgs/development/python-modules/stoatpy/default.nix
new file mode 100644
index 000000000000..da2144059bc1
--- /dev/null
+++ b/pkgs/development/python-modules/stoatpy/default.nix
@@ -0,0 +1,68 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+
+  setuptools,
+
+  aiohttp,
+  attrs,
+
+  pytestCheckHook,
+
+  orjson,
+  aiodns,
+  brotli,
+
+  pytest-asyncio,
+  typing-extensions,
+}:
+buildPythonPackage (finalAttrs: {
+  pname = "stoatpy";
+  version = "1.2.1-unstable-2026-05-03";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "MCausc78";
+    repo = "stoat.py";
+    rev = "b8f6b2d65e24fe40548872c63ce648beac54ef9a";
+    hash = "sha256-hAwgzT8YvUuqBluRzHTASowJaOqp+bfOtJgxfypMDzI=";
+  };
+
+  patches = [ ./fix-tests.patch ];
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    aiohttp
+    attrs
+  ]
+  ++ finalAttrs.passthru.optional-dependencies.speed;
+
+  pythonImportsCheck = [ "stoat" ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ]
+  ++ finalAttrs.passthru.optional-dependencies.test;
+
+  passthru.optional-dependencies = {
+    speed = [
+      orjson
+      aiodns
+      brotli
+    ];
+
+    test = [
+      pytest-asyncio
+      typing-extensions
+    ];
+  };
+
+  meta = {
+    description = "Simple, flexible API wrapper for Stoat";
+    homepage = "https://github.com/MCausc78/stoat.py";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.ryand56 ];
+  };
+})
diff --git a/pkgs/development/python-modules/stoatpy/fix-tests.patch b/pkgs/development/python-modules/stoatpy/fix-tests.patch
new file mode 100644
index 000000000000..f278a3ed41d8
--- /dev/null
+++ b/pkgs/development/python-modules/stoatpy/fix-tests.patch
@@ -0,0 +1,22 @@
+diff --git a/tests/test_discovery.py b/tests/test_discovery.py
+index 56a8be905c..395da5a26b 100644
+--- a/tests/test_discovery.py
++++ b/tests/test_discovery.py
+@@ -73,7 +73,7 @@
+ 
+     state = stoat.State()
+     state.setup(parser=stoat.Parser(state=state))
+-    client = stoat.DiscoveryClient(base_url='http://127.0.0.1:5103/', state=state)
++    client = stoat.DiscoveryClient(base_url='http://127.0.0.1:5101/', state=state)
+ 
+     page = await client.bots()
+     assert len(page.bots) == 21
+@@ -136,7 +136,7 @@
+ 
+     state = stoat.State()
+     state.setup(parser=stoat.Parser(state=state))
+-    client = stoat.DiscoveryClient(base_url='http://127.0.0.1:5103/', state=state)
++    client = stoat.DiscoveryClient(base_url='http://127.0.0.1:5102/', state=state)
+ 
+     page = await client.servers()
+ 
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index d65a5f79f723..e02cab43b1e5 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -19651,6 +19651,8 @@ self: super: with self; {
 
   stm32loader = callPackage ../development/python-modules/stm32loader { };
 
+  stoatpy = callPackage ../development/python-modules/stoatpy { };
+
   stomp-py = callPackage ../development/python-modules/stomp-py { };
 
   stone = callPackage ../development/python-modules/stone { };
