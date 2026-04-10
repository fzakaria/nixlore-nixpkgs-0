From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/59] octavePackages.dataframe: migrate to by-name
Date: Fri, 10 Apr 2026 00:40:32 +0000
Message-ID: <508480.patch.4ddf048b7d14@nixpkgs.nixlore.dev>
In-Reply-To: <508480@nixpkgs.nixlore.dev>
References: <508480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508480/commits/4ddf048b7d146cc844c47b296d1ee7d998cbf724
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/da/dataframe/package.nix          | 22 +++++++++++++++++++
 .../octave-modules/dataframe/default.nix      | 22 -------------------
 pkgs/top-level/octave-packages.nix            |  2 --
 3 files changed, 22 insertions(+), 24 deletions(-)
 create mode 100644 pkgs/development/octave-modules/by-name/da/dataframe/package.nix
 delete mode 100644 pkgs/development/octave-modules/dataframe/default.nix

diff --git a/pkgs/development/octave-modules/by-name/da/dataframe/package.nix b/pkgs/development/octave-modules/by-name/da/dataframe/package.nix
new file mode 100644
index 000000000000..27481125335e
--- /dev/null
+++ b/pkgs/development/octave-modules/by-name/da/dataframe/package.nix
@@ -0,0 +1,22 @@
+{
+  buildOctavePackage,
+  lib,
+  fetchurl,
+}:
+
+buildOctavePackage rec {
+  pname = "dataframe";
+  version = "1.2.0";
+
+  src = fetchurl {
+    url = "mirror://sourceforge/octave/${pname}-${version}.tar.gz";
+    sha256 = "10ara084gkb7d5vxv9qv7zpj8b4mm5y06nccrdy3skw5nfbb4djx";
+  };
+
+  meta = {
+    homepage = "https://gnu-octave.github.io/packages/dataframe/";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ ravenjoad ];
+    description = "Data manipulation toolbox similar to R data.frame";
+  };
+}
diff --git a/pkgs/development/octave-modules/dataframe/default.nix b/pkgs/development/octave-modules/dataframe/default.nix
deleted file mode 100644
index 27481125335e..000000000000
--- a/pkgs/development/octave-modules/dataframe/default.nix
+++ /dev/null
@@ -1,22 +0,0 @@
-{
-  buildOctavePackage,
-  lib,
-  fetchurl,
-}:
-
-buildOctavePackage rec {
-  pname = "dataframe";
-  version = "1.2.0";
-
-  src = fetchurl {
-    url = "mirror://sourceforge/octave/${pname}-${version}.tar.gz";
-    sha256 = "10ara084gkb7d5vxv9qv7zpj8b4mm5y06nccrdy3skw5nfbb4djx";
-  };
-
-  meta = {
-    homepage = "https://gnu-octave.github.io/packages/dataframe/";
-    license = lib.licenses.gpl3Plus;
-    maintainers = with lib.maintainers; [ ravenjoad ];
-    description = "Data manipulation toolbox similar to R data.frame";
-  };
-}
diff --git a/pkgs/top-level/octave-packages.nix b/pkgs/top-level/octave-packages.nix
index 25580e4e6e81..5df6cc306bda 100644
--- a/pkgs/top-level/octave-packages.nix
+++ b/pkgs/top-level/octave-packages.nix
@@ -65,8 +65,6 @@ makeScope newScope (
         writeRequiredOctavePackagesHook
         ;
 
-      dataframe = callPackage ../development/octave-modules/dataframe { };
-
       datatypes = callPackage ../development/octave-modules/datatypes { };
 
       dicom = callPackage ../development/octave-modules/dicom { };
