From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/11] rename python3Packages.minikerberos-bad -> python3Packages.kerbad
Date: Sun, 02 Nov 2025 20:56:48 +0000
Message-ID: <457902.patch.1db9950cf1bf@nixpkgs.nixlore.dev>
In-Reply-To: <457902@nixpkgs.nixlore.dev>
References: <457902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457902/commits/1db9950cf1bfe70c3cdaefc9ee5910e9a2662499
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/asyauth-bad/default.nix    |  4 +-
 .../python-modules/bloodyad/default.nix       |  6 +--
 .../python-modules/kerbad/default.nix         | 53 +++++++++++++++++++
 .../minikerberos-bad/default.nix              | 53 -------------------
 .../python-modules/msldap-bad/default.nix     |  4 +-
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  4 +-
 7 files changed, 63 insertions(+), 62 deletions(-)
 create mode 100644 pkgs/development/python-modules/kerbad/default.nix
 delete mode 100644 pkgs/development/python-modules/minikerberos-bad/default.nix

diff --git a/pkgs/development/python-modules/asyauth-bad/default.nix b/pkgs/development/python-modules/asyauth-bad/default.nix
index dae4904fcf81..88492effe879 100644
--- a/pkgs/development/python-modules/asyauth-bad/default.nix
+++ b/pkgs/development/python-modules/asyauth-bad/default.nix
@@ -4,7 +4,7 @@
   asysocks,
   buildPythonPackage,
   fetchFromGitHub,
-  minikerberos-bad,
+  kerbad,
   setuptools,
   unicrypto,
 }:
@@ -26,7 +26,7 @@ buildPythonPackage rec {
   dependencies = [
     asn1crypto
     asysocks
-    minikerberos-bad
+    kerbad
     unicrypto
   ];
 
diff --git a/pkgs/development/python-modules/bloodyad/default.nix b/pkgs/development/python-modules/bloodyad/default.nix
index 7cba2ac12efb..a993caa8e472 100644
--- a/pkgs/development/python-modules/bloodyad/default.nix
+++ b/pkgs/development/python-modules/bloodyad/default.nix
@@ -7,7 +7,7 @@
   dnspython,
   fetchFromGitHub,
   hatchling,
-  minikerberos-bad,
+  kerbad,
   msldap-bad,
   pyasn1,
   pytestCheckHook,
@@ -32,7 +32,7 @@ buildPythonPackage rec {
   pythonRelaxDeps = [ "cryptography" ];
 
   pythonRemoveDeps = [
-    "minikerberos-bad"
+    "kerbad"
     "msldap-bad"
   ];
 
@@ -42,7 +42,7 @@ buildPythonPackage rec {
     asn1crypto
     cryptography
     dnspython
-    minikerberos-bad
+    kerbad
     msldap-bad
     winacl
   ];
diff --git a/pkgs/development/python-modules/kerbad/default.nix b/pkgs/development/python-modules/kerbad/default.nix
new file mode 100644
index 000000000000..34e238f4d97e
--- /dev/null
+++ b/pkgs/development/python-modules/kerbad/default.nix
@@ -0,0 +1,53 @@
+{
+  lib,
+  asn1crypto,
+  asysocks,
+  buildPythonPackage,
+  cryptography,
+  fetchFromGitHub,
+  fetchPypi,
+  oscrypto,
+  pythonOlder,
+  setuptools,
+  six,
+  tqdm,
+  unicrypto,
+}:
+
+buildPythonPackage rec {
+  pname = "kerbad";
+  version = "0.4.4";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "CravateRouge";
+    repo = "kerbad";
+    tag = version;
+    hash = "sha256-pnIn7UOpnCke6voFvOwcONXDd9i/di1lE/57vkg0/0w=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    asn1crypto
+    cryptography
+    asysocks
+    oscrypto
+    six
+    tqdm
+    unicrypto
+  ];
+
+  # Module has no tests
+  doCheck = false;
+
+  pythonImportsCheck = [ "minikerberos" ];
+
+  meta = {
+    description = "Kerberos manipulation library in pure Python";
+    homepage = "https://github.com/CravateRouge/kerbad";
+    changelog = "https://github.com/CravateRouge/kerbad/releases/tag/${src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ fab ];
+  };
+}
diff --git a/pkgs/development/python-modules/minikerberos-bad/default.nix b/pkgs/development/python-modules/minikerberos-bad/default.nix
deleted file mode 100644
index c018ff09a170..000000000000
--- a/pkgs/development/python-modules/minikerberos-bad/default.nix
+++ /dev/null
@@ -1,53 +0,0 @@
-{
-  lib,
-  asn1crypto,
-  asysocks,
-  buildPythonPackage,
-  cryptography,
-  fetchFromGitHub,
-  fetchPypi,
-  oscrypto,
-  pythonOlder,
-  setuptools,
-  six,
-  tqdm,
-  unicrypto,
-}:
-
-buildPythonPackage rec {
-  pname = "minikerberos-bad";
-  version = "0.4.4";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "CravateRouge";
-    repo = "minikerberos-bAD";
-    tag = version;
-    hash = "sha256-pnIn7UOpnCke6voFvOwcONXDd9i/di1lE/57vkg0/0w=";
-  };
-
-  build-system = [ setuptools ];
-
-  dependencies = [
-    asn1crypto
-    cryptography
-    asysocks
-    oscrypto
-    six
-    tqdm
-    unicrypto
-  ];
-
-  # Module has no tests
-  doCheck = false;
-
-  pythonImportsCheck = [ "minikerberos" ];
-
-  meta = {
-    description = "Kerberos manipulation library in pure Python";
-    homepage = "https://github.com/CravateRouge/minikerberos-bAD";
-    changelog = "https://github.com/CravateRouge/minikerberos-bAD/releases/tag/${src.tag}";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ fab ];
-  };
-}
diff --git a/pkgs/development/python-modules/msldap-bad/default.nix b/pkgs/development/python-modules/msldap-bad/default.nix
index cda5f09b3190..a976d27fe487 100644
--- a/pkgs/development/python-modules/msldap-bad/default.nix
+++ b/pkgs/development/python-modules/msldap-bad/default.nix
@@ -5,7 +5,7 @@
   asysocks,
   buildPythonPackage,
   fetchFromGitHub,
-  minikerberos-bad,
+  kerbad,
   prompt-toolkit,
   setuptools,
   tabulate,
@@ -33,7 +33,7 @@ buildPythonPackage rec {
     asyauth-bad
     asn1crypto
     asysocks
-    minikerberos-bad
+    kerbad
     prompt-toolkit
     tabulate
     tqdm
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 02685beb6740..0f5cea7eb838 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -251,6 +251,7 @@ mapAliases {
   memcached = throw "'memcached' has been renamed to/replaced by 'python-memcached'"; # Converted to throw 2025-10-29
   memory_profiler = throw "'memory_profiler' has been renamed to/replaced by 'memory-profiler'"; # Converted to throw 2025-10-29
   mesa = throw "python3Packages.mesa has been removed because it has been marked as broken since at least November 2024."; # Added 2025-10-03
+  minikerberos-bad = throw "'minikerberos-bad' has been renamed to/replaced by 'kerbad'"; # added 2025-11-06
   mir_eval = throw "'mir_eval' has been renamed to/replaced by 'mir-eval'"; # Converted to throw 2025-10-29
   mistune_2_0 = throw "'mistune_2_0' has been renamed to/replaced by 'mistune'"; # Converted to throw 2025-10-29
   mkdocs-awesome-pages-plugin = throw "'mkdocs-awesome-pages-plugin' has been renamed to/replaced by 'mkdocs-awesome-nav'"; # Converted to throw 2025-10-29
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index aba032811680..9b9474a67328 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7870,6 +7870,8 @@ self: super: with self; {
 
   keras = callPackage ../development/python-modules/keras { };
 
+  kerbad = callPackage ../development/python-modules/kerbad { };
+
   kerberos = callPackage ../development/python-modules/kerberos { };
 
   kernels = callPackage ../development/python-modules/kernels { };
@@ -9451,8 +9453,6 @@ self: super: with self; {
 
   minikerberos = callPackage ../development/python-modules/minikerberos { };
 
-  minikerberos-bad = callPackage ../development/python-modules/minikerberos-bad { };
-
   minimal-snowplow-tracker = callPackage ../development/python-modules/minimal-snowplow-tracker { };
 
   minimock = callPackage ../development/python-modules/minimock { };
