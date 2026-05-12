From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.aiomultiprocess: fix tests on python 3.14
Date: Tue, 12 May 2026 07:02:26 +0000
Message-ID: <519281.patch.b80320ef6656@nixpkgs.nixlore.dev>
In-Reply-To: <519281@nixpkgs.nixlore.dev>
References: <519281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519281/commits/b80320ef66567c086b418e86e6d603599aa1b0cf
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../aiomultiprocess/default.nix               |  5 +++++
 .../aiomultiprocess/python314-compat.patch    | 21 +++++++++++++++++++
 2 files changed, 26 insertions(+)
 create mode 100644 pkgs/development/python-modules/aiomultiprocess/python314-compat.patch

diff --git a/pkgs/development/python-modules/aiomultiprocess/default.nix b/pkgs/development/python-modules/aiomultiprocess/default.nix
index 33dd3aa48627..4226de7c027f 100644
--- a/pkgs/development/python-modules/aiomultiprocess/default.nix
+++ b/pkgs/development/python-modules/aiomultiprocess/default.nix
@@ -18,6 +18,11 @@ buildPythonPackage rec {
     hash = "sha256-LWrAr3i2CgOMZFxWi9B3kiou0UtaHdDbpkr6f9pReRA=";
   };
 
+  patches = [
+    # https://github.com/omnilib/aiomultiprocess/issues/220
+    ./python314-compat.patch
+  ];
+
   build-system = [ flit-core ];
 
   nativeCheckInputs = [ pytestCheckHook ];
diff --git a/pkgs/development/python-modules/aiomultiprocess/python314-compat.patch b/pkgs/development/python-modules/aiomultiprocess/python314-compat.patch
new file mode 100644
index 000000000000..9a5cdad65d8f
--- /dev/null
+++ b/pkgs/development/python-modules/aiomultiprocess/python314-compat.patch
@@ -0,0 +1,21 @@
+diff --git a/aiomultiprocess/tests/base.py b/aiomultiprocess/tests/base.py
+--- a/aiomultiprocess/tests/base.py
++++ b/aiomultiprocess/tests/base.py
+@@ -56,7 +56,7 @@ async def terminate(process):
+ def async_test(fn):
+     @wraps(fn)
+     def wrapper(*args, **kwargs):
+-        loop = asyncio.get_event_loop()
++        loop = asyncio.new_event_loop()
+         return loop.run_until_complete(fn(*args, **kwargs))
+
+     return wrapper
+@@ -66,7 +66,7 @@ def perf_test(fn):
+     @wraps(fn)
+     @skipUnless(RUN_PERF_TESTS, "Performance test")
+     def wrapper(*args, **kwargs):
+-        loop = asyncio.get_event_loop()
++        loop = asyncio.new_event_loop()
+         return loop.run_until_complete(fn(*args, **kwargs))
+
+     return wrapper
