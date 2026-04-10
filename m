From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/59] octavePackages.data-smoothing: migrate to by-name
Date: Fri, 10 Apr 2026 00:40:30 +0000
Message-ID: <508480.patch.bf61e0e64e06@nixpkgs.nixlore.dev>
In-Reply-To: <508480@nixpkgs.nixlore.dev>
References: <508480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508480/commits/bf61e0e64e067a3c6714b6bfff088c6faf7f3594
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/da/data-smoothing/package.nix     | 29 +++++++++++++++++++
 .../octave-modules/data-smoothing/default.nix | 29 -------------------
 pkgs/top-level/octave-packages.nix            |  2 --
 3 files changed, 29 insertions(+), 31 deletions(-)
 create mode 100644 pkgs/development/octave-modules/by-name/da/data-smoothing/package.nix
 delete mode 100644 pkgs/development/octave-modules/data-smoothing/default.nix

diff --git a/pkgs/development/octave-modules/by-name/da/data-smoothing/package.nix b/pkgs/development/octave-modules/by-name/da/data-smoothing/package.nix
new file mode 100644
index 000000000000..238dac46b15f
--- /dev/null
+++ b/pkgs/development/octave-modules/by-name/da/data-smoothing/package.nix
@@ -0,0 +1,29 @@
+{
+  buildOctavePackage,
+  lib,
+  fetchurl,
+  optim,
+}:
+
+buildOctavePackage rec {
+  pname = "data-smoothing";
+  version = "1.3.0";
+
+  src = fetchurl {
+    url = "mirror://sourceforge/octave/${pname}-${version}.tar.gz";
+    sha256 = "0q0vqdmp8ygyfhk296xbxcpsh5wvpa2kfgv4v0rys68nd2lxfaq1";
+  };
+
+  requiredOctavePackages = [
+    optim
+  ];
+
+  meta = {
+    homepage = "https://gnu-octave.github.io/packages/data-smoothing/";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ ravenjoad ];
+    description = "Algorithms for smoothing noisy data";
+    # Hasn't been updated since 2012, and fails to build with octave >= 10.1.0
+    broken = true;
+  };
+}
diff --git a/pkgs/development/octave-modules/data-smoothing/default.nix b/pkgs/development/octave-modules/data-smoothing/default.nix
deleted file mode 100644
index 238dac46b15f..000000000000
--- a/pkgs/development/octave-modules/data-smoothing/default.nix
+++ /dev/null
@@ -1,29 +0,0 @@
-{
-  buildOctavePackage,
-  lib,
-  fetchurl,
-  optim,
-}:
-
-buildOctavePackage rec {
-  pname = "data-smoothing";
-  version = "1.3.0";
-
-  src = fetchurl {
-    url = "mirror://sourceforge/octave/${pname}-${version}.tar.gz";
-    sha256 = "0q0vqdmp8ygyfhk296xbxcpsh5wvpa2kfgv4v0rys68nd2lxfaq1";
-  };
-
-  requiredOctavePackages = [
-    optim
-  ];
-
-  meta = {
-    homepage = "https://gnu-octave.github.io/packages/data-smoothing/";
-    license = lib.licenses.gpl3Plus;
-    maintainers = with lib.maintainers; [ ravenjoad ];
-    description = "Algorithms for smoothing noisy data";
-    # Hasn't been updated since 2012, and fails to build with octave >= 10.1.0
-    broken = true;
-  };
-}
diff --git a/pkgs/top-level/octave-packages.nix b/pkgs/top-level/octave-packages.nix
index e15cca801450..d3c19983d05e 100644
--- a/pkgs/top-level/octave-packages.nix
+++ b/pkgs/top-level/octave-packages.nix
@@ -65,8 +65,6 @@ makeScope newScope (
         writeRequiredOctavePackagesHook
         ;
 
-      data-smoothing = callPackage ../development/octave-modules/data-smoothing { };
-
       database = callPackage ../development/octave-modules/database { };
 
       dataframe = callPackage ../development/octave-modules/dataframe { };
