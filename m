From: "Adam Pyle" <adam@pyle.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] plugp100: 5.1.5 -> 6.0.0.dev2
Date: Sat, 25 Jul 2026 11:24:37 +0000
Message-ID: <545576.patch.04f6dc9792a5@nixpkgs.nixlore.dev>
In-Reply-To: <545576@nixpkgs.nixlore.dev>
References: <545576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545576/commits/04f6dc9792a5ab97501433d43688ed56d0fe6b53
X-GitHub-Login: pyle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update `python3Packages.plugp100` to 6.0.0.dev2 (GitHub tag 6.0.0-dev.2).

Motivation & Downstream Context:
- Required by the [home-assistant-tapo-p100](https://github.com/petretiandrea/home-assistant-tapo-p100) Home Assistant custom integration (v3.5.0), which explicitly pins `plugp100==6.0.0.dev2` in `manifest.json`.
- PyPI carries `6.0.0.dev2`. We accept packaging this dev pre-release in Nixpkgs as `plugp100` has no other downstream dependents in Nixpkgs, avoiding breaking changes across the package set while enabling Tapo HA integration.

Derivation Modernization:
- Migrate derivation from legacy `format = "setuptools";` to `pyproject = true;` with `build-system = [ setuptools ];`, aligning with Nixpkgs hygiene tracking issue NixOS/nixpkgs#515974.
- Convert source hash to SRI `hash`.
- Preserve `finalAttrs.version` recursion in `tag` via `lib.replaceStrings`.
- Fix trailing space typo in `disabledTestPaths` (`"tests/unit/test_hub.py"`).

Tested:
- `nix-build -A python313Packages.plugp100` (33 unit tests pass).
- Verified on a NixOS configuration running Home Assistant: integration loads and operates Tapo devices as expected.

Assisted-by: Pi (antigravity/gemini-3.6-flash)
---
 .../python-modules/plugp100/default.nix       | 23 +++++++++++--------
 1 file changed, 14 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/plugp100/default.nix b/pkgs/development/python-modules/plugp100/default.nix
index 73c71905654e..69ca4e84b79d 100644
--- a/pkgs/development/python-modules/plugp100/default.nix
+++ b/pkgs/development/python-modules/plugp100/default.nix
@@ -2,6 +2,7 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  setuptools,
   certifi,
   scapy,
   urllib3,
@@ -17,24 +18,28 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "plugp100";
-  version = "5.1.5";
-  format = "setuptools";
+  version = "6.0.0.dev2";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "petretiandrea";
     repo = "plugp100";
-    tag = finalAttrs.version;
-    sha256 = "sha256-bPjgyScHxiUke/M5S6BOw7df7wbNuSy5ouVIK5guWxw=";
+    tag = lib.replaceStrings [ ".dev" ] [ "-dev." ] finalAttrs.version;
+    hash = "sha256-wYt51HwoRJzuJ+YW+mmB6ZosJGEz7DcRGfkFGQZ0DJE=";
   };
 
-  propagatedBuildInputs = [
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
+    aiohttp
     certifi
+    cryptography
     jsons
     requests
-    aiohttp
-    semantic-version
-    cryptography
     scapy
+    semantic-version
     urllib3
   ];
 
@@ -47,7 +52,7 @@ buildPythonPackage (finalAttrs: {
     "tests/integration/"
     "tests/unit/hub_child/"
     "tests/unit/test_plug_strip.py"
-    "tests/unit/test_hub.py "
+    "tests/unit/test_hub.py"
     "tests/unit/test_klap_protocol.py"
   ];
 
