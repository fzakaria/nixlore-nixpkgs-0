From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] j2cli: drop
Date: Sun, 24 May 2026 17:20:10 +0000
Message-ID: <523688.patch.02fb6bddc936@nixpkgs.nixlore.dev>
In-Reply-To: <523688@nixpkgs.nixlore.dev>
References: <523688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523688/commits/02fb6bddc936a9c92b8e93d0a08cd92aeb6b7b8f
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/j2cli/default.nix          | 43 -------------------
 pkgs/top-level/all-packages.nix               |  2 -
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 -
 4 files changed, 1 insertion(+), 47 deletions(-)
 delete mode 100644 pkgs/development/python-modules/j2cli/default.nix

diff --git a/pkgs/development/python-modules/j2cli/default.nix b/pkgs/development/python-modules/j2cli/default.nix
deleted file mode 100644
index 1971cf8a1b77..000000000000
--- a/pkgs/development/python-modules/j2cli/default.nix
+++ /dev/null
@@ -1,43 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchPypi,
-  jinja2,
-  pythonAtLeast,
-  pyyaml,
-  setuptools,
-}:
-
-buildPythonPackage rec {
-  pname = "j2cli";
-  version = "0.3.10";
-  format = "setuptools";
-  disabled = pythonAtLeast "3.12";
-
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "6f6f643b3fa5c0f72fbe9f07e246f8e138052b9f689e14c7c64d582c59709ae4";
-  };
-
-  doCheck = false; # tests aren't installed thus aren't found, so skip
-  propagatedBuildInputs = [
-    jinja2
-    pyyaml
-    setuptools
-  ];
-
-  meta = {
-    homepage = "https://github.com/kolypto/j2cli";
-    description = "Jinja2 Command-Line Tool";
-    mainProgram = "j2";
-    license = lib.licenses.bsd2;
-    longDescription = ''
-      J2Cli is a command-line tool for templating in shell-scripts,
-      leveraging the Jinja2 library.
-    '';
-    maintainers = with lib.maintainers; [
-      rushmorem
-      SuperSandro2000
-    ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4cce505519d7..5c8fc4f87156 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10333,8 +10333,6 @@ with pkgs;
 
   jack_autoconnect = jack-autoconnect;
 
-  j2cli = with python311Packages; toPythonApplication j2cli;
-
   j2lint = with python3Packages; toPythonApplication j2lint;
 
   kmonad = haskellPackages.kmonad.bin;
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index e139173982f4..82c94df5a66d 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -331,6 +331,7 @@ mapAliases {
   iotawattpy = ha-iotawattpy; # added 2025-07-06
   ipython_genutils = throw "'ipython_genutils' has been renamed to/replaced by 'ipython-genutils'"; # Converted to throw 2025-10-29
   itanium_demangler = throw "'itanium_demangler' has been renamed to/replaced by 'itanium-demangler'"; # Converted to throw 2025-10-29
+  j2cli = throw "'j2cli' has been removed as it is unmaintained upstream"; # Added 2026-05-24
   jaraco_classes = throw "'jaraco_classes' has been renamed to/replaced by 'jaraco-classes'"; # Converted to throw 2025-10-29
   jaraco_collections = throw "'jaraco_collections' has been renamed to/replaced by 'jaraco-collections'"; # Converted to throw 2025-10-29
   jaraco_functools = throw "'jaraco_functools' has been renamed to/replaced by 'jaraco-functools'"; # Converted to throw 2025-10-29
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index f26aea5146bf..f5ae817bd14f 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8678,8 +8678,6 @@ self: super: with self; {
 
   ixia = callPackage ../development/python-modules/ixia { };
 
-  j2cli = callPackage ../development/python-modules/j2cli { };
-
   j2lint = callPackage ../development/python-modules/j2lint { };
 
   jaconv = callPackage ../development/python-modules/jaconv { };
