From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.qbusmqttapi: 1.3.0 -> 1.4.2
Date: Sun, 03 Aug 2025 10:45:12 +0000
Message-ID: <430591.patch.b65f0f7dcef7@nixpkgs.nixlore.dev>
In-Reply-To: <430591@nixpkgs.nixlore.dev>
References: <430591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430591/commits/b65f0f7dcef767185e92df4c208dd3fb0f476d95
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/Qbus-iot/qbusmqttapi/releases/tag/v1.4.2
---
 .../python-modules/qbusmqttapi/default.nix    | 22 +++++++++++++++----
 1 file changed, 18 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/qbusmqttapi/default.nix b/pkgs/development/python-modules/qbusmqttapi/default.nix
index 8d32386b2047..81afcca88ab0 100644
--- a/pkgs/development/python-modules/qbusmqttapi/default.nix
+++ b/pkgs/development/python-modules/qbusmqttapi/default.nix
@@ -2,22 +2,35 @@
   buildPythonPackage,
   fetchFromGitHub,
   lib,
-  setuptools,
+  hatchling,
+  aiohttp,
+  yarl,
 }:
 
 buildPythonPackage rec {
   pname = "qbusmqttapi";
-  version = "1.3.0";
+  version = "1.4.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Qbus-iot";
     repo = "qbusmqttapi";
     tag = "v${version}";
-    hash = "sha256-1Srp1FOnTw7TwE0OTY+q6R1d/M7/LH9leCUZMADE++Y=";
+    hash = "sha256-8TNtfBxJcSwlcAgKF6Gvn+e4NGbOIE3JWBAgFKmNyKA=";
   };
 
-  build-system = [ setuptools ];
+  postPatch = ''
+    # Upstream uses a placeholder version in pyproject.toml
+    substituteInPlace pyproject.toml \
+      --replace-fail '"0.0.0"' '"${version}"'
+  '';
+
+  build-system = [ hatchling ];
+
+  dependencies = [
+    aiohttp
+    yarl
+  ];
 
   pythonImportsCheck = [ "qbusmqttapi" ];
 
@@ -27,6 +40,7 @@ buildPythonPackage rec {
   meta = {
     description = "MQTT API for Qbus Home Automation";
     homepage = "https://github.com/Qbus-iot/qbusmqttapi";
+    changelog = "https://github.com/Qbus-iot/qbusmqttapi/releases/tag/${src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ dotlambda ];
   };
