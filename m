From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.lzstring: remove
Date: Sat, 22 Nov 2025 19:08:51 +0000
Message-ID: <464072.patch.ad4ea388a652@nixpkgs.nixlore.dev>
In-Reply-To: <464072@nixpkgs.nixlore.dev>
References: <464072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464072/commits/ad4ea388a652038fd61058065ade822751eedcef
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unmaintained upstream
---
 .../python-modules/lzstring/default.nix       | 26 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 --
 3 files changed, 1 insertion(+), 28 deletions(-)
 delete mode 100644 pkgs/development/python-modules/lzstring/default.nix

diff --git a/pkgs/development/python-modules/lzstring/default.nix b/pkgs/development/python-modules/lzstring/default.nix
deleted file mode 100644
index 99ae373d063b..000000000000
--- a/pkgs/development/python-modules/lzstring/default.nix
+++ /dev/null
@@ -1,26 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchPypi,
-  future,
-}:
-
-buildPythonPackage rec {
-  pname = "lzstring";
-  version = "1.0.4";
-  format = "setuptools";
-
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "18ly9pppy2yspxzw7k1b23wk77k7m44rz2g0271bqgqrk3jn3yhs";
-  };
-
-  propagatedBuildInputs = [ future ];
-
-  meta = {
-    description = "lz-string for python";
-    homepage = "https://github.com/gkovacs/lz-string-python";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ obadz ];
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index fcf56ad7af20..5998ddeb196a 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -248,6 +248,7 @@ mapAliases {
   logilab_common = throw "'logilab_common' has been renamed to/replaced by 'logilab-common'"; # Converted to throw 2025-10-29
   loo-py = throw "'loo-py' has been renamed to/replaced by 'loopy'"; # Converted to throw 2025-10-29
   lxml-stubs = throw "'lxml-stubs' has been removed as it was broken and unmaintained upstream. Consider using 'types-lxml' instead."; # Converted to throw 2025-11-07
+  lzstring = throw "'lzstring' has been removed as it was unmaintained upstream"; # Added 2025-11-22
   mac_alias = throw "'mac_alias' has been renamed to/replaced by 'mac-alias'"; # Converted to throw 2025-10-29
   macropy = throw "macropy has been removed as it was broken since 2020"; # added 2025-10-04
   Mako = throw "'Mako' has been renamed to/replaced by 'mako'"; # Converted to throw 2025-10-29
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index cfacc63e518b..12c0f2586e6a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8998,8 +8998,6 @@ self: super: with self; {
 
   lzfse = callPackage ../development/python-modules/lzfse { };
 
-  lzstring = callPackage ../development/python-modules/lzstring { };
-
   m2crypto = callPackage ../development/python-modules/m2crypto { };
 
   m2r = callPackage ../development/python-modules/m2r { };
