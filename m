From: "Jonathan Berrisch" <Jonathan@Berrisch.biz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python313Packages.entsoe-apy: init at 0.5.1
Date: Mon, 13 Oct 2025 18:24:28 +0000
Message-ID: <451742.patch.856a51d46394@nixpkgs.nixlore.dev>
In-Reply-To: <451742@nixpkgs.nixlore.dev>
References: <451742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451742/commits/856a51d46394e51804808fd3389fcf473c8c2aa2
X-GitHub-Login: BerriJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sigmanificient <edhyjox@gmail.com>
---
 .../python-modules/entsoe-apy/default.nix     | 47 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 49 insertions(+)
 create mode 100644 pkgs/development/python-modules/entsoe-apy/default.nix

diff --git a/pkgs/development/python-modules/entsoe-apy/default.nix b/pkgs/development/python-modules/entsoe-apy/default.nix
new file mode 100644
index 000000000000..9be508c91435
--- /dev/null
+++ b/pkgs/development/python-modules/entsoe-apy/default.nix
@@ -0,0 +1,47 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  pytestCheckHook,
+  isodate,
+  httpx,
+  loguru,
+  xsdata-pydantic,
+}:
+
+buildPythonPackage rec {
+  pname = "entsoe-apy";
+  version = "0.5.1";
+
+  src = fetchFromGitHub {
+    owner = "berrij";
+    repo = "entsoe-apy";
+    tag = "v${version}";
+    hash = "sha256-aOZsD8Cio7TjYHnUlgfgVWLB2+AnDw1J2fTcD8PFioE=";
+  };
+
+  pyproject = true;
+  build-system = [ setuptools ];
+
+  dependencies = [
+    httpx
+    loguru
+    xsdata-pydantic
+    isodate
+  ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  pythonImportsCheck = [
+    "entsoe"
+  ];
+
+  meta = {
+    description = "Python Package to Query the ENTSO-E API";
+    homepage = "https://github.com/berrij/entsoe-apy";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ berrij ];
+    platforms = lib.platforms.all;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index ccca359cd334..0d11fbf5c425 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4784,6 +4784,8 @@ self: super: with self; {
 
   entrypoints = callPackage ../development/python-modules/entrypoints { };
 
+  entsoe-apy = callPackage ../development/python-modules/entsoe-apy { };
+
   enturclient = callPackage ../development/python-modules/enturclient { };
 
   env-canada = callPackage ../development/python-modules/env-canada { };
