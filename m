From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/59] octavePackages.database: migrate to by-name
Date: Fri, 10 Apr 2026 00:40:31 +0000
Message-ID: <508480.patch.f2f6d3369c68@nixpkgs.nixlore.dev>
In-Reply-To: <508480@nixpkgs.nixlore.dev>
References: <508480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508480/commits/f2f6d3369c68f542fd407be25f3f55c3cbd3a5e5
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/da/database/c_verror.patch        | 11 +++++
 .../by-name/da/database/package.nix           | 40 +++++++++++++++++++
 .../octave-modules/database/c_verror.patch    | 11 -----
 .../octave-modules/database/default.nix       | 40 -------------------
 pkgs/top-level/octave-packages.nix            |  2 -
 5 files changed, 51 insertions(+), 53 deletions(-)
 create mode 100644 pkgs/development/octave-modules/by-name/da/database/c_verror.patch
 create mode 100644 pkgs/development/octave-modules/by-name/da/database/package.nix
 delete mode 100644 pkgs/development/octave-modules/database/c_verror.patch
 delete mode 100644 pkgs/development/octave-modules/database/default.nix

diff --git a/pkgs/development/octave-modules/by-name/da/database/c_verror.patch b/pkgs/development/octave-modules/by-name/da/database/c_verror.patch
new file mode 100644
index 000000000000..9726a29512eb
--- /dev/null
+++ b/pkgs/development/octave-modules/by-name/da/database/c_verror.patch
@@ -0,0 +1,11 @@
+--- a/src/error-helpers.h
++++ b/src/error-helpers.h
+@@ -64,7 +64,7 @@
+       } \
+     catch (OCTAVE__EXECUTION_EXCEPTION& e) \
+       { \
+-        verror (e, __VA_ARGS__); \
++        c_verror (e, __VA_ARGS__); \
+       }
+ #endif
+ 
diff --git a/pkgs/development/octave-modules/by-name/da/database/package.nix b/pkgs/development/octave-modules/by-name/da/database/package.nix
new file mode 100644
index 000000000000..e71d277532a7
--- /dev/null
+++ b/pkgs/development/octave-modules/by-name/da/database/package.nix
@@ -0,0 +1,40 @@
+{
+  buildOctavePackage,
+  lib,
+  fetchurl,
+  struct,
+  libpq,
+}:
+
+buildOctavePackage rec {
+  pname = "database";
+  version = "2.4.4";
+
+  src = fetchurl {
+    url = "mirror://sourceforge/octave/${pname}-${version}.tar.gz";
+    sha256 = "1c0n76adi0jw6bx62s04vjyda6kb6ca8lzz2vam43vdy10prcq9p";
+  };
+  patches = [
+    # Fix for octave 8.x
+    ./c_verror.patch
+  ];
+
+  propagatedBuildInputs = [
+    libpq
+  ];
+
+  nativeBuildInputs = [
+    libpq.pg_config
+  ];
+
+  requiredOctavePackages = [
+    struct
+  ];
+
+  meta = {
+    homepage = "https://gnu-octave.github.io/packages/database/";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ ravenjoad ];
+    description = "Interface to SQL databases, currently only postgresql using libpq";
+  };
+}
diff --git a/pkgs/development/octave-modules/database/c_verror.patch b/pkgs/development/octave-modules/database/c_verror.patch
deleted file mode 100644
index 9726a29512eb..000000000000
--- a/pkgs/development/octave-modules/database/c_verror.patch
+++ /dev/null
@@ -1,11 +0,0 @@
---- a/src/error-helpers.h
-+++ b/src/error-helpers.h
-@@ -64,7 +64,7 @@
-       } \
-     catch (OCTAVE__EXECUTION_EXCEPTION& e) \
-       { \
--        verror (e, __VA_ARGS__); \
-+        c_verror (e, __VA_ARGS__); \
-       }
- #endif
- 
diff --git a/pkgs/development/octave-modules/database/default.nix b/pkgs/development/octave-modules/database/default.nix
deleted file mode 100644
index e71d277532a7..000000000000
--- a/pkgs/development/octave-modules/database/default.nix
+++ /dev/null
@@ -1,40 +0,0 @@
-{
-  buildOctavePackage,
-  lib,
-  fetchurl,
-  struct,
-  libpq,
-}:
-
-buildOctavePackage rec {
-  pname = "database";
-  version = "2.4.4";
-
-  src = fetchurl {
-    url = "mirror://sourceforge/octave/${pname}-${version}.tar.gz";
-    sha256 = "1c0n76adi0jw6bx62s04vjyda6kb6ca8lzz2vam43vdy10prcq9p";
-  };
-  patches = [
-    # Fix for octave 8.x
-    ./c_verror.patch
-  ];
-
-  propagatedBuildInputs = [
-    libpq
-  ];
-
-  nativeBuildInputs = [
-    libpq.pg_config
-  ];
-
-  requiredOctavePackages = [
-    struct
-  ];
-
-  meta = {
-    homepage = "https://gnu-octave.github.io/packages/database/";
-    license = lib.licenses.gpl3Plus;
-    maintainers = with lib.maintainers; [ ravenjoad ];
-    description = "Interface to SQL databases, currently only postgresql using libpq";
-  };
-}
diff --git a/pkgs/top-level/octave-packages.nix b/pkgs/top-level/octave-packages.nix
index d3c19983d05e..25580e4e6e81 100644
--- a/pkgs/top-level/octave-packages.nix
+++ b/pkgs/top-level/octave-packages.nix
@@ -65,8 +65,6 @@ makeScope newScope (
         writeRequiredOctavePackagesHook
         ;
 
-      database = callPackage ../development/octave-modules/database { };
-
       dataframe = callPackage ../development/octave-modules/dataframe { };
 
       datatypes = callPackage ../development/octave-modules/datatypes { };
