From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/59] octavePackages.communications: migrate to by-name
Date: Fri, 10 Apr 2026 00:40:28 +0000
Message-ID: <508480.patch.359a690d943a@nixpkgs.nixlore.dev>
In-Reply-To: <508480@nixpkgs.nixlore.dev>
References: <508480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508480/commits/359a690d943a54c19453fa921c902217031fe0fb
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/co/communications/package.nix     | 32 +++++++++++++++++++
 .../octave-modules/communications/default.nix | 32 -------------------
 pkgs/top-level/octave-packages.nix            |  2 --
 3 files changed, 32 insertions(+), 34 deletions(-)
 create mode 100644 pkgs/development/octave-modules/by-name/co/communications/package.nix
 delete mode 100644 pkgs/development/octave-modules/communications/default.nix

diff --git a/pkgs/development/octave-modules/by-name/co/communications/package.nix b/pkgs/development/octave-modules/by-name/co/communications/package.nix
new file mode 100644
index 000000000000..0083b2b12296
--- /dev/null
+++ b/pkgs/development/octave-modules/by-name/co/communications/package.nix
@@ -0,0 +1,32 @@
+{
+  buildOctavePackage,
+  lib,
+  fetchurl,
+  signal,
+  hdf5,
+}:
+
+buildOctavePackage rec {
+  pname = "communications";
+  version = "1.2.7";
+
+  src = fetchurl {
+    url = "mirror://sourceforge/octave/${pname}-${version}.tar.gz";
+    sha256 = "sha256-UXaoV45mdmA7n2cB8J3S+/8Nt7uhokyv2MVBm+FK5lw=";
+  };
+
+  buildInputs = [
+    hdf5
+  ];
+
+  requiredOctavePackages = [
+    signal
+  ];
+
+  meta = {
+    homepage = "https://gnu-octave.github.io/packages/communications/";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ ravenjoad ];
+    description = "Digital Communications, Error Correcting Codes (Channel Code), Source Code functions, Modulation and Galois Fields";
+  };
+}
diff --git a/pkgs/development/octave-modules/communications/default.nix b/pkgs/development/octave-modules/communications/default.nix
deleted file mode 100644
index 0083b2b12296..000000000000
--- a/pkgs/development/octave-modules/communications/default.nix
+++ /dev/null
@@ -1,32 +0,0 @@
-{
-  buildOctavePackage,
-  lib,
-  fetchurl,
-  signal,
-  hdf5,
-}:
-
-buildOctavePackage rec {
-  pname = "communications";
-  version = "1.2.7";
-
-  src = fetchurl {
-    url = "mirror://sourceforge/octave/${pname}-${version}.tar.gz";
-    sha256 = "sha256-UXaoV45mdmA7n2cB8J3S+/8Nt7uhokyv2MVBm+FK5lw=";
-  };
-
-  buildInputs = [
-    hdf5
-  ];
-
-  requiredOctavePackages = [
-    signal
-  ];
-
-  meta = {
-    homepage = "https://gnu-octave.github.io/packages/communications/";
-    license = lib.licenses.gpl3Plus;
-    maintainers = with lib.maintainers; [ ravenjoad ];
-    description = "Digital Communications, Error Correcting Codes (Channel Code), Source Code functions, Modulation and Galois Fields";
-  };
-}
diff --git a/pkgs/top-level/octave-packages.nix b/pkgs/top-level/octave-packages.nix
index bb4343190daa..b357fe4c5034 100644
--- a/pkgs/top-level/octave-packages.nix
+++ b/pkgs/top-level/octave-packages.nix
@@ -65,8 +65,6 @@ makeScope newScope (
         writeRequiredOctavePackagesHook
         ;
 
-      communications = callPackage ../development/octave-modules/communications { };
-
       control = callPackage ../development/octave-modules/control { };
 
       data-smoothing = callPackage ../development/octave-modules/data-smoothing { };
