From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.otxv2: init at 1.5.12
Date: Tue, 16 Dec 2025 08:50:59 +0000
Message-ID: <471292.patch.1a095ebe85b8@nixpkgs.nixlore.dev>
In-Reply-To: <471292@nixpkgs.nixlore.dev>
References: <471292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471292/commits/1a095ebe85b8a60278ff9f28c6fade690aa17342
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Python SDK for AlienVault OTX

https://github.com/AlienVault-OTX/OTX-Python-SDK
---
 .../python-modules/otxv2/default.nix          | 43 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 45 insertions(+)
 create mode 100644 pkgs/development/python-modules/otxv2/default.nix

diff --git a/pkgs/development/python-modules/otxv2/default.nix b/pkgs/development/python-modules/otxv2/default.nix
new file mode 100644
index 000000000000..6dc9b8138e3c
--- /dev/null
+++ b/pkgs/development/python-modules/otxv2/default.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  python-dateutil,
+  pytz,
+  requests,
+  setuptools,
+}:
+
+buildPythonPackage rec {
+  pname = "otxv2";
+  version = "1.5.12";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "AlienVault-OTX";
+    repo = "OTX-Python-SDK";
+    tag = version;
+    hash = "sha256-JAjBXNsX0Cuni+4L6I1RuaSfors5cBAZ2krPLhIFluY=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    python-dateutil
+    pytz
+    requests
+  ];
+
+  # Tests require network access
+  doCheck = false;
+
+  pythonImportsCheck = [ "OTXv2" ];
+
+  meta = {
+    description = "The Python SDK for AlienVault OTX";
+    homepage = "https://github.com/AlienVault-OTX/OTX-Python-SDK";
+    changelog = "https://github.com/AlienVault-OTX/OTX-Python-SDK/releases/tag/${src.tag}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ fab ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 45281040bfd8..aef1285b0a70 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -11566,6 +11566,8 @@ self: super: with self; {
 
   ots-python = callPackage ../development/python-modules/ots-python { };
 
+  otxv2 = callPackage ../development/python-modules/otxv2 { };
+
   ourgroceries = callPackage ../development/python-modules/ourgroceries { };
 
   outcome = callPackage ../development/python-modules/outcome { };
