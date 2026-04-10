From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 37/59] octavePackages.mvn: migrate to by-name
Date: Fri, 10 Apr 2026 00:40:58 +0000
Message-ID: <508480.patch.44d1d3b7b072@nixpkgs.nixlore.dev>
In-Reply-To: <508480@nixpkgs.nixlore.dev>
References: <508480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508480/commits/44d1d3b7b072d52e931e06fb369070d7a90d451c
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../octave-modules/by-name/mv/mvn/package.nix | 22 +++++++++++++++++++
 .../octave-modules/mvn/default.nix            | 22 -------------------
 pkgs/top-level/octave-packages.nix            |  2 --
 3 files changed, 22 insertions(+), 24 deletions(-)
 create mode 100644 pkgs/development/octave-modules/by-name/mv/mvn/package.nix
 delete mode 100644 pkgs/development/octave-modules/mvn/default.nix

diff --git a/pkgs/development/octave-modules/by-name/mv/mvn/package.nix b/pkgs/development/octave-modules/by-name/mv/mvn/package.nix
new file mode 100644
index 000000000000..520beb42d77e
--- /dev/null
+++ b/pkgs/development/octave-modules/by-name/mv/mvn/package.nix
@@ -0,0 +1,22 @@
+{
+  buildOctavePackage,
+  lib,
+  fetchurl,
+}:
+
+buildOctavePackage rec {
+  pname = "mvn";
+  version = "1.1.0";
+
+  src = fetchurl {
+    url = "mirror://sourceforge/octave/${pname}-${version}.tar.gz";
+    sha256 = "00w69hxqnqdm3744z6p7gvzci44a3gy228x6bgq3xf5n3jwicnmg";
+  };
+
+  meta = {
+    homepage = "https://gnu-octave.github.io/packages/mvn/";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ ravenjoad ];
+    description = "Multivariate normal distribution clustering and utility functions";
+  };
+}
diff --git a/pkgs/development/octave-modules/mvn/default.nix b/pkgs/development/octave-modules/mvn/default.nix
deleted file mode 100644
index 520beb42d77e..000000000000
--- a/pkgs/development/octave-modules/mvn/default.nix
+++ /dev/null
@@ -1,22 +0,0 @@
-{
-  buildOctavePackage,
-  lib,
-  fetchurl,
-}:
-
-buildOctavePackage rec {
-  pname = "mvn";
-  version = "1.1.0";
-
-  src = fetchurl {
-    url = "mirror://sourceforge/octave/${pname}-${version}.tar.gz";
-    sha256 = "00w69hxqnqdm3744z6p7gvzci44a3gy228x6bgq3xf5n3jwicnmg";
-  };
-
-  meta = {
-    homepage = "https://gnu-octave.github.io/packages/mvn/";
-    license = lib.licenses.gpl3Plus;
-    maintainers = with lib.maintainers; [ ravenjoad ];
-    description = "Multivariate normal distribution clustering and utility functions";
-  };
-}
diff --git a/pkgs/top-level/octave-packages.nix b/pkgs/top-level/octave-packages.nix
index 6f4513f83cf3..4e57e357451b 100644
--- a/pkgs/top-level/octave-packages.nix
+++ b/pkgs/top-level/octave-packages.nix
@@ -69,8 +69,6 @@ makeScope newScope (
         inherit (pkgs) gsl;
       };
 
-      mvn = callPackage ../development/octave-modules/mvn { };
-
       nan = callPackage ../development/octave-modules/nan { };
 
       ncarray = callPackage ../development/octave-modules/ncarray { };
