From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.py-eth-sig-utils: drop
Date: Sat, 04 Oct 2025 04:08:38 +0000
Message-ID: <448432.patch.b57b9071170e@nixpkgs.nixlore.dev>
In-Reply-To: <448432@nixpkgs.nixlore.dev>
References: <448432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448432/commits/b57b9071170ed59b2bad5195d4e6b97ef65a30df
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Has been marked broken for at least a full release cycle.

Dropping per RFC 180.
---
 .../py-eth-sig-utils/default.nix              | 48 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 -
 3 files changed, 1 insertion(+), 50 deletions(-)
 delete mode 100644 pkgs/development/python-modules/py-eth-sig-utils/default.nix

diff --git a/pkgs/development/python-modules/py-eth-sig-utils/default.nix b/pkgs/development/python-modules/py-eth-sig-utils/default.nix
deleted file mode 100644
index bf95fb2da73f..000000000000
--- a/pkgs/development/python-modules/py-eth-sig-utils/default.nix
+++ /dev/null
@@ -1,48 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-  eth-abi,
-  py-ecc,
-  pycryptodome,
-  python,
-  rlp,
-}:
-
-buildPythonPackage rec {
-  pname = "py-eth-sig-utils";
-  version = "0.4.0";
-  format = "setuptools";
-
-  src = fetchFromGitHub {
-    owner = "rmeissner";
-    repo = "py-eth-sig-utils";
-    rev = "v${version}";
-    hash = "sha256-PNvEHH5w2ptntRGzqWrqlbIzJJsT60OXg/Dh5f6Wq9k=";
-  };
-
-  propagatedBuildInputs = [
-    eth-abi
-    py-ecc
-    pycryptodome
-    rlp
-  ];
-
-  # lots of: isinstance() arg 2 must be a type or tuple of types
-  doCheck = false;
-
-  checkPhase = ''
-    ${python.interpreter} -m unittest
-  '';
-
-  pythonImportsCheck = [ "py_eth_sig_utils" ];
-
-  meta = with lib; {
-    description = "Collection of functions to generate hashes for signing on Ethereum";
-    homepage = "https://github.com/rmeissner/py-eth-sig-utils";
-    license = licenses.mit;
-    maintainers = [ ];
-    # TODO: upstream is stale and doesn't not work with the new `eth-abi` package any more.
-    broken = true;
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index f17434b17512..f8636e9b50d6 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -556,6 +556,7 @@ mapAliases ({
   pwndbg = throw "'pwndbg' has been removed due to dependency version incompatibilities that are infeasible to maintain in nixpkgs. Use the downstream flake that pwndbg provides instead: https://github.com/pwndbg/pwndbg"; # Added 2025-02-09
   pxml = throw "pxml was removed, because it was disabled on all python version since 3.8 and last updated in 2020."; # added 2024-05-13
   py3to2 = throw "py3to2 is unmaintained and source is no longer available"; # added 2024-10-23
+  py-eth-sig-utils = throw "py-eth-sig-utils has been removed because it has been marked as broken since at least November 2024."; # Added 2025-10-04
   pypcap = throw "pypcap has been removed because it is broken and unmaintained upstream."; # added 2025-06-18
   pytedee-async = aiotedee; # added 2025-07-06
   pytricia = throw "pytricia has been removed, since it is unmaintained"; # added 2025-05-25
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 1dd003ebee66..1c2ff136dc9f 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12443,8 +12443,6 @@ self: super: with self; {
 
   py-ecc = callPackage ../development/python-modules/py-ecc { };
 
-  py-eth-sig-utils = callPackage ../development/python-modules/py-eth-sig-utils { };
-
   py-evm = callPackage ../development/python-modules/py-evm { };
 
   py-expression-eval = callPackage ../development/python-modules/py-expression-eval { };
