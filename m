From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.matlink-gpapi: drop
Date: Sat, 08 Nov 2025 12:14:52 +0000
Message-ID: <459733.patch.d70fa33278d4@nixpkgs.nixlore.dev>
In-Reply-To: <459733@nixpkgs.nixlore.dev>
References: <459733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459733/commits/d70fa33278d4c848e7c05f8f2bdda9a9732d236f
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/matlink-gpapi/default.nix  | 40 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 -
 3 files changed, 1 insertion(+), 42 deletions(-)
 delete mode 100644 pkgs/development/python-modules/matlink-gpapi/default.nix

diff --git a/pkgs/development/python-modules/matlink-gpapi/default.nix b/pkgs/development/python-modules/matlink-gpapi/default.nix
deleted file mode 100644
index 3df24acd72a4..000000000000
--- a/pkgs/development/python-modules/matlink-gpapi/default.nix
+++ /dev/null
@@ -1,40 +0,0 @@
-{
-  buildPythonPackage,
-  cryptography,
-  fetchPypi,
-  lib,
-  protobuf,
-  pycryptodome,
-  requests,
-}:
-
-buildPythonPackage rec {
-  version = "0.4.4.5";
-  format = "setuptools";
-  pname = "matlink-gpapi";
-
-  src = fetchPypi {
-    inherit version pname;
-    sha256 = "0s45yb2xiq3pc1fh4bygfgly0fsjk5fkc4wckbckn3ddl7v7vz8c";
-  };
-
-  # package doesn't contain unit tests
-  # scripts in ./test require networking
-  doCheck = false;
-
-  pythonImportsCheck = [ "gpapi.googleplay" ];
-
-  propagatedBuildInputs = [
-    cryptography
-    protobuf
-    pycryptodome
-    requests
-  ];
-
-  meta = with lib; {
-    homepage = "https://github.com/NoMore201/googleplay-api";
-    license = licenses.gpl3Only;
-    description = "Google Play Unofficial Python API";
-    maintainers = with maintainers; [ schnusch ];
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 28174c5f29ed..6a5f33f02284 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -250,6 +250,7 @@ mapAliases {
   Mako = throw "'Mako' has been renamed to/replaced by 'mako'"; # Converted to throw 2025-10-29
   Markups = throw "'Markups' has been renamed to/replaced by 'markups'"; # Converted to throw 2025-10-29
   mathlibtools = throw "mathlibtools has been removed because the upstream repository was archived in 2023"; # added 2025-07-09
+  matlink-gpapi = throw "'matlink-gpapi' has been removed as it was broken and unmaintained"; # Added 2025-11-09
   MDP = throw "'MDP' has been renamed to/replaced by 'mdp'"; # Converted to throw 2025-10-29
   MechanicalSoup = throw "'MechanicalSoup' has been renamed to/replaced by 'mechanicalsoup'"; # Converted to throw 2025-10-29
   memcached = throw "'memcached' has been renamed to/replaced by 'python-memcached'"; # Converted to throw 2025-10-29
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 5cf93bd4c6cf..7445001618c7 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9145,8 +9145,6 @@ self: super: with self; {
 
   mathutils = callPackage ../development/python-modules/mathutils { };
 
-  matlink-gpapi = callPackage ../development/python-modules/matlink-gpapi { };
-
   matplotlib = callPackage ../development/python-modules/matplotlib {
     stdenv = if stdenv.hostPlatform.isDarwin then pkgs.clangStdenv else pkgs.stdenv;
   };
