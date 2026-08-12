From: =?utf-8?q?Tom=C3=A1s_Rivera?= <tomas.riveral@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/10] python3Packages.dataclass-factory: renamed to python3Packages.adaptix
Date: Wed, 12 Aug 2026 10:06:52 +0000
Message-ID: <551811.patch.26eff4ba71cf@nixpkgs.nixlore.dev>
In-Reply-To: <551811@nixpkgs.nixlore.dev>
References: <551811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551811/commits/26eff4ba71cfd9ff8e3255ffa3dc8f0839bac92d
X-GitHub-Login: tomasriveral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/adaptix/default.nix        | 46 +++++++++++++++++++
 .../dataclass-factory/default.nix             | 46 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  4 +-
 4 files changed, 49 insertions(+), 48 deletions(-)
 create mode 100644 pkgs/development/python-modules/adaptix/default.nix
 delete mode 100644 pkgs/development/python-modules/dataclass-factory/default.nix

diff --git a/pkgs/development/python-modules/adaptix/default.nix b/pkgs/development/python-modules/adaptix/default.nix
new file mode 100644
index 000000000000..c9d8234df91c
--- /dev/null
+++ b/pkgs/development/python-modules/adaptix/default.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  pythonAtLeast,
+  nose2,
+  typing-extensions,
+}:
+
+buildPythonPackage rec {
+  pname = "adaptix";
+  version = "2.16";
+  format = "setuptools";
+
+  # upstream 2.x branch abandoned since 2022; v3 was renamed to adaptix
+  disabled = pythonAtLeast "3.14";
+
+  src = fetchFromGitHub {
+    owner = "reagento";
+    repo = "adaptix";
+    rev = version;
+    hash = "sha256-0BIWgyAV1hJzFX4xYFqswvQi5F1Ce+V9FKSmNYuJfZM=";
+  };
+
+  nativeCheckInputs = [ nose2 ];
+
+  checkInputs = [ typing-extensions ];
+
+  pythonImportsCheck = [ "adaptix" ];
+
+  checkPhase = ''
+    runHook preCheck
+
+    nose2 -v tests
+
+    runHook postCheck
+  '';
+
+  meta = {
+    description = "Modern way to convert python dataclasses or other objects to and from more common types like dicts or json-like structures";
+    homepage = "https://github.com/reagento/adaptix";
+    changelog = "https://github.com/reagento/adaptix/releases/tag/${src.rev}";
+    license = lib.licenses.asl20;
+    maintainers = [ ];
+  };
+}
diff --git a/pkgs/development/python-modules/dataclass-factory/default.nix b/pkgs/development/python-modules/dataclass-factory/default.nix
deleted file mode 100644
index 2a8b542ca99f..000000000000
--- a/pkgs/development/python-modules/dataclass-factory/default.nix
+++ /dev/null
@@ -1,46 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-  pythonAtLeast,
-  nose2,
-  typing-extensions,
-}:
-
-buildPythonPackage rec {
-  pname = "dataclass-factory";
-  version = "2.16";
-  format = "setuptools";
-
-  # upstream 2.x branch abandoned since 2022; v3 was renamed to adaptix
-  disabled = pythonAtLeast "3.14";
-
-  src = fetchFromGitHub {
-    owner = "reagento";
-    repo = "dataclass-factory";
-    rev = version;
-    hash = "sha256-0BIWgyAV1hJzFX4xYFqswvQi5F1Ce+V9FKSmNYuJfZM=";
-  };
-
-  nativeCheckInputs = [ nose2 ];
-
-  checkInputs = [ typing-extensions ];
-
-  pythonImportsCheck = [ "dataclass_factory" ];
-
-  checkPhase = ''
-    runHook preCheck
-
-    nose2 -v tests
-
-    runHook postCheck
-  '';
-
-  meta = {
-    description = "Modern way to convert python dataclasses or other objects to and from more common types like dicts or json-like structures";
-    homepage = "https://github.com/reagento/dataclass-factory";
-    changelog = "https://github.com/reagento/dataclass-factory/releases/tag/${src.rev}";
-    license = lib.licenses.asl20;
-    maintainers = [ ];
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index a7d68fe28622..7b42eef3ac0f 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -175,6 +175,7 @@ mapAliases {
   cx_oracle = throw "'cx_oracle' has been renamed to/replaced by 'cx-oracle'"; # Converted to throw 2025-10-29
   dalle-mini = throw "'dalle-mini' has been removed due to lack of upstream maintenance"; # added 2026-02-26
   dask-yarn = throw "'dask-yarn' has been removed due to lack of upstream maintenance"; # added 2026-07-06
+  dataclass-factory = warnAlias "'dataclass-factory' has been renamed to/replaced by 'adaptix'" adaptix; # added 2026-08-12
   dataclasses-serialization = throw "'dataclasses-serialization' has been removed due to lack of upstream maintenance."; # added 2026-07-14
   datashape = throw "'datashape' has been removed as it was unmaintained upstream"; # Added 2026-03-22
   datatable = throw "'datatable' has been removed due to lack of upstream maintenance"; # added 2026-02-02
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index c8ca848fe8da..77f7f1d37a14 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -75,6 +75,8 @@ self: super: with self; {
 
   adal = callPackage ../development/python-modules/adal { };
 
+  adaptix = callPackage ../development/python-modules/adaptix { };
+
   adax = callPackage ../development/python-modules/adax { };
 
   adax-local = callPackage ../development/python-modules/adax-local { };
@@ -4032,8 +4034,6 @@ self: super: with self; {
 
   dataclass-csv = callPackage ../development/python-modules/dataclass-csv { };
 
-  dataclass-factory = callPackage ../development/python-modules/dataclass-factory { };
-
   dataclass-wizard = callPackage ../development/python-modules/dataclass-wizard { };
 
   dataclasses-json = callPackage ../development/python-modules/dataclasses-json { };
