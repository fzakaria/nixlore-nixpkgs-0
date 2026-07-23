From: =?utf-8?q?Jan_van_Br=C3=BCgge?= <supermanitu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] python3Packages.audible: 0.10.0 -> 0.12.0
Date: Thu, 23 Jul 2026 09:58:57 +0000
Message-ID: <544826.patch.9d0df86e63e5@nixpkgs.nixlore.dev>
In-Reply-To: <544826@nixpkgs.nixlore.dev>
References: <544826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544826/commits/9d0df86e63e581f9db4fa307484a59a5e609c6a7
X-GitHub-Login: jvanbruegge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/audible/default.nix        | 36 +++++++++++++++----
 1 file changed, 30 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/audible/default.nix b/pkgs/development/python-modules/audible/default.nix
index d7fcc4646f15..e4536e43137b 100644
--- a/pkgs/development/python-modules/audible/default.nix
+++ b/pkgs/development/python-modules/audible/default.nix
@@ -4,7 +4,7 @@
   buildPythonPackage,
 
   # build-system
-  poetry-core,
+  hatchling,
 
   # dependencies
   beautifulsoup4,
@@ -13,26 +13,33 @@
   pillow,
   pyaes,
   rsa,
+  cryptography,
+  pycryptodome,
+  orjson,
+  ujson,
+  python-rapidjson,
 
   # test dependencies
   pytestCheckHook,
+  git,
+  git-cliff,
 }:
 
 buildPythonPackage rec {
   pname = "audible";
-  version = "0.10.0";
+  version = "0.12.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "mkb79";
     repo = "Audible";
     tag = "v${version}";
-    hash = "sha256-ILGhjuPIxpRxu/dVDmz531FUgMWosk4P+onPJltuPIs=";
+    hash = "sha256-N13R6HQyfd3Q2cBvxjnVzCXtoW9JE54IMqBX5qgeteI=";
   };
 
-  nativeBuildInputs = [ poetry-core ];
+  build-system = [ hatchling ];
 
-  propagatedBuildInputs = [
+  dependencies = [
     pillow
     beautifulsoup4
     httpx
@@ -41,7 +48,24 @@ buildPythonPackage rec {
     rsa
   ];
 
-  nativeCheckInputs = [ pytestCheckHook ];
+  optional-dependencies = {
+    cryptography = [ cryptography ];
+    pycryptodome = [ pycryptodome ];
+    orjson = [ orjson ];
+    ujson = [ ujson ];
+    rapidjson = [ python-rapidjson ];
+    json-fast = [ orjson ];
+    json-full = [
+      orjson
+      ujson
+    ];
+  };
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    git
+    git-cliff
+  ];
 
   pythonImportsCheck = [ "audible" ];
 
