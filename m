From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/59] octavePackages.econometrics: migrate to by-name
Date: Fri, 10 Apr 2026 00:40:37 +0000
Message-ID: <508480.patch.2203c4c589b9@nixpkgs.nixlore.dev>
In-Reply-To: <508480@nixpkgs.nixlore.dev>
References: <508480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508480/commits/2203c4c589b9ff0a64d9e05a016d60d3d7ea526a
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/ec/econometrics/package.nix       | 29 +++++++++++++++++++
 .../octave-modules/econometrics/default.nix   | 29 -------------------
 pkgs/top-level/octave-packages.nix            |  2 --
 3 files changed, 29 insertions(+), 31 deletions(-)
 create mode 100644 pkgs/development/octave-modules/by-name/ec/econometrics/package.nix
 delete mode 100644 pkgs/development/octave-modules/econometrics/default.nix

diff --git a/pkgs/development/octave-modules/by-name/ec/econometrics/package.nix b/pkgs/development/octave-modules/by-name/ec/econometrics/package.nix
new file mode 100644
index 000000000000..012e9758d4bb
--- /dev/null
+++ b/pkgs/development/octave-modules/by-name/ec/econometrics/package.nix
@@ -0,0 +1,29 @@
+{
+  buildOctavePackage,
+  lib,
+  fetchurl,
+  optim,
+}:
+
+buildOctavePackage rec {
+  pname = "econometrics";
+  version = "1.1.2";
+
+  src = fetchurl {
+    url = "mirror://sourceforge/octave/${pname}-${version}.tar.gz";
+    sha256 = "1srx78k90ycla7yisa9h593n9l8br31lsdxlspra8sxiyq0sbk72";
+  };
+
+  requiredOctavePackages = [
+    optim
+  ];
+
+  meta = {
+    homepage = "https://gnu-octave.github.io/packages/econometrics/";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ ravenjoad ];
+    description = "Econometrics functions including MLE and GMM based techniques";
+    # Hasn't been updated since 2012, and fails to build with octave >= 10.1.0
+    broken = true;
+  };
+}
diff --git a/pkgs/development/octave-modules/econometrics/default.nix b/pkgs/development/octave-modules/econometrics/default.nix
deleted file mode 100644
index 012e9758d4bb..000000000000
--- a/pkgs/development/octave-modules/econometrics/default.nix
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
-  pname = "econometrics";
-  version = "1.1.2";
-
-  src = fetchurl {
-    url = "mirror://sourceforge/octave/${pname}-${version}.tar.gz";
-    sha256 = "1srx78k90ycla7yisa9h593n9l8br31lsdxlspra8sxiyq0sbk72";
-  };
-
-  requiredOctavePackages = [
-    optim
-  ];
-
-  meta = {
-    homepage = "https://gnu-octave.github.io/packages/econometrics/";
-    license = lib.licenses.gpl3Plus;
-    maintainers = with lib.maintainers; [ ravenjoad ];
-    description = "Econometrics functions including MLE and GMM based techniques";
-    # Hasn't been updated since 2012, and fails to build with octave >= 10.1.0
-    broken = true;
-  };
-}
diff --git a/pkgs/top-level/octave-packages.nix b/pkgs/top-level/octave-packages.nix
index 3c2479aa69a1..901fc6bff349 100644
--- a/pkgs/top-level/octave-packages.nix
+++ b/pkgs/top-level/octave-packages.nix
@@ -65,8 +65,6 @@ makeScope newScope (
         writeRequiredOctavePackagesHook
         ;
 
-      econometrics = callPackage ../development/octave-modules/econometrics { };
-
       fits = callPackage ../development/octave-modules/fits { };
 
       financial = callPackage ../development/octave-modules/financial { };
