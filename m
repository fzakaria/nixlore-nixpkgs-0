From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.typesystem: drop
Date: Fri, 28 Nov 2025 04:40:40 +0000
Message-ID: <465825.patch.64fbd6b9d131@nixpkgs.nixlore.dev>
In-Reply-To: <465825@nixpkgs.nixlore.dev>
References: <465825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465825/commits/64fbd6b9d131aa2c6690401109d6c15c0480c956
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This package is broken [1], unmaintained in nixpkgs, and has been
archived upstream [2].

[1] https://hydra.nixos.org/build/314267007
[2] https://github.com/encode/typesystem

(cherry picked from commit 17db69bd0a3cc21324b56cadcbeb5a18654359af)
---
 .../python-modules/typesystem/default.nix     | 40 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 -
 3 files changed, 1 insertion(+), 42 deletions(-)
 delete mode 100644 pkgs/development/python-modules/typesystem/default.nix

diff --git a/pkgs/development/python-modules/typesystem/default.nix b/pkgs/development/python-modules/typesystem/default.nix
deleted file mode 100644
index cbb68b8e0330..000000000000
--- a/pkgs/development/python-modules/typesystem/default.nix
+++ /dev/null
@@ -1,40 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-  jinja2,
-  pytestCheckHook,
-  pythonOlder,
-  pyyaml,
-}:
-
-buildPythonPackage rec {
-  pname = "typesystem";
-  version = "0.4.1";
-  format = "setuptools";
-
-  disabled = pythonOlder "3.7";
-
-  src = fetchFromGitHub {
-    owner = "encode";
-    repo = "typesystem";
-    rev = version;
-    hash = "sha256-fjnheHWjIDbJY1iXCRKCpqTCwtUWK9YXbynRCZquQ7c=";
-  };
-
-  propagatedBuildInputs = [
-    jinja2
-    pyyaml
-  ];
-
-  nativeCheckInputs = [ pytestCheckHook ];
-
-  pythonImportsCheck = [ "typesystem" ];
-
-  meta = with lib; {
-    description = "Type system library for Python";
-    homepage = "https://github.com/encode/typesystem";
-    license = licenses.bsd3;
-    maintainers = [ ];
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 76d5079ab81b..c0cc27b3c927 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -477,6 +477,7 @@ mapAliases {
   tweedledum = throw "'tweedledum' has been removed due to lack of upstream maintenance."; # Added 2025-11-22
   typed-ast = throw "typed-ast was removed because it went end of life in July 2023"; # added 2025-05-24
   types-typed-ast = throw "types-typed-ast was removed because so was typed-ast"; # added 2025-05-24
+  typesystem = throw "'typesystem' has been removed as it was broken, unmaintained, and archived upstream"; # Added 2025-11-27
   uamqp = throw "'uamqp' has been removed because it is broken and unmaintained."; # added 2025-06-11
   ufoLib2 = throw "'ufoLib2' has been renamed to/replaced by 'ufolib2'"; # Converted to throw 2025-10-29
   unicode-slugify = throw "'unicode-slugify' has been removed becaues it was broken and unmaintained. Consider using 'python-slugify' instead."; # added 2025-10-05
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 24e5c4e35dbd..974fac443dad 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -19689,8 +19689,6 @@ self: super: with self; {
 
   typeshed-client = callPackage ../development/python-modules/typeshed-client { };
 
-  typesystem = callPackage ../development/python-modules/typesystem { };
-
   typical = callPackage ../development/python-modules/typical { };
 
   typing = null;
