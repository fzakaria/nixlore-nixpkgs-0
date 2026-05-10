From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.python-redis-lock: 4.0.0 -> 4.0.1
Date: Sun, 10 May 2026 09:12:22 +0000
Message-ID: <518623.patch.0b6f5a83ce73@nixpkgs.nixlore.dev>
In-Reply-To: <518623@nixpkgs.nixlore.dev>
References: <518623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518623/commits/0b6f5a83ce738247654ee04154ba1174acaae1c2
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-redis-lock/default.nix              | 18 +++++++-----------
 1 file changed, 7 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/python-modules/python-redis-lock/default.nix b/pkgs/development/python-modules/python-redis-lock/default.nix
index 3e95435f23f2..8d0ac61711c4 100644
--- a/pkgs/development/python-modules/python-redis-lock/default.nix
+++ b/pkgs/development/python-modules/python-redis-lock/default.nix
@@ -4,8 +4,7 @@
   buildPythonPackage,
   setuptools,
   eventlet,
-  fetchPypi,
-  fetchpatch,
+  fetchFromGitHub,
   gevent,
   pkgs,
   process-tests,
@@ -16,13 +15,15 @@
 
 buildPythonPackage rec {
   pname = "python-redis-lock";
-  version = "4.0.0";
+  version = "4.0.1";
 
   pyproject = true;
 
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-Sr0Lz0kTasrWZye/VIbdJJQHjKVeSe+mk/eUB3MZCRo=";
+  src = fetchFromGitHub {
+    owner = "ionelmc";
+    repo = "python-redis-lock";
+    tag = "v${version}";
+    hash = "sha256-KlmVRglglvj3EuX1m2sLqd/yZeU7CjeRxSUJ/cT4ww4=";
   };
 
   # Fix django tests
@@ -32,11 +33,6 @@ buildPythonPackage rec {
   '';
 
   patches = [
-    # https://github.com/ionelmc/python-redis-lock/pull/119
-    (fetchpatch {
-      url = "https://github.com/ionelmc/python-redis-lock/commit/ae404b7834990b833c1f0f703ec8fbcfecd201c2.patch";
-      hash = "sha256-Fo43+pCtnrEMxMdEEdo0YfJGkBlhhH0GjYNgpZeHF3U=";
-    })
     ./test_signal_expiration_increase_sleep.patch
   ];
 
