From: "structix" <janek@schoff.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.datashaper: remove
Date: Wed, 11 Nov 2026 18:38:16 +0000
Message-ID: <586848.patch.0357d0e49264@nixpkgs.nixlore.dev>
In-Reply-To: <586848@nixpkgs.nixlore.dev>
References: <586848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586848/commits/0357d0e49264c2227902aee613ae93f9ce53a723
X-GitHub-Login: STRUCTiX
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/datashaper/default.nix     | 46 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 -
 3 files changed, 1 insertion(+), 48 deletions(-)
 delete mode 100644 pkgs/development/python-modules/datashaper/default.nix

diff --git a/pkgs/development/python-modules/datashaper/default.nix b/pkgs/development/python-modules/datashaper/default.nix
deleted file mode 100644
index d24417b0382b..000000000000
--- a/pkgs/development/python-modules/datashaper/default.nix
+++ /dev/null
@@ -1,46 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchPypi,
-  poetry-core,
-  dacite,
-  diskcache,
-  jsonschema,
-  pandas,
-  pyarrow,
-}:
-
-buildPythonPackage rec {
-  pname = "datashaper";
-  version = "0.0.49";
-  pyproject = true;
-
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-Bb+6WWRHSmK91SWew/oBc9AeNlIItqSv9OoOYwlqdTM=";
-  };
-
-  build-system = [ poetry-core ];
-
-  pythonRelaxDeps = [ "pyarrow" ];
-
-  dependencies = [
-    dacite
-    diskcache
-    jsonschema
-    pandas
-    pyarrow
-  ];
-
-  pythonImportsCheck = [ "datashaper" ];
-
-  # pypi tarball has no tests
-  doCheck = false;
-
-  meta = {
-    description = "Collection of utilities for doing lightweight data wrangling";
-    homepage = "https://github.com/microsoft/datashaper/tree/main/python/datashaper";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ natsukium ];
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 62d18e654f87..14d3a5b0b9b3 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -187,6 +187,7 @@ mapAliases {
   dataclasses-serialization = throw "'dataclasses-serialization' has been removed due to lack of upstream maintenance."; # added 2026-07-14
   dataprep-ml = throw "'dataprep-ml' has been removed due to lack of upstream maintenance."; # added 2026-11-02
   datashape = throw "'datashape' has been removed as it was unmaintained upstream"; # Added 2026-03-22
+  datashaper = throw "'datashaper' has been removed due to being archived upstream and incompatible with pandas 3"; # added 2026-11-11
   datatable = throw "'datatable' has been removed due to lack of upstream maintenance"; # added 2026-02-02
   datauri = warnAlias "'datauri' has been renamed to by 'python-datauri'" python-datauri; # Added 2026-07-28
   dateutil = throw "'dateutil' has been renamed to/replaced by 'python-dateutil'"; # Converted to throw 2025-10-29
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 7be755c05e25..0f1885aa69e4 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4178,8 +4178,6 @@ self: super: with self; {
 
   datashader = callPackage ../development/python-modules/datashader { };
 
-  datashaper = callPackage ../development/python-modules/datashaper { };
-
   datasketch = callPackage ../development/python-modules/datasketch { };
 
   datastar-py = callPackage ../development/python-modules/datastar-py { };
