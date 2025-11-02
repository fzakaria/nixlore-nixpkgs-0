From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/11] python3Packages.asyauth-bad -> python3Packages.badauth
Date: Sun, 02 Nov 2025 20:56:51 +0000
Message-ID: <457902.patch.f83f8cad394e@nixpkgs.nixlore.dev>
In-Reply-To: <457902@nixpkgs.nixlore.dev>
References: <457902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457902/commits/f83f8cad394e2bdd485f3b44c9947a45d8162056
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/asyauth-bad/default.nix    | 45 -------------------
 .../python-modules/badauth/default.nix        | 45 +++++++++++++++++++
 .../python-modules/msldap-bad/default.nix     |  6 +--
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  4 +-
 5 files changed, 51 insertions(+), 50 deletions(-)
 delete mode 100644 pkgs/development/python-modules/asyauth-bad/default.nix
 create mode 100644 pkgs/development/python-modules/badauth/default.nix

diff --git a/pkgs/development/python-modules/asyauth-bad/default.nix b/pkgs/development/python-modules/asyauth-bad/default.nix
deleted file mode 100644
index 88492effe879..000000000000
--- a/pkgs/development/python-modules/asyauth-bad/default.nix
+++ /dev/null
@@ -1,45 +0,0 @@
-{
-  lib,
-  asn1crypto,
-  asysocks,
-  buildPythonPackage,
-  fetchFromGitHub,
-  kerbad,
-  setuptools,
-  unicrypto,
-}:
-
-buildPythonPackage rec {
-  pname = "asyauth-bad";
-  version = "0.0.20";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "CravateRouge";
-    repo = "asyauth-bAD";
-    tag = version;
-    hash = "sha256-NX6bvOxA4Y5KRPCIsI+o0cB4dFOXlV89iH7YqNDdaXE=";
-  };
-
-  build-system = [ setuptools ];
-
-  dependencies = [
-    asn1crypto
-    asysocks
-    kerbad
-    unicrypto
-  ];
-
-  # Module doesn't have tests
-  doCheck = false;
-
-  pythonImportsCheck = [ "asyauth" ];
-
-  meta = {
-    description = "Unified authentication library";
-    homepage = "https://github.com/CravateRouge/asyauth-bAD";
-    changelog = "https://github.com/CravateRouge/asyauth-bAD/releases/tag/${src.tag}";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ fab ];
-  };
-}
diff --git a/pkgs/development/python-modules/badauth/default.nix b/pkgs/development/python-modules/badauth/default.nix
new file mode 100644
index 000000000000..953aa624fbec
--- /dev/null
+++ b/pkgs/development/python-modules/badauth/default.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  asn1crypto,
+  asysocks,
+  buildPythonPackage,
+  fetchFromGitHub,
+  kerbad,
+  setuptools,
+  unicrypto,
+}:
+
+buildPythonPackage rec {
+  pname = "badauth";
+  version = "0.0.20";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "CravateRouge";
+    repo = "badauth";
+    tag = version;
+    hash = "sha256-NX6bvOxA4Y5KRPCIsI+o0cB4dFOXlV89iH7YqNDdaXE=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    asn1crypto
+    asysocks
+    kerbad
+    unicrypto
+  ];
+
+  # Module doesn't have tests
+  doCheck = false;
+
+  pythonImportsCheck = [ "badauth" ];
+
+  meta = {
+    description = "Unified authentication library";
+    homepage = "https://github.com/CravateRouge/badauth";
+    changelog = "https://github.com/CravateRouge/badauth/releases/tag/${src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ fab ];
+  };
+}
diff --git a/pkgs/development/python-modules/msldap-bad/default.nix b/pkgs/development/python-modules/msldap-bad/default.nix
index a976d27fe487..8f790f4c46db 100644
--- a/pkgs/development/python-modules/msldap-bad/default.nix
+++ b/pkgs/development/python-modules/msldap-bad/default.nix
@@ -1,7 +1,7 @@
 {
   lib,
   asn1crypto,
-  asyauth-bad,
+  badauth,
   asysocks,
   buildPythonPackage,
   fetchFromGitHub,
@@ -30,7 +30,7 @@ buildPythonPackage rec {
   build-system = [ setuptools ];
 
   dependencies = [
-    asyauth-bad
+    badauth
     asn1crypto
     asysocks
     kerbad
@@ -50,7 +50,7 @@ buildPythonPackage rec {
   meta = {
     description = "LDAP library for auditing MS AD";
     homepage = "https://github.com/CravateRouge/msldap-bAD";
-    changelog = "https://github.com/CravateRouge/asyauth-bAD/releases/tag/${src.tag}";
+    changelog = "https://github.com/CravateRouge/msldap-bAD/releases/tag/${src.tag}";
     license = lib.licenses.mit;
     maintainers = [ ];
   };
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 0f5cea7eb838..26ba300d01f1 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -65,6 +65,7 @@ mapAliases {
   APScheduler = throw "'APScheduler' has been renamed to/replaced by 'apscheduler'"; # Converted to throw 2025-10-29
   argon2_cffi = throw "'argon2_cffi' has been renamed to/replaced by 'argon2-cffi'"; # Converted to throw 2025-10-29
   astropy-extension-helpers = extension-helpers; # Added 2025-10-15
+  asyauth-bad = throw "'asyauth-bad' has been renamed to/replaced by 'badauth'"; # added 2025-11-06
   async_generator = throw "'async_generator' has been renamed to/replaced by 'async-generator'"; # Converted to throw 2025-10-29
   async_stagger = throw "'async_stagger' has been renamed to/replaced by 'async-stagger'"; # Converted to throw 2025-10-29
   asyncio-nats-client = throw "'asyncio-nats-client' has been renamed to/replaced by 'nats-py'"; # Converted to throw 2025-10-29
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 9b9474a67328..921f4bff8b9a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1020,8 +1020,6 @@ self: super: with self; {
 
   asyauth = callPackage ../development/python-modules/asyauth { };
 
-  asyauth-bad = callPackage ../development/python-modules/asyauth-bad { };
-
   async-cache = callPackage ../development/python-modules/async-cache { };
 
   async-dns = callPackage ../development/python-modules/async-dns { };
@@ -1694,6 +1692,8 @@ self: super: with self; {
 
   bacpypes = callPackage ../development/python-modules/bacpypes { };
 
+  badauth = callPackage ../development/python-modules/badauth { };
+
   badsecrets = callPackage ../development/python-modules/badsecrets { };
 
   bagit = callPackage ../development/python-modules/bagit { };
