From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.wyoming: 1.7.2 -> 1.8.0
Date: Fri, 10 Oct 2025 23:39:00 +0000
Message-ID: <450844.patch.d433c6fba119@nixpkgs.nixlore.dev>
In-Reply-To: <450844@nixpkgs.nixlore.dev>
References: <450844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450844/commits/d433c6fba11950459b959a31dadabcf0dedba170
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/OHF-Voice/wyoming/releases/tag/1.8.0
---
 .../python-modules/wyoming/default.nix        | 27 +++++++++++++------
 1 file changed, 19 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/wyoming/default.nix b/pkgs/development/python-modules/wyoming/default.nix
index 56af4b52e6df..763157aabb28 100644
--- a/pkgs/development/python-modules/wyoming/default.nix
+++ b/pkgs/development/python-modules/wyoming/default.nix
@@ -7,9 +7,13 @@
   setuptools,
 
   # optional-dependencies
+  flask,
+  swagger-ui-py,
   zeroconf,
 
   # tests
+  pytest-asyncio,
+  pytestCheckHook,
   wyoming-faster-whisper,
   wyoming-openwakeword,
   wyoming-piper,
@@ -17,35 +21,42 @@
 
 buildPythonPackage rec {
   pname = "wyoming";
-  version = "1.7.2";
+  version = "1.8.0";
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "rhasspy";
+    owner = "OHF-Voice";
     repo = "wyoming";
-    tag = version;
-    hash = "sha256-tLwMysBxNPk5ztkwuuOhChhGgY+uEE9uA4S5ZVlVtY0=";
+    tag = "v${version}";
+    hash = "sha256-s1wYGqoTIsKj3u99/9KdKZmzUGzGeYq1TJHOkOVwkHQ=";
   };
 
   build-system = [ setuptools ];
 
   optional-dependencies = {
+    http = [
+      flask
+      swagger-ui-py
+    ];
     zeroconf = [ zeroconf ];
   };
 
   pythonImportsCheck = [ "wyoming" ];
 
-  # no tests
-  doCheck = false;
+  nativeCheckInputs = [
+    pytest-asyncio
+    pytestCheckHook
+  ]
+  ++ lib.flatten (lib.attrValues optional-dependencies);
 
   passthru.tests = {
     inherit wyoming-faster-whisper wyoming-openwakeword wyoming-piper;
   };
 
   meta = with lib; {
-    changelog = "https://github.com/rhasspy/wyoming/releases/tag/${src.tag}";
+    changelog = "https://github.com/OHF-Voice/wyoming/releases/tag/${src.tag}";
     description = "Protocol for Rhasspy Voice Assistant";
-    homepage = "https://github.com/rhasspy/wyoming";
+    homepage = "https://github.com/OHF-Voice/wyoming";
     license = licenses.mit;
     maintainers = with maintainers; [ hexa ];
   };
