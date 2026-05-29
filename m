From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.fuse: drop
Date: Fri, 29 May 2026 23:59:07 +0000
Message-ID: <525781.patch.c556057e315d@nixpkgs.nixlore.dev>
In-Reply-To: <525781@nixpkgs.nixlore.dev>
References: <525781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525781/commits/c556057e315ddb6ed79f08da09ce95ff21bb8b56
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No fuse3 support, so it's gotta go.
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
index 452c3206f8ed..6f95a3eb1cd4 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -290,6 +290,7 @@ mapAliases {
   flufl_i18n = throw "'flufl_i18n' has been renamed to/replaced by 'flufl-i18n'"; # Converted to throw 2025-10-29
   flufl_lock = throw "'flufl_lock' has been renamed to/replaced by 'flufl-lock'"; # Converted to throw 2025-10-29
   FormEncode = throw "'FormEncode' has been renamed to/replaced by 'formencode'"; # Converted to throw 2025-10-29
+  fuse = throw "'fuse-python' was removed, because it is stuck on the old, unmaintained fuse 2.x"; # Added 2026-05-30
   fvs = throw "'fvs' has been removed due to being unused"; # Added 2026-05-23
   garminconnect-ha = throw "'garminconnect-ha' has been renamed to/replaced by 'garminconnect'"; # Converted to throw 2025-10-29
   GeoIP = throw "'GeoIP' has been renamed to/replaced by 'geoip'"; # Converted to throw 2025-10-29
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 9acd77c6593a..eaaa17652b40 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6644,8 +6644,6 @@ self: super: with self; {
 
   furo = callPackage ../development/python-modules/furo { };
 
-  fuse = callPackage ../development/python-modules/fuse-python { inherit (pkgs) fuse; };
-
   fusepy = callPackage ../development/python-modules/fusepy { };
 
   future = callPackage ../development/python-modules/future { };
