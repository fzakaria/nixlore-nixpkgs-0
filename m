From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 063/100] python3Packages.avion: drop
Date: Sat, 04 Jul 2026 22:50:35 +0000
Message-ID: <538525.patch.0bf73bb576be@nixpkgs.nixlore.dev>
In-Reply-To: <538525@nixpkgs.nixlore.dev>
References: <538525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538525/commits/0bf73bb576be44370b5612f6104452812b6dbe1f
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/avion/default.nix          | 49 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 -
 3 files changed, 1 insertion(+), 51 deletions(-)
 delete mode 100644 pkgs/development/python-modules/avion/default.nix

diff --git a/pkgs/development/python-modules/avion/default.nix b/pkgs/development/python-modules/avion/default.nix
deleted file mode 100644
index 1135c20bd08e..000000000000
--- a/pkgs/development/python-modules/avion/default.nix
+++ /dev/null
@@ -1,49 +0,0 @@
-{
-  lib,
-  bluepy,
-  buildPythonPackage,
-  csrmesh,
-  fetchPypi,
-  pycryptodome,
-  requests,
-  setuptools,
-}:
-
-buildPythonPackage (finalAttrs: {
-  pname = "avion";
-  version = "0.10";
-  pyproject = true;
-
-  src = fetchPypi {
-    inherit (finalAttrs) pname version;
-    hash = "sha256-v/0NwFmxDZ9kEOx5qs5L9sKzOg/kto79syctg0Ah+30=";
-  };
-
-  postPatch = ''
-    # https://github.com/mjg59/python-avion/pull/16
-    substituteInPlace setup.py \
-      --replace "bluepy>==1.1.4" "bluepy>=1.1.4"
-  '';
-
-  build-system = [ setuptools ];
-
-  dependencies = [
-    bluepy
-    csrmesh
-    pycryptodome
-    requests
-  ];
-
-  # Module has no test
-  doCheck = false;
-
-  # bluepy/uuids.json is not found
-  # pythonImportsCheck = [ "avion" ];
-
-  meta = {
-    description = "Python API for controlling Avi-on Bluetooth dimmers";
-    homepage = "https://github.com/mjg59/python-avion";
-    license = with lib.licenses; [ gpl3Plus ];
-    maintainers = with lib.maintainers; [ fab ];
-  };
-})
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 294519faca6c..ccd8fae3ad31 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -106,6 +106,7 @@ mapAliases {
   audio-metadata = throw "'audio-metadata' has been removed as it's unmaintained since 2020"; # Added 2026-03-12
   autotrash = throw "'autotrash' has been renamed to/replaced by 'super.pkgs.autotrash'"; # Converted to throw 2025-10-29
   av_13 = throw "'av_13' has been renamed to/replaced by 'av'"; # Added 2026-02-01
+  avion = throw "'avion' has been removed since it depended on the unmaintained bluepy library"; # Added 2026-06-04
   avro3k = throw "'avro3k' was removed because it's unmaintained since 2014"; # added 2026-06-18
   awesome-slugify = throw "'awesome-slugify' has been removed as it was unmaintained upstream"; # Added 2026-06-14
   Babel = throw "'Babel' has been renamed to/replaced by 'babel'"; # Converted to throw 2025-10-29
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 91fbce963263..caae5e10ec99 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1397,8 +1397,6 @@ self: super: with self; {
 
   avidtools = callPackage ../development/python-modules/avidtools { };
 
-  avion = callPackage ../development/python-modules/avion { };
-
   avro = callPackage ../development/python-modules/avro { };
 
   avro-python3 = callPackage ../development/python-modules/avro-python3 { };
