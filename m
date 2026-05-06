From: "Leona Maroni" <dev@leona.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] python3Packages.python-mbedtls: drop
Date: Wed, 06 May 2026 20:19:17 +0000
Message-ID: <517426.patch.a0cd7b06eac7@nixpkgs.nixlore.dev>
In-Reply-To: <517426@nixpkgs.nixlore.dev>
References: <517426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517426/commits/a0cd7b06eac75174f14fad12d916737a90bd7410
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

EOL and used EOL mbedtls_2
---
 .../python-modules/python-mbedtls/default.nix | 49 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 -
 3 files changed, 1 insertion(+), 51 deletions(-)
 delete mode 100644 pkgs/development/python-modules/python-mbedtls/default.nix

diff --git a/pkgs/development/python-modules/python-mbedtls/default.nix b/pkgs/development/python-modules/python-mbedtls/default.nix
deleted file mode 100644
index 20bfc02d6bde..000000000000
--- a/pkgs/development/python-modules/python-mbedtls/default.nix
+++ /dev/null
@@ -1,49 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-  certifi,
-  cython,
-  mbedtls_2,
-  pytestCheckHook,
-  setuptools,
-  typing-extensions,
-}:
-
-buildPythonPackage rec {
-  pname = "python-mbedtls";
-  version = "2.10.1";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "Synss";
-    repo = "python-mbedtls";
-    rev = version;
-    hash = "sha256-eKKb12G/0QAcwtv5Yk/92QXhMipeKOfKR1JEaNHDIlg=";
-  };
-
-  build-system = [
-    cython
-    setuptools
-  ];
-
-  buildInputs = [ mbedtls_2 ];
-
-  dependencies = [
-    certifi
-    typing-extensions
-  ];
-
-  __darwinAllowLocalNetworking = true;
-
-  nativeCheckInputs = [ pytestCheckHook ];
-
-  pythonImportsCheck = [ "mbedtls" ];
-
-  meta = {
-    description = "Cryptographic library with an mbed TLS back end";
-    homepage = "https://github.com/Synss/python-mbedtls";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ SuperSandro2000 ];
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 6e18b1443885..d43fa6b041d1 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -477,6 +477,7 @@ mapAliases {
   python-jsonrpc-server = throw "python-jsonrpc-server has been removed because it was no longer used by anything"; # added 2025-11-11
   python-Levenshtein = throw "'python-Levenshtein' has been renamed to/replaced by 'levenshtein'"; # Converted to throw 2025-10-29
   python-lz4 = throw "'python-lz4' has been renamed to/replaced by 'lz4'"; # Converted to throw 2025-10-29
+  python-mbedtls = throw "'python-mbedtls' has been removed as it is unmaintained";
   python-qt = throw "python-qt has been removed, because hard to maintain and not required by anything"; # Added 2025-01-14
   python-simple-hipchat = throw "'python-simple-hipchat' has been removed because it was broken and unmaintained"; # added 2025-08-26
   python-subunit = throw "'python-subunit' has been renamed to/replaced by 'subunit'"; # Converted to throw 2025-10-29
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index ca460d0fe62c..a8654a7cf3cf 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -15875,8 +15875,6 @@ self: super: with self; {
 
   python-matter-server = callPackage ../development/python-modules/python-matter-server { };
 
-  python-mbedtls = callPackage ../development/python-modules/python-mbedtls { };
-
   python-melcloud = callPackage ../development/python-modules/python-melcloud { };
 
   python-memcached = callPackage ../development/python-modules/python-memcached {
