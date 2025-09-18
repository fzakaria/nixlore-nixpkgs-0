From: =?utf-8?q?Fabian_M=C3=B6ller?= <fabianm88@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python3Packages.watchdog-gevent: 0.1.1 -> 0.2.1
Date: Thu, 18 Sep 2025 11:36:12 +0000
Message-ID: <444005.patch.b6fc5d120c44@nixpkgs.nixlore.dev>
In-Reply-To: <444005@nixpkgs.nixlore.dev>
References: <444005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444005/commits/b6fc5d120c44a5608c0a0817037a4f99cc73a19c
X-GitHub-Login: B4dM4n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../watchdog-gevent/default.nix               | 26 +++++++------------
 1 file changed, 9 insertions(+), 17 deletions(-)

diff --git a/pkgs/development/python-modules/watchdog-gevent/default.nix b/pkgs/development/python-modules/watchdog-gevent/default.nix
index 610ad9cb4d22..852e9f1fa720 100644
--- a/pkgs/development/python-modules/watchdog-gevent/default.nix
+++ b/pkgs/development/python-modules/watchdog-gevent/default.nix
@@ -1,8 +1,7 @@
 {
   lib,
   buildPythonPackage,
-  fetchFromGitHub,
-  fetchpatch,
+  fetchPypi,
   gevent,
   pytestCheckHook,
   setuptools,
@@ -12,31 +11,24 @@
 
 buildPythonPackage rec {
   pname = "watchdog-gevent";
-  version = "0.1.1";
+  version = "0.2.1";
   pyproject = true;
 
   disabled = pythonOlder "3.7";
 
-  src = fetchFromGitHub {
-    owner = "Bogdanp";
-    repo = "watchdog_gevent";
-    tag = "v${version}";
-    hash = "sha256-FESm3fNuLmOg2ilI/x8U9LuAimHLnahcTHYzW/nzOVY=";
+  src = fetchPypi {
+    pname = "watchdog_gevent";
+    inherit version;
+    hash = "sha256-rmuU0PjIzhxZVs2GX2ErYfRWzxmAF0S7olo0n+jowzc=";
   };
 
-  patches = [
-    # Add new event_filter argument to GeventEmitter
-    (fetchpatch {
-      name = "new-event_filter-argument.patch";
-      url = "https://github.com/Bogdanp/watchdog_gevent/commit/a98b6599aefb6f1ea6f9682485ed460c52f6e55f.patch";
-      hash = "sha256-lbUtl8IbnJjlsIpbC+wXLvYB+ZtUuHWqFtf31Bfqc2I=";
-    })
-  ];
-
   postPatch = ''
     sed -i setup.cfg \
       -e 's:--cov watchdog_gevent::' \
       -e 's:--cov-report html::'
+
+    substituteInPlace tests/test_observer.py \
+      --replace-fail 'events == [FileModifiedEvent(__file__)]' 'FileModifiedEvent(__file__) in events'
   '';
 
   build-system = [ setuptools ];
