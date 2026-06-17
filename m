From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python3Packages.pytest-kafka: drop
Date: Wed, 17 Jun 2026 18:14:47 +0000
Message-ID: <532742.patch.45e774093a41@nixpkgs.nixlore.dev>
In-Reply-To: <532742@nixpkgs.nixlore.dev>
References: <532742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532742/commits/45e774093a41080df3c8dd8550b6e8c179ca2700
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pytest-kafka/default.nix   | 46 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 -
 3 files changed, 1 insertion(+), 48 deletions(-)
 delete mode 100644 pkgs/development/python-modules/pytest-kafka/default.nix

diff --git a/pkgs/development/python-modules/pytest-kafka/default.nix b/pkgs/development/python-modules/pytest-kafka/default.nix
deleted file mode 100644
index af77b53c8186..000000000000
--- a/pkgs/development/python-modules/pytest-kafka/default.nix
+++ /dev/null
@@ -1,46 +0,0 @@
-{
-  buildPythonPackage,
-  fetchFromGitLab,
-  lib,
-
-  # build system
-  setuptools,
-
-  # dependencies
-  kafka-python,
-  port-for,
-  pytest,
-}:
-
-buildPythonPackage rec {
-  pname = "pytest-kafka";
-  version = "0.8.1";
-  pyproject = true;
-
-  src = fetchFromGitLab {
-    owner = "karolinepauls";
-    repo = "pytest-kafka";
-    tag = "v${version}";
-    hash = "sha256-OR8SpNswbPOVtAcFuZgrZJR5K6wPb1TS5leybKWr3zY=";
-  };
-
-  build-system = [ setuptools ];
-
-  dependencies = [
-    kafka-python
-    port-for
-    pytest
-  ];
-
-  pythonImportsCheck = [ "pytest_kafka" ];
-
-  # Tests depends on a kafka server running
-  doCheck = false;
-
-  meta = {
-    description = "Pytest fixture factories for Zookeeper, Kafka server and Kafka consumer";
-    homepage = "https://gitlab.com/karolinepauls/pytest-kafka";
-    license = lib.licenses.mit;
-    maintainers = [ ];
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index bfb8f85412b0..39c48cbcf876 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -487,6 +487,7 @@ mapAliases {
   pysuez = throw "'pysuez' has been renamed to/replaced by 'pysuezv2'"; # Converted to throw 2025-10-29
   pytado = throw "'pytado' has been renamed to/replaced by 'python-tado'"; # Converted to throw 2025-10-29
   pytedee-async = aiotedee; # added 2025-07-06
+  pytest-kafka = throw "'pytest-kafka' was removed because it is no longer used"; # added 2026-06-17
   pytest-pep8 = throw "'pytest-pep8' has been renamed to/replaced by 'pytestpep8'"; # Converted to throw 2025-10-29
   pytest-subtests = throw "'pytest-subtests' has been integrated into pytest 9."; # Added 2026-01-21
   pytest_6 = throw "'pytest_6' has been renamed to/replaced by 'pytest'"; # Converted to throw 2025-10-29
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 723d60529351..5e7fc45de4ae 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -15677,8 +15677,6 @@ self: super: with self; {
 
   pytest-jupyter = callPackage ../development/python-modules/pytest-jupyter { };
 
-  pytest-kafka = callPackage ../development/python-modules/pytest-kafka { };
-
   pytest-lazy-fixture = callPackage ../development/python-modules/pytest-lazy-fixture { };
 
   pytest-lazy-fixtures = callPackage ../development/python-modules/pytest-lazy-fixtures { };
