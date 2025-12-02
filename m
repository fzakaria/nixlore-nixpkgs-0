From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] accuweather: migrate to by-name
Date: Tue, 02 Dec 2025 14:39:21 +0000
Message-ID: <467146.patch.184ce4328f95@nixpkgs.nixlore.dev>
In-Reply-To: <467146@nixpkgs.nixlore.dev>
References: <467146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467146/commits/184ce4328f9581c116dd56b7ade27684b249866f
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ac/accuweather/package.nix       | 45 ++++++++++++++++
 .../python-modules/accuweather/default.nix    | 54 -------------------
 pkgs/top-level/python-packages.nix            |  2 -
 3 files changed, 45 insertions(+), 56 deletions(-)
 create mode 100644 pkgs/by-name/ac/accuweather/package.nix
 delete mode 100644 pkgs/development/python-modules/accuweather/default.nix

diff --git a/pkgs/by-name/ac/accuweather/package.nix b/pkgs/by-name/ac/accuweather/package.nix
new file mode 100644
index 000000000000..836cb4bfe061
--- /dev/null
+++ b/pkgs/by-name/ac/accuweather/package.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+}:
+
+python3Packages.buildPythonPackage rec {
+  pname = "accuweather";
+  version = "4.2.2";
+  pyproject = true;
+
+  disabled = python3Packages.pythonOlder "3.12";
+
+  src = fetchFromGitHub {
+    owner = "bieniu";
+    repo = "accuweather";
+    tag = version;
+    hash = "sha256-ORxo92nfLGNRC+eWX4NrpoMgiCLbtfR5JA+23OT/L3Y=";
+  };
+
+  build-system = [ python3Packages.setuptools ];
+
+  dependencies = [
+    python3Packages.aiohttp
+    python3Packages.orjson
+  ];
+
+  nativeCheckInputs = [
+    python3Packages.aioresponses
+    python3Packages.pytest-asyncio
+    python3Packages.pytest-error-for-skips
+    python3Packages.pytestCheckHook
+    python3Packages.syrupy
+  ];
+
+  pythonImportsCheck = [ "accuweather" ];
+
+  meta = {
+    description = "Python wrapper for getting weather data from AccuWeather servers";
+    homepage = "https://github.com/bieniu/accuweather";
+    changelog = "https://github.com/bieniu/accuweather/releases/tag/${version}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ jamiemagee ];
+  };
+}
diff --git a/pkgs/development/python-modules/accuweather/default.nix b/pkgs/development/python-modules/accuweather/default.nix
deleted file mode 100644
index 120281bc02a9..000000000000
--- a/pkgs/development/python-modules/accuweather/default.nix
+++ /dev/null
@@ -1,54 +0,0 @@
-{
-  lib,
-  aiohttp,
-  aioresponses,
-  buildPythonPackage,
-  fetchFromGitHub,
-  orjson,
-  pytest-asyncio,
-  pytest-error-for-skips,
-  pytestCheckHook,
-  pythonOlder,
-  setuptools,
-  syrupy,
-}:
-
-buildPythonPackage rec {
-  pname = "accuweather";
-  version = "4.2.2";
-  pyproject = true;
-
-  disabled = pythonOlder "3.12";
-
-  src = fetchFromGitHub {
-    owner = "bieniu";
-    repo = "accuweather";
-    tag = version;
-    hash = "sha256-ORxo92nfLGNRC+eWX4NrpoMgiCLbtfR5JA+23OT/L3Y=";
-  };
-
-  build-system = [ setuptools ];
-
-  dependencies = [
-    aiohttp
-    orjson
-  ];
-
-  nativeCheckInputs = [
-    aioresponses
-    pytest-asyncio
-    pytest-error-for-skips
-    pytestCheckHook
-    syrupy
-  ];
-
-  pythonImportsCheck = [ "accuweather" ];
-
-  meta = {
-    description = "Python wrapper for getting weather data from AccuWeather servers";
-    homepage = "https://github.com/bieniu/accuweather";
-    changelog = "https://github.com/bieniu/accuweather/releases/tag/${version}";
-    license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ jamiemagee ];
-  };
-}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 6051daa09f6a..a6a7a204b327 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -47,8 +47,6 @@ self: super: with self; {
 
   accupy = callPackage ../development/python-modules/accupy { };
 
-  accuweather = callPackage ../development/python-modules/accuweather { };
-
   acme = callPackage ../development/python-modules/acme { };
 
   acme-tiny = callPackage ../development/python-modules/acme-tiny { };
