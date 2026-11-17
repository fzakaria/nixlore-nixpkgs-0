From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 087/100] python3Packages.pycryptodome_3: init at 3.32.0
Date: Tue, 17 Nov 2026 09:43:26 +0000
Message-ID: <589427.patch.2a3f9a9d2379@nixpkgs.nixlore.dev>
In-Reply-To: <589427@nixpkgs.nixlore.dev>
References: <589427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589427/commits/2a3f9a9d2379607bac468dfde80df576d6e33711
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Last version that provide pycryptodomex.
---
 .../python-modules/pycryptodome/3.nix         | 46 +++++++++++++++++++
 .../python-modules/pycryptodomex/default.nix  |  4 +-
 pkgs/top-level/python-packages.nix            |  2 +
 3 files changed, 50 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/development/python-modules/pycryptodome/3.nix

diff --git a/pkgs/development/python-modules/pycryptodome/3.nix b/pkgs/development/python-modules/pycryptodome/3.nix
new file mode 100644
index 000000000000..d35207c1feee
--- /dev/null
+++ b/pkgs/development/python-modules/pycryptodome/3.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  buildPythonPackage,
+  callPackage,
+  fetchFromGitHub,
+  gmp,
+  setuptools,
+}:
+
+let
+  test-vectors = callPackage ./vectors.nix { };
+in
+buildPythonPackage rec {
+  pname = "pycryptodome";
+  version = "3.23.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "Legrandin";
+    repo = "pycryptodome";
+    tag = "v${version}";
+    hash = "sha256-x8QkRBwM/H/n7yHGjE8UfBhOzkGr0PBixe9g4EuZLUg=";
+  };
+
+  postPatch = ''
+    substituteInPlace lib/Crypto/Math/_IntegerGMP.py \
+      --replace-fail 'load_lib("gmp"' 'load_lib("${gmp}/lib/libgmp.so.10"'
+  '';
+
+  build-system = [ setuptools ];
+
+  nativeCheckInputs = [ test-vectors ];
+
+  pythonImportsCheck = [ "Crypto" ];
+
+  meta = {
+    description = "Self-contained cryptographic library";
+    homepage = "https://github.com/Legrandin/pycryptodome";
+    changelog = "https://github.com/Legrandin/pycryptodome/blob/${src.tag}/Changelog.rst";
+    license = with lib.licenses; [
+      bsd2 # and
+      asl20
+    ];
+    maintainers = with lib.maintainers; [ fab ];
+  };
+}
diff --git a/pkgs/development/python-modules/pycryptodomex/default.nix b/pkgs/development/python-modules/pycryptodomex/default.nix
index 56b09bdda832..322fd1d65ec3 100644
--- a/pkgs/development/python-modules/pycryptodomex/default.nix
+++ b/pkgs/development/python-modules/pycryptodomex/default.nix
@@ -1,6 +1,6 @@
-{ pycryptodome }:
+{ pycryptodome_3 }:
 
-(pycryptodome.overrideAttrs (oldAttrs: {
+(pycryptodome_3.overrideAttrs (oldAttrs: {
   pname = "pycryptodomex";
 
   postPatch = ''
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 6f03f47b65cd..f050abcf2998 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -14913,6 +14913,8 @@ self: super: with self; {
 
   pycryptodome = callPackage ../development/python-modules/pycryptodome { };
 
+  pycryptodome_3 = callPackage ../development/python-modules/pycryptodome/3.nix { };
+
   pycryptodomex = callPackage ../development/python-modules/pycryptodomex { };
 
   pycsdr = callPackage ../development/python-modules/pycsdr { };
