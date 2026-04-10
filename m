From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 44/59] octavePackages.optics: migrate to by-name
Date: Fri, 10 Apr 2026 00:41:05 +0000
Message-ID: <508480.patch.97a850029aa1@nixpkgs.nixlore.dev>
In-Reply-To: <508480@nixpkgs.nixlore.dev>
References: <508480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508480/commits/97a850029aa1acc4ae0eb14f98a57c39257857f1
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/op/optics/package.nix             | 22 +++++++++++++++++++
 .../octave-modules/optics/default.nix         | 22 -------------------
 pkgs/top-level/octave-packages.nix            |  2 --
 3 files changed, 22 insertions(+), 24 deletions(-)
 create mode 100644 pkgs/development/octave-modules/by-name/op/optics/package.nix
 delete mode 100644 pkgs/development/octave-modules/optics/default.nix

diff --git a/pkgs/development/octave-modules/by-name/op/optics/package.nix b/pkgs/development/octave-modules/by-name/op/optics/package.nix
new file mode 100644
index 000000000000..eb503213358a
--- /dev/null
+++ b/pkgs/development/octave-modules/by-name/op/optics/package.nix
@@ -0,0 +1,22 @@
+{
+  buildOctavePackage,
+  lib,
+  fetchurl,
+}:
+
+buildOctavePackage rec {
+  pname = "optics";
+  version = "0.1.4";
+
+  src = fetchurl {
+    url = "mirror://sourceforge/octave/${pname}-${version}.tar.gz";
+    sha256 = "1d9z82241a1zmr8m1vgw10pyk81vn0q4dcyx7d05pigfn5gykrgc";
+  };
+
+  meta = {
+    homepage = "https://gnu-octave.github.io/packages/optics/";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ ravenjoad ];
+    description = "Functions covering various aspects of optics";
+  };
+}
diff --git a/pkgs/development/octave-modules/optics/default.nix b/pkgs/development/octave-modules/optics/default.nix
deleted file mode 100644
index eb503213358a..000000000000
--- a/pkgs/development/octave-modules/optics/default.nix
+++ /dev/null
@@ -1,22 +0,0 @@
-{
-  buildOctavePackage,
-  lib,
-  fetchurl,
-}:
-
-buildOctavePackage rec {
-  pname = "optics";
-  version = "0.1.4";
-
-  src = fetchurl {
-    url = "mirror://sourceforge/octave/${pname}-${version}.tar.gz";
-    sha256 = "1d9z82241a1zmr8m1vgw10pyk81vn0q4dcyx7d05pigfn5gykrgc";
-  };
-
-  meta = {
-    homepage = "https://gnu-octave.github.io/packages/optics/";
-    license = lib.licenses.gpl3Plus;
-    maintainers = with lib.maintainers; [ ravenjoad ];
-    description = "Functions covering various aspects of optics";
-  };
-}
diff --git a/pkgs/top-level/octave-packages.nix b/pkgs/top-level/octave-packages.nix
index 8d7cb0fc5a2c..7d39d2c36846 100644
--- a/pkgs/top-level/octave-packages.nix
+++ b/pkgs/top-level/octave-packages.nix
@@ -73,8 +73,6 @@ makeScope newScope (
         inherit (pkgs) netcdf;
       };
 
-      optics = callPackage ../development/octave-modules/optics { };
-
       optim = callPackage ../development/octave-modules/optim { };
 
       optiminterp = callPackage ../development/octave-modules/optiminterp { };
