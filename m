From: "Johanderson Mogollon" <johander1822@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.onecache: 0.8.1 -> 0.10.0
Date: Tue, 13 Oct 2026 14:44:40 +0000
Message-ID: <573620.patch.277cc02f0a34@nixpkgs.nixlore.dev>
In-Reply-To: <573620@nixpkgs.nixlore.dev>
References: <573620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573620/commits/277cc02f0a340403f38b7166ae66c68530e2e08d
X-GitHub-Login: sonic182
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/sonic182/onecache/blob/0.10.0/CHANGELOG.md

Since 0.9.0 the build backend is setuptools + Cython with an optional
compiled core; require the extension so a failed build does not fall back
to pure Python silently, and run the tests against the installed package.
Also add sonic182 to maintainers.
---
 .../python-modules/onecache/default.nix       | 23 +++++++++++++++----
 1 file changed, 18 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/onecache/default.nix b/pkgs/development/python-modules/onecache/default.nix
index ec504d77360d..6d7f31dac62c 100644
--- a/pkgs/development/python-modules/onecache/default.nix
+++ b/pkgs/development/python-modules/onecache/default.nix
@@ -1,27 +1,37 @@
 {
   lib,
   buildPythonPackage,
+  cython,
   fetchFromGitHub,
-  poetry-core,
   pytestCheckHook,
   pytest-cov-stub,
   pytest-asyncio,
+  setuptools,
   stdenv,
 }:
 
 buildPythonPackage rec {
   pname = "onecache";
-  version = "0.8.1";
+  version = "0.10.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "sonic182";
     repo = "onecache";
     tag = version;
-    hash = "sha256-jhyszGKzmMdtPfnjc3VllfF6Zd0MkV66CpL6HiAof/A=";
+    hash = "sha256-1Evrz74vvVXFAE5mmOnVE6RWgH81ocfeAQ7ZTsmTSfg=";
   };
 
-  build-system = [ poetry-core ];
+  build-system = [
+    cython
+    setuptools
+  ];
+
+  env.ONECACHE_REQUIRE_EXTENSIONS = "1";
+
+  preCheck = ''
+    rm -r onecache
+  '';
 
   nativeCheckInputs = [
     pytestCheckHook
@@ -41,6 +51,9 @@ buildPythonPackage rec {
     description = "Python LRU and TTL cache for sync and async code";
     license = lib.licenses.mit;
     homepage = "https://github.com/sonic182/onecache";
-    maintainers = with lib.maintainers; [ geraldog ];
+    maintainers = with lib.maintainers; [
+      geraldog
+      sonic182
+    ];
   };
 }
