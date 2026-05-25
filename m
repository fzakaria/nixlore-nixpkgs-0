From: "Jack Rosenberg" <mail@jackr.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.fuse: drop
Date: Mon, 25 May 2026 10:20:48 +0000
Message-ID: <523943.patch.33376ca0cdca@nixpkgs.nixlore.dev>
In-Reply-To: <523943@nixpkgs.nixlore.dev>
References: <523943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523943/commits/33376ca0cdca1bd9c9546862feed77b2c5accdb3
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/fuse-python/default.nix    | 45 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 -
 3 files changed, 1 insertion(+), 47 deletions(-)
 delete mode 100644 pkgs/development/python-modules/fuse-python/default.nix

diff --git a/pkgs/development/python-modules/fuse-python/default.nix b/pkgs/development/python-modules/fuse-python/default.nix
deleted file mode 100644
index 5e0d22ea6655..000000000000
--- a/pkgs/development/python-modules/fuse-python/default.nix
+++ /dev/null
@@ -1,45 +0,0 @@
-{
-  stdenv,
-  lib,
-  buildPythonPackage,
-  fetchPypi,
-  pkg-config,
-  setuptools,
-  fuse,
-}:
-
-buildPythonPackage rec {
-  pname = "fuse-python";
-  version = "1.0.9";
-  pyproject = true;
-
-  src = fetchPypi {
-    inherit version;
-    pname = "fuse_python";
-    hash = "sha256-ntWVd8NqshjXAKooOfAh8SwlKzVxhgV1crmOGbwqhYk=";
-  };
-
-  postPatch = ''
-    substituteInPlace setup.py \
-      --replace-fail 'pkg-config' "${stdenv.cc.targetPrefix}pkg-config"
-  '';
-
-  nativeBuildInputs = [ pkg-config ];
-
-  build-system = [ setuptools ];
-
-  buildInputs = [ fuse ];
-
-  # no tests implemented
-  doCheck = false;
-
-  pythonImportsCheck = [ "fuse" ];
-
-  meta = {
-    broken = stdenv.hostPlatform.isDarwin;
-    description = "Python bindings for FUSE";
-    homepage = "https://github.com/libfuse/python-fuse";
-    license = lib.licenses.lgpl21;
-    maintainers = with lib.maintainers; [ psyanticy ];
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 776c6203e2a1..4db88a702d5d 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -232,6 +232,7 @@ mapAliases {
   flufl_i18n = throw "'flufl_i18n' has been renamed to/replaced by 'flufl-i18n'"; # Converted to throw 2025-10-29
   flufl_lock = throw "'flufl_lock' has been renamed to/replaced by 'flufl-lock'"; # Converted to throw 2025-10-29
   FormEncode = throw "'FormEncode' has been renamed to/replaced by 'formencode'"; # Converted to throw 2025-10-29
+  fuse = throw "'fuse' has been removed as upsteam is unmaintained and depends on fuse2. Consider using 'mpyfuse' instead"; # Added 2026-05-25
   garminconnect-ha = throw "'garminconnect-ha' has been renamed to/replaced by 'garminconnect'"; # Converted to throw 2025-10-29
   GeoIP = throw "'GeoIP' has been renamed to/replaced by 'geoip'"; # Converted to throw 2025-10-29
   github3_py = throw "'github3_py' has been renamed to/replaced by 'github3-py'"; # Converted to throw 2025-10-29
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index ce801b6ce8ef..bc32943e0535 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6066,8 +6066,6 @@ self: super: with self; {
 
   furo = callPackage ../development/python-modules/furo { };
 
-  fuse = callPackage ../development/python-modules/fuse-python { inherit (pkgs) fuse; };
-
   fusepy = callPackage ../development/python-modules/fusepy { };
 
   future = callPackage ../development/python-modules/future { };
