From: "magicquark" <198001825+magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.monero: drop
Date: Sun, 01 Nov 2026 18:03:11 +0000
Message-ID: <581859.patch.eccd0cd58deb@nixpkgs.nixlore.dev>
In-Reply-To: <581859@nixpkgs.nixlore.dev>
References: <581859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581859/commits/eccd0cd58deb555c0b3c6455a658bbf5aeb78191
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The [upstream repository](https://github.com/monero-ecosystem/monero-python) was
archived on 9 March 2024.

The package is not used in Nixpkgs.
---
 .../python-modules/monero/default.nix         | 54 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 -
 3 files changed, 1 insertion(+), 56 deletions(-)
 delete mode 100644 pkgs/development/python-modules/monero/default.nix

diff --git a/pkgs/development/python-modules/monero/default.nix b/pkgs/development/python-modules/monero/default.nix
deleted file mode 100644
index 6753a6bad419..000000000000
--- a/pkgs/development/python-modules/monero/default.nix
+++ /dev/null
@@ -1,54 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-  pycryptodomex,
-  pysocks,
-  pynacl,
-  requests,
-  six,
-  varint,
-  pytestCheckHook,
-  pytest-cov-stub,
-  responses,
-}:
-
-buildPythonPackage rec {
-  pname = "monero";
-  version = "1.1.1";
-  format = "setuptools";
-
-  src = fetchFromGitHub {
-    owner = "monero-ecosystem";
-    repo = "monero-python";
-    rev = "v${version}";
-    hash = "sha256-WIF3pFBOLgozYTrQHLzIRgSlT3dTZTe+7sF/dVjVdTo=";
-  };
-
-  pythonRelaxDeps = [ "pynacl" ];
-  pythonRemoveDeps = [ "ipaddress" ];
-
-  pythonImportsCheck = [ "monero" ];
-
-  propagatedBuildInputs = [
-    pycryptodomex
-    pynacl
-    pysocks
-    requests
-    six
-    varint
-  ];
-
-  nativeCheckInputs = [
-    pytestCheckHook
-    pytest-cov-stub
-    responses
-  ];
-
-  meta = {
-    description = "Comprehensive Python module for handling Monero";
-    homepage = "https://github.com/monero-ecosystem/monero-python";
-    license = lib.licenses.bsd3;
-    maintainers = with lib.maintainers; [ prusnak ];
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index a6724a4add2f..48351029e79d 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -436,6 +436,7 @@ mapAliases {
   mne-python = throw "'mne-python' has been renamed to/replaced by 'mne'"; # Converted to throw 2025-10-29
   modeled = throw "'modeled' has been removed because it is unmaintained"; # Added 2026-01-19
   monarchmoney = throw "'monarchmoney' has been renamed to/replaced by 'monarchmoneycommunity'"; # Added 2026-03-05
+  monero = throw "'monero' has been removed due to being archived upstream and unused"; # added 2026-11-01
   monkeytype = throw "'monkeytype' has been removed as it was unmaintained upstream"; # Added 2026-04-19
   more-properties = throw "'more-properties' has been removed to due lack of upstream maintenance"; # Added 2026-07-14
   moretools = throw "'moretools' has been removed because it is unmaintained"; # Added 2026-01-19
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 5c5353b3f346..153533e4b788 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -11273,8 +11273,6 @@ self: super: with self; {
 
   monarchmoneycommunity = callPackage ../development/python-modules/monarchmoneycommunity { };
 
-  monero = callPackage ../development/python-modules/monero { };
-
   mongodict = callPackage ../development/python-modules/mongodict { };
 
   mongoengine = callPackage ../development/python-modules/mongoengine { };
