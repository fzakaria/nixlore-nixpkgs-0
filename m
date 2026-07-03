From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.valhallaapi: init at 0.5.2
Date: Fri, 03 Jul 2026 20:39:53 +0000
Message-ID: <538227.patch.a48b3e7c7d6e@nixpkgs.nixlore.dev>
In-Reply-To: <538227@nixpkgs.nixlore.dev>
References: <538227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538227/commits/a48b3e7c7d6e5cb3ce208ea7ab50a9d333fbb112
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Valhalla API Client

https://github.com/NextronSystems/valhallaAPI
---
 .../python-modules/valhallaapi/default.nix    | 48 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 50 insertions(+)
 create mode 100644 pkgs/development/python-modules/valhallaapi/default.nix

diff --git a/pkgs/development/python-modules/valhallaapi/default.nix b/pkgs/development/python-modules/valhallaapi/default.nix
new file mode 100644
index 000000000000..0ac99d469f2a
--- /dev/null
+++ b/pkgs/development/python-modules/valhallaapi/default.nix
@@ -0,0 +1,48 @@
+{
+  lib,
+  buildPythonPackage,
+  configparser,
+  fetchFromGitHub,
+  nix-update-script,
+  packaging,
+  requests,
+  setuptools,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "valhallaapi";
+  version = "0.5.2";
+  pyproject = true;
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "NextronSystems";
+    repo = "valhallaAPI";
+    tag = finalAttrs.version;
+    hash = "sha256-B4nF1t+d6J7XXu51NjbvIUercBn/pQaXWkWpX99ok/M=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    configparser
+    packaging
+    requests
+  ];
+
+  pythonImportsCheck = [ "valhallaAPI" ];
+
+  # Tests require network access
+  doCheck = false;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Valhalla API Client";
+    homepage = "https://github.com/NextronSystems/valhallaAPI";
+    changelog = "https://github.com/NextronSystems/valhallaAPI/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ fab ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 9c5a40510b08..7b73fb493943 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -21352,6 +21352,8 @@ self: super: with self; {
     callPackage ../development/python-modules/vacuum-map-parser-roborock
       { };
 
+  valhallaapi = callPackage ../development/python-modules/valhallaapi { };
+
   validate-email = callPackage ../development/python-modules/validate-email { };
 
   validator-collection = callPackage ../development/python-modules/validator-collection { };
