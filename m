From: "kilyanni" <github@nkilian.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.ansible-vault-rw: rename to ansible-vault
Date: Wed, 15 Jul 2026 09:58:06 +0000
Message-ID: <542178.patch.82473c7d4c39@nixpkgs.nixlore.dev>
In-Reply-To: <542178@nixpkgs.nixlore.dev>
References: <542178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542178/commits/82473c7d4c39c0b72e37f5dc100022eefa30a9ff
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ansible-vault-rw/default.nix              | 49 -------------------
 .../python-modules/ansible-vault/default.nix  | 49 +++++++++++++++++++
 .../bittensor-wallet/default.nix              |  4 +-
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 +-
 5 files changed, 53 insertions(+), 52 deletions(-)
 delete mode 100644 pkgs/development/python-modules/ansible-vault-rw/default.nix
 create mode 100644 pkgs/development/python-modules/ansible-vault/default.nix

diff --git a/pkgs/development/python-modules/ansible-vault-rw/default.nix b/pkgs/development/python-modules/ansible-vault-rw/default.nix
deleted file mode 100644
index 16b858e5a1b0..000000000000
--- a/pkgs/development/python-modules/ansible-vault-rw/default.nix
+++ /dev/null
@@ -1,49 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchPypi,
-
-  # build-system
-  setuptools,
-
-  # dependencies
-  ansible-core,
-
-  # tests
-  pytestCheckHook,
-}:
-
-buildPythonPackage rec {
-  pname = "ansible-vault-rw";
-  version = "2.1.0";
-  pyproject = true;
-
-  src = fetchPypi {
-    pname = "ansible-vault";
-    inherit version;
-    hash = "sha256-XOj9tUcPFEm3a/B64qvFZIDa1INWrkBchbaG77ZNvV4";
-  };
-
-  nativeBuildInputs = [ setuptools ];
-
-  propagatedBuildInputs = [ ansible-core ];
-
-  # Otherwise tests will fail to create directory
-  # Permission denied: '/homeless-shelter'
-  preCheck = ''
-    export HOME=$(mktemp -d)
-  '';
-
-  # no tests in sdist, no 2.1.0 tag on git
-  doCheck = false;
-
-  nativeCheckInputs = [ pytestCheckHook ];
-
-  meta = {
-    description = "This project aim to R/W an ansible-vault yaml file";
-    homepage = "https://github.com/tomoh1r/ansible-vault";
-    changelog = "https://github.com/tomoh1r/ansible-vault/blob/master/CHANGES.txt";
-    license = lib.licenses.gpl3;
-    maintainers = with lib.maintainers; [ StillerHarpo ];
-  };
-}
diff --git a/pkgs/development/python-modules/ansible-vault/default.nix b/pkgs/development/python-modules/ansible-vault/default.nix
new file mode 100644
index 000000000000..a4f8912c02ce
--- /dev/null
+++ b/pkgs/development/python-modules/ansible-vault/default.nix
@@ -0,0 +1,49 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+
+  # build-system
+  setuptools,
+
+  # dependencies
+  ansible-core,
+
+  # tests
+  pytestCheckHook,
+}:
+
+buildPythonPackage rec {
+  pname = "ansible-vault";
+  version = "4.1.0";
+  pyproject = true;
+
+  src = fetchPypi {
+    pname = "ansible-vault";
+    inherit version;
+    hash = "sha256-XOj9tUcPFEm3a/B64qvFZIDa1INWrkBchbaG77ZNvV4";
+  };
+
+  nativeBuildInputs = [ setuptools ];
+
+  propagatedBuildInputs = [ ansible-core ];
+
+  # Otherwise tests will fail to create directory
+  # Permission denied: '/homeless-shelter'
+  preCheck = ''
+    export HOME=$(mktemp -d)
+  '';
+
+  # no tests in sdist, no 2.1.0 tag on git
+  doCheck = false;
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  meta = {
+    description = "This project aim to R/W an ansible-vault yaml file";
+    homepage = "https://github.com/tomoh1r/ansible-vault";
+    changelog = "https://github.com/tomoh1r/ansible-vault/blob/master/CHANGES.txt";
+    license = lib.licenses.gpl3;
+    maintainers = with lib.maintainers; [ StillerHarpo ];
+  };
+}
diff --git a/pkgs/development/python-modules/bittensor-wallet/default.nix b/pkgs/development/python-modules/bittensor-wallet/default.nix
index 508fc635930c..d6e04065d52c 100644
--- a/pkgs/development/python-modules/bittensor-wallet/default.nix
+++ b/pkgs/development/python-modules/bittensor-wallet/default.nix
@@ -9,7 +9,7 @@
   libsodium,
   libiconv,
   pytestCheckHook,
-  ansible-vault-rw,
+  ansible-vault,
   setuptools,
 }:
 
@@ -48,7 +48,7 @@ buildPythonPackage (finalAttrs: {
 
   nativeCheckInputs = [
     pytestCheckHook
-    ansible-vault-rw
+    ansible-vault
     setuptools
   ];
 
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index e59d88ce3f66..be7ef4fbf689 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -86,6 +86,7 @@ mapAliases {
   amazon-kclpy = throw "amazon-kclpy has been removed because it has been marked as broken since at least November 2024."; # Added 2025-10-03
   amazon_kclpy = throw "'amazon_kclpy' has been renamed to/replaced by 'amazon-kclpy'"; # Converted to throw 2025-10-29
   amqplib = throw "amqplib has been removed as it was unmaintained upstream"; # Added 2025-11-22
+  ansible-vault-rw = ansible-vault; # Added 2026-07-10
   ansiconv = throw "ansiconv has been removed because it was archived upstream"; # Added 2026-01-14
   ansiwrap = throw "ansiwrap has been removed because it has been marked as broken since at least November 2024."; # Added 2025-10-03
   apkit = throw "apkit was removed because it is unmaintained upstream and different from apkit on PyPI"; # added 2025-09-13
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index a951003c2f95..0eb74b53b248 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1139,7 +1139,7 @@ self: super: with self; {
 
   ansible-runner = callPackage ../development/python-modules/ansible-runner { };
 
-  ansible-vault-rw = callPackage ../development/python-modules/ansible-vault-rw { };
+  ansible-vault = callPackage ../development/python-modules/ansible-vault { };
 
   ansicolor = callPackage ../development/python-modules/ansicolor { };
 
