From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/11] python3Packages.unidns: init at 0.0.4
Date: Sun, 02 Nov 2025 20:56:53 +0000
Message-ID: <457902.patch.e859fbd5f110@nixpkgs.nixlore.dev>
In-Reply-To: <457902@nixpkgs.nixlore.dev>
References: <457902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457902/commits/e859fbd5f11088f286c8cec181e8c74189366c26
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/unidns/default.nix         | 47 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 49 insertions(+)
 create mode 100644 pkgs/development/python-modules/unidns/default.nix

diff --git a/pkgs/development/python-modules/unidns/default.nix b/pkgs/development/python-modules/unidns/default.nix
new file mode 100644
index 000000000000..4655b929538d
--- /dev/null
+++ b/pkgs/development/python-modules/unidns/default.nix
@@ -0,0 +1,47 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  asysocks,
+}:
+
+buildPythonPackage rec {
+  pname = "unidns";
+  version = "0.0.4";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "skelsec";
+    repo = "unidns";
+    tag = version;
+    hash = "sha256-uhTb27HeBaoI4yURpNf1+D6bWIXSsmYzUyk0RJmgbjQ=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  pythonRelaxDeps = [
+    "asysocks"
+  ];
+
+  dependencies = [
+    asysocks
+  ];
+
+  # No tests provided
+  doCheck = false;
+
+  pythonImportsCheck = [
+    "unidns"
+  ];
+
+  meta = {
+    description = "Basic async DNS library";
+    homepage = "https://github.com/skelsec/unidns";
+    changelog = "https://github.com/skelsec/unidns/releases/${src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ sarahec ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 921f4bff8b9a..1adfc1cad9f4 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -19672,6 +19672,8 @@ self: super: with self; {
 
   unidiff = callPackage ../development/python-modules/unidiff { };
 
+  unidns = callPackage ../development/python-modules/unidns { };
+
   unifi-ap = callPackage ../development/python-modules/unifi-ap { };
 
   unifi-discovery = callPackage ../development/python-modules/unifi-discovery { };
