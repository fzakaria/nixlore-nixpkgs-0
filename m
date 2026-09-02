From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 59/93] python3Packages.pyatv: fix tests with newest zeroconf
Date: Wed, 02 Sep 2026 20:40:18 +0000
Message-ID: <559280.patch.f1678e88428b@nixpkgs.nixlore.dev>
In-Reply-To: <559280@nixpkgs.nixlore.dev>
References: <559280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559280/commits/f1678e88428b100da07bb77b573203b483ba3fe7
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pyatv/default.nix           | 18 +++++++++---------
 ...t-fixtures-for-newer-zeroconf-versions.diff | 13 +++++++++++++
 2 files changed, 22 insertions(+), 9 deletions(-)
 create mode 100644 pkgs/development/python-modules/pyatv/fix-test-fixtures-for-newer-zeroconf-versions.diff

diff --git a/pkgs/development/python-modules/pyatv/default.nix b/pkgs/development/python-modules/pyatv/default.nix
index 9f2bb6c338d7..498e3a6bc087 100644
--- a/pkgs/development/python-modules/pyatv/default.nix
+++ b/pkgs/development/python-modules/pyatv/default.nix
@@ -39,6 +39,11 @@ buildPythonPackage (finalAttrs: {
     hash = "sha256-UNBpVB2H+xr0ijdlfK/Hrh6k3lhRSqHkthjWp/WZsaQ=";
   };
 
+  patches = [
+    # https://github.com/postlund/pyatv/pull/2909
+    ./fix-test-fixtures-for-newer-zeroconf-versions.diff
+  ];
+
   pythonRelaxDeps = [
     "aiohttp"
     "async_timeout"
@@ -81,15 +86,10 @@ buildPythonPackage (finalAttrs: {
     pytestCheckHook
   ];
 
-  disabledTests =
-    lib.optionals (pythonAtLeast "3.12") [
-      # https://github.com/postlund/pyatv/issues/2365
-      "test_simple_dispatch"
-    ]
-    ++ lib.optionals (stdenv.hostPlatform.isDarwin) [
-      # tests/protocols/raop/test_raop_functional.py::test_stream_retransmission[raop_properties2-2-True] - assert False
-      "test_stream_retransmission"
-    ];
+  disabledTests = lib.optionals (stdenv.hostPlatform.isDarwin) [
+    # tests/protocols/raop/test_raop_functional.py::test_stream_retransmission[raop_properties2-2-True] - assert False
+    "test_stream_retransmission"
+  ];
 
   disabledTestPaths = [
     # Test doesn't work in the sandbox
diff --git a/pkgs/development/python-modules/pyatv/fix-test-fixtures-for-newer-zeroconf-versions.diff b/pkgs/development/python-modules/pyatv/fix-test-fixtures-for-newer-zeroconf-versions.diff
new file mode 100644
index 000000000000..99666ad2febd
--- /dev/null
+++ b/pkgs/development/python-modules/pyatv/fix-test-fixtures-for-newer-zeroconf-versions.diff
@@ -0,0 +1,13 @@
+diff --git a/tests/core/test_scan.py b/tests/core/test_scan.py
+index 1523e84c4..eedb7ed85 100644
+--- a/tests/core/test_scan.py
++++ b/tests/core/test_scan.py
+@@ -111,7 +111,7 @@
+     "Ohana.local.",
+ )
+ RAOP_TXT_RECORD = DNSText(
+-    "Ohana._airplay._tcp.local.",
++    "54E61BF2ED74@Ohana._raop._tcp.local.",
+     const._TYPE_TXT,
+     const._CLASS_IN,
+     const._DNS_OTHER_TTL,
