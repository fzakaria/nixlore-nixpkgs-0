From: "magicquark" <198001825+magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.monero: drop
Date: Tue, 03 Nov 2026 02:07:04 +0000
Message-ID: <582516.patch.e416997ff3a3@nixpkgs.nixlore.dev>
In-Reply-To: <582516@nixpkgs.nixlore.dev>
References: <582516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582516/commits/e416997ff3a37fcff7afa88bb6d25cdf988722c0
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The [upstream repository](https://github.com/monero-ecosystem/monero-python) was
archived on 9 March 2024.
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
index f64c553ae8b9..465c6da761ca 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -438,6 +438,7 @@ mapAliases {
   mne-python = throw "'mne-python' has been renamed to/replaced by 'mne'"; # Converted to throw 2025-10-29
   modeled = throw "'modeled' has been removed because it is unmaintained"; # Added 2026-01-19
   monarchmoney = throw "'monarchmoney' has been renamed to/replaced by 'monarchmoneycommunity'"; # Added 2026-03-05
+  monero = throw "'monero' has been removed due to being archived upstream"; # added 2026-11-03
   monkeytype = throw "'monkeytype' has been removed as it was unmaintained upstream"; # Added 2026-04-19
   more-properties = throw "'more-properties' has been removed to due lack of upstream maintenance"; # Added 2026-07-14
   moretools = throw "'moretools' has been removed because it is unmaintained"; # Added 2026-01-19
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 07a7b59c5075..fda8e9a5bf64 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -11281,8 +11281,6 @@ self: super: with self; {
 
   monarchmoneycommunity = callPackage ../development/python-modules/monarchmoneycommunity { };
 
-  monero = callPackage ../development/python-modules/monero { };
-
   mongodict = callPackage ../development/python-modules/mongodict { };
 
   mongoengine = callPackage ../development/python-modules/mongoengine { };
