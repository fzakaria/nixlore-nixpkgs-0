From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/11] rename python3Packages.msldap-bad -> python3Packages.badldap
Date: Sun, 02 Nov 2025 20:56:54 +0000
Message-ID: <457902.patch.a090aa84b715@nixpkgs.nixlore.dev>
In-Reply-To: <457902@nixpkgs.nixlore.dev>
References: <457902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457902/commits/a090aa84b715396336ff5e565b29a51bb43a954a
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/badldap/default.nix        | 56 ++++++++++++++++++
 .../python-modules/bloodyad/default.nix       |  6 +-
 .../python-modules/msldap-bad/default.nix     | 57 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  4 +-
 5 files changed, 62 insertions(+), 62 deletions(-)
 create mode 100644 pkgs/development/python-modules/badldap/default.nix
 delete mode 100644 pkgs/development/python-modules/msldap-bad/default.nix

diff --git a/pkgs/development/python-modules/badldap/default.nix b/pkgs/development/python-modules/badldap/default.nix
new file mode 100644
index 000000000000..9e57addb9161
--- /dev/null
+++ b/pkgs/development/python-modules/badldap/default.nix
@@ -0,0 +1,56 @@
+{
+  lib,
+  asn1crypto,
+  asysocks,
+  badauth,
+  buildPythonPackage,
+  fetchFromGitHub,
+  kerbad,
+  prompt-toolkit,
+  setuptools,
+  tabulate,
+  tqdm,
+  unicrypto,
+  wcwidth,
+  winacl,
+}:
+
+buildPythonPackage rec {
+  pname = "badldap";
+  version = "0.5.10";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "CravateRouge";
+    repo = "badldap";
+    tag = version;
+    hash = "sha256-CnHXEE1tdIXv+Qb3pS+cNxVtcTOVaq6mrQxu3wr1Xxo=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    asn1crypto
+    asysocks
+    badauth
+    kerbad
+    prompt-toolkit
+    tabulate
+    tqdm
+    unicrypto
+    wcwidth
+    winacl
+  ];
+
+  # Module doesn't have tests
+  doCheck = false;
+
+  pythonImportsCheck = [ "badldap" ];
+
+  meta = {
+    description = "LDAP library for auditing MS AD";
+    homepage = "https://github.com/CravateRouge/badldap";
+    license = lib.licenses.mit;
+    maintainers = [ ];
+  };
+}
diff --git a/pkgs/development/python-modules/bloodyad/default.nix b/pkgs/development/python-modules/bloodyad/default.nix
index a993caa8e472..ff63a21d90ca 100644
--- a/pkgs/development/python-modules/bloodyad/default.nix
+++ b/pkgs/development/python-modules/bloodyad/default.nix
@@ -8,7 +8,7 @@
   fetchFromGitHub,
   hatchling,
   kerbad,
-  msldap-bad,
+  badldap,
   pyasn1,
   pytestCheckHook,
   pythonOlder,
@@ -33,7 +33,7 @@ buildPythonPackage rec {
 
   pythonRemoveDeps = [
     "kerbad"
-    "msldap-bad"
+    "badldap"
   ];
 
   build-system = [ hatchling ];
@@ -43,7 +43,7 @@ buildPythonPackage rec {
     cryptography
     dnspython
     kerbad
-    msldap-bad
+    badldap
     winacl
   ];
 
diff --git a/pkgs/development/python-modules/msldap-bad/default.nix b/pkgs/development/python-modules/msldap-bad/default.nix
deleted file mode 100644
index 8f790f4c46db..000000000000
--- a/pkgs/development/python-modules/msldap-bad/default.nix
+++ /dev/null
@@ -1,57 +0,0 @@
-{
-  lib,
-  asn1crypto,
-  badauth,
-  asysocks,
-  buildPythonPackage,
-  fetchFromGitHub,
-  kerbad,
-  prompt-toolkit,
-  setuptools,
-  tabulate,
-  tqdm,
-  unicrypto,
-  wcwidth,
-  winacl,
-}:
-
-buildPythonPackage rec {
-  pname = "msldap-bad";
-  version = "0.5.10";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "CravateRouge";
-    repo = "msldap-bAD";
-    tag = version;
-    hash = "sha256-CnHXEE1tdIXv+Qb3pS+cNxVtcTOVaq6mrQxu3wr1Xxo=";
-  };
-
-  build-system = [ setuptools ];
-
-  dependencies = [
-    badauth
-    asn1crypto
-    asysocks
-    kerbad
-    prompt-toolkit
-    tabulate
-    tqdm
-    unicrypto
-    wcwidth
-    winacl
-  ];
-
-  # Module doesn't have tests
-  doCheck = false;
-
-  pythonImportsCheck = [ "msldap" ];
-
-  meta = {
-    description = "LDAP library for auditing MS AD";
-    homepage = "https://github.com/CravateRouge/msldap-bAD";
-    changelog = "https://github.com/CravateRouge/msldap-bAD/releases/tag/${src.tag}";
-    license = lib.licenses.mit;
-    maintainers = [ ];
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 26ba300d01f1..22b3143b797d 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -259,6 +259,7 @@ mapAliases {
   mkdocs-macros = mkdocs-macros-plugin; # added 2025-09-02
   mkdocs-minify = throw "'mkdocs-minify' has been renamed to/replaced by 'mkdocs-minify-plugin'"; # Converted to throw 2025-10-29
   mne-python = throw "'mne-python' has been renamed to/replaced by 'mne'"; # Converted to throw 2025-10-29
+  msldap-bad = throw "'msldap-bad' has been renamed to/replaced by 'badldap'"; # added 2025-11-06
   multi_key_dict = throw "'multi_key_dict' has been renamed to/replaced by 'multi-key-dict'"; # Converted to throw 2025-10-29
   mutag = throw "mutag has been removed because it is unmaintained since 2018"; # added 2025-05-25
   net2grid = throw "'net2grid' has been renamed to/replaced by 'gridnet'"; # Converted to throw 2025-10-29
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 1adfc1cad9f4..515ff03070b8 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1694,6 +1694,8 @@ self: super: with self; {
 
   badauth = callPackage ../development/python-modules/badauth { };
 
+  badldap = callPackage ../development/python-modules/badldap { };
+
   badsecrets = callPackage ../development/python-modules/badsecrets { };
 
   bagit = callPackage ../development/python-modules/bagit { };
@@ -9845,8 +9847,6 @@ self: super: with self; {
 
   msldap = callPackage ../development/python-modules/msldap { };
 
-  msldap-bad = callPackage ../development/python-modules/msldap-bad { };
-
   mslex = callPackage ../development/python-modules/mslex { };
 
   msmart-ng = callPackage ../development/python-modules/msmart-ng { };
