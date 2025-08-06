From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 68/75] python3.pkgs.aioautomower: 2025.6.0 -> 2.1.2
Date: Wed, 06 Aug 2025 20:30:26 +0000
Message-ID: <431577.patch.ed82c9034204@nixpkgs.nixlore.dev>
In-Reply-To: <431577@nixpkgs.nixlore.dev>
References: <431577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431577/commits/ed82c90342044844072b70264029bc2ad16f0331
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/Thomas55555/aioautomower/releases/tag/v2.1.2
---
 .../python-modules/aioautomower/default.nix     | 17 +++++++++++++----
 1 file changed, 13 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/aioautomower/default.nix b/pkgs/development/python-modules/aioautomower/default.nix
index 5dd0db815be9..c7bb25405239 100644
--- a/pkgs/development/python-modules/aioautomower/default.nix
+++ b/pkgs/development/python-modules/aioautomower/default.nix
@@ -8,11 +8,13 @@
   ical,
   mashumaro,
   poetry-core,
+  poetry-dynamic-versioning,
   pyjwt,
   pytest-asyncio,
   pytest-cov-stub,
   pytestCheckHook,
   pythonOlder,
+  python-dateutil,
   syrupy,
   time-machine,
   tzlocal,
@@ -20,7 +22,7 @@
 
 buildPythonPackage rec {
   pname = "aioautomower";
-  version = "2025.6.0";
+  version = "2.1.2";
   pyproject = true;
 
   disabled = pythonOlder "3.11";
@@ -28,8 +30,8 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "Thomas55555";
     repo = "aioautomower";
-    tag = version;
-    hash = "sha256-6V3utjqCLQmO2iuWdn6kE8oz9XcJ/sCfeSMWmxL/2NE=";
+    tag = "v${version}";
+    hash = "sha256-NQCkJLVOqqKodSclx941HCEEBLS6gJuNS1uZysuXf8A=";
   };
 
   postPatch = ''
@@ -38,13 +40,17 @@ buildPythonPackage rec {
       --replace-fail 'version = "0.0.0"' 'version = "${version}"'
   '';
 
-  build-system = [ poetry-core ];
+  build-system = [
+    poetry-core
+    poetry-dynamic-versioning
+  ];
 
   dependencies = [
     aiohttp
     ical
     mashumaro
     pyjwt
+    python-dateutil
     tzlocal
   ];
 
@@ -68,6 +74,9 @@ buildPythonPackage rec {
     # Timezone mismatches
     "test_full_planner_event"
     "test_sinlge_planner_event"
+    "test_set_datetime"
+    "test_message_event"
+    "test_async_get_messages"
   ];
 
   meta = with lib; {
