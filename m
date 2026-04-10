From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 31/59] octavePackages.lssa: migrate to by-name
Date: Fri, 10 Apr 2026 00:40:52 +0000
Message-ID: <508480.patch.46cfc6093d20@nixpkgs.nixlore.dev>
In-Reply-To: <508480@nixpkgs.nixlore.dev>
References: <508480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508480/commits/46cfc6093d205e60015115f9bd3e72b2a3c5e781
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/ls/lssa/package.nix               | 28 +++++++++++++++++++
 .../octave-modules/lssa/default.nix           | 28 -------------------
 pkgs/top-level/octave-packages.nix            |  2 --
 3 files changed, 28 insertions(+), 30 deletions(-)
 create mode 100644 pkgs/development/octave-modules/by-name/ls/lssa/package.nix
 delete mode 100644 pkgs/development/octave-modules/lssa/default.nix

diff --git a/pkgs/development/octave-modules/by-name/ls/lssa/package.nix b/pkgs/development/octave-modules/by-name/ls/lssa/package.nix
new file mode 100644
index 000000000000..a9e8a2ec6e42
--- /dev/null
+++ b/pkgs/development/octave-modules/by-name/ls/lssa/package.nix
@@ -0,0 +1,28 @@
+{
+  buildOctavePackage,
+  lib,
+  fetchurl,
+}:
+
+buildOctavePackage rec {
+  pname = "lssa";
+  version = "0.1.4";
+
+  src = fetchurl {
+    url = "mirror://sourceforge/octave/${pname}-${version}.tar.gz";
+    sha256 = "10h9lzsi7pqh93i7y50b618g05fnbw9n0i505bz5kz4avfa990zh";
+  };
+
+  meta = {
+    homepage = "https://gnu-octave.github.io/packages/lssa/";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ ravenjoad ];
+    description = "Tools to compute spectral decompositions of irregularly-spaced time series";
+    longDescription = ''
+      A package implementing tools to compute spectral decompositions of
+      irregularly-spaced time series. Currently includes functions based off
+      the Lomb-Scargle periodogram and Adolf Mathias' implementation for R
+      and C.
+    '';
+  };
+}
diff --git a/pkgs/development/octave-modules/lssa/default.nix b/pkgs/development/octave-modules/lssa/default.nix
deleted file mode 100644
index a9e8a2ec6e42..000000000000
--- a/pkgs/development/octave-modules/lssa/default.nix
+++ /dev/null
@@ -1,28 +0,0 @@
-{
-  buildOctavePackage,
-  lib,
-  fetchurl,
-}:
-
-buildOctavePackage rec {
-  pname = "lssa";
-  version = "0.1.4";
-
-  src = fetchurl {
-    url = "mirror://sourceforge/octave/${pname}-${version}.tar.gz";
-    sha256 = "10h9lzsi7pqh93i7y50b618g05fnbw9n0i505bz5kz4avfa990zh";
-  };
-
-  meta = {
-    homepage = "https://gnu-octave.github.io/packages/lssa/";
-    license = lib.licenses.gpl3Plus;
-    maintainers = with lib.maintainers; [ ravenjoad ];
-    description = "Tools to compute spectral decompositions of irregularly-spaced time series";
-    longDescription = ''
-      A package implementing tools to compute spectral decompositions of
-      irregularly-spaced time series. Currently includes functions based off
-      the Lomb-Scargle periodogram and Adolf Mathias' implementation for R
-      and C.
-    '';
-  };
-}
diff --git a/pkgs/top-level/octave-packages.nix b/pkgs/top-level/octave-packages.nix
index dd89ea24a7a9..10fd8185273b 100644
--- a/pkgs/top-level/octave-packages.nix
+++ b/pkgs/top-level/octave-packages.nix
@@ -69,8 +69,6 @@ makeScope newScope (
         inherit (pkgs) gsl;
       };
 
-      lssa = callPackage ../development/octave-modules/lssa { };
-
       ltfat = callPackage ../development/octave-modules/ltfat {
         inherit (octave)
           fftw
