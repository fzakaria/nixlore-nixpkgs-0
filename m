From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python3Packages.pylev: drop
Date: Sat, 08 Aug 2026 16:28:41 +0000
Message-ID: <550529.patch.c077d752754c@nixpkgs.nixlore.dev>
In-Reply-To: <550529@nixpkgs.nixlore.dev>
References: <550529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550529/commits/c077d752754cd34ed1b40c1691289e37bfe3f2c9
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pylev/default.nix          | 32 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 --
 3 files changed, 1 insertion(+), 34 deletions(-)
 delete mode 100644 pkgs/development/python-modules/pylev/default.nix

diff --git a/pkgs/development/python-modules/pylev/default.nix b/pkgs/development/python-modules/pylev/default.nix
deleted file mode 100644
index de7a3fb6509e..000000000000
--- a/pkgs/development/python-modules/pylev/default.nix
+++ /dev/null
@@ -1,32 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-  python,
-}:
-
-buildPythonPackage rec {
-  pname = "pylev";
-  version = "1.4.0";
-  format = "setuptools";
-
-  src = fetchFromGitHub {
-    owner = "toastdriven";
-    repo = "pylev";
-    rev = "v${version}";
-    sha256 = "0fgxjdnvnvavnxmxxd0fl5jyr2f31g3a26bwyxcpy56mgpd095c1";
-  };
-
-  checkPhase = ''
-    ${python.interpreter} -m unittest tests
-  '';
-
-  pythonImportsCheck = [ "pylev" ];
-
-  meta = {
-    description = "Python Levenshtein implementation";
-    homepage = "https://github.com/toastdriven/pylev";
-    license = lib.licenses.bsd3;
-    maintainers = with lib.maintainers; [ jakewaksbaum ];
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 2032b3fd9bc2..f4a85494e22f 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -506,6 +506,7 @@ mapAliases {
   pyialarmxr = throw "'pyialarmxr' has been renamed to/replaced by 'pyialarmxr-homeassistant'"; # Converted to throw 2025-10-29
   PyICU = throw "'PyICU' has been renamed to/replaced by 'pyicu'"; # Converted to throw 2025-10-29
   PyLD = throw "'PyLD' has been renamed to/replaced by 'pyld'"; # Converted to throw 2025-10-29
+  pylev = throw "'pylev' has been removed from nixpkgs as it is unmaintained upstream. Please use levenshtein instead"; # Added 2026-08-08
   pyliblo = throw "pyliblo is unmaintained upstream and was removed from nixpkgs. Please use pyliblo3 instead"; # added 2025-06-23
   pylit = throw "'pylit' has been removed as it was broken and unmaintained upstream"; # Added 2025-11-29
   pymc3 = throw "'pymc3' has been renamed to/replaced by 'pymc'"; # Converted to throw 2025-10-29
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 1e817ec9f66f..3fad3799cb05 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -15001,8 +15001,6 @@ self: super: with self; {
 
   pylette = callPackage ../development/python-modules/pylette { };
 
-  pylev = callPackage ../development/python-modules/pylev { };
-
   pylgnetcast = callPackage ../development/python-modules/pylgnetcast { };
 
   pylibacl = callPackage ../development/python-modules/pylibacl { };
