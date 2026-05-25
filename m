From: "Gliczy" <129636582+Gliczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.fvs: drop
Date: Mon, 25 May 2026 21:48:43 +0000
Message-ID: <524212.patch.8a727e5615a3@nixpkgs.nixlore.dev>
In-Reply-To: <524212@nixpkgs.nixlore.dev>
References: <524212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524212/commits/8a727e5615a3a045bf698dd4a9c7262992f36e3b
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 450da259091ecfce1773277c69e96e75a67fbde7)
---
 .../python-modules/fvs/default.nix            | 34 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 --
 3 files changed, 1 insertion(+), 36 deletions(-)
 delete mode 100644 pkgs/development/python-modules/fvs/default.nix

diff --git a/pkgs/development/python-modules/fvs/default.nix b/pkgs/development/python-modules/fvs/default.nix
deleted file mode 100644
index 23ca56882968..000000000000
--- a/pkgs/development/python-modules/fvs/default.nix
+++ /dev/null
@@ -1,34 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchPypi,
-  orjson,
-}:
-
-buildPythonPackage rec {
-  pname = "fvs";
-  version = "0.3.4";
-  format = "setuptools";
-
-  src = fetchPypi {
-    inherit version;
-    pname = "FVS";
-    extension = "tar.gz";
-    hash = "sha256-yYd0HzdwbqB9kexJjBRRYmdsoWtZtcjCNRz0ZJVM5CI=";
-  };
-
-  propagatedBuildInputs = [ orjson ];
-
-  # no tests in src
-  doCheck = false;
-
-  pythonImportsCheck = [ "fvs" ];
-
-  meta = {
-    description = "File Versioning System with hash comparison and data storage to create unlinked states that can be deleted";
-    mainProgram = "fvs";
-    homepage = "https://github.com/mirkobrombin/FVS";
-    license = lib.licenses.mit;
-    maintainers = [ ];
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 360f50c1f049..1549a8e9118b 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -232,6 +232,7 @@ mapAliases {
   flufl_i18n = throw "'flufl_i18n' has been renamed to/replaced by 'flufl-i18n'"; # Converted to throw 2025-10-29
   flufl_lock = throw "'flufl_lock' has been renamed to/replaced by 'flufl-lock'"; # Converted to throw 2025-10-29
   FormEncode = throw "'FormEncode' has been renamed to/replaced by 'formencode'"; # Converted to throw 2025-10-29
+  fvs = throw "'fvs' has been removed due to being unused"; # Added 2026-05-23
   garminconnect-ha = throw "'garminconnect-ha' has been renamed to/replaced by 'garminconnect'"; # Converted to throw 2025-10-29
   GeoIP = throw "'GeoIP' has been renamed to/replaced by 'geoip'"; # Converted to throw 2025-10-29
   github3_py = throw "'github3_py' has been renamed to/replaced by 'github3-py'"; # Converted to throw 2025-10-29
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index ca7899aabadb..4c7ac5ca3316 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6082,8 +6082,6 @@ self: super: with self; {
 
   fvcore = callPackage ../development/python-modules/fvcore { };
 
-  fvs = callPackage ../development/python-modules/fvs { };
-
   fx2 = callPackage ../development/python-modules/fx2 { };
 
   fxrays = callPackage ../development/python-modules/fxrays { };
