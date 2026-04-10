From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/59] octavePackages.generate_html: migrate to by-name
Date: Fri, 10 Apr 2026 00:40:44 +0000
Message-ID: <508480.patch.d8af1240ea88@nixpkgs.nixlore.dev>
In-Reply-To: <508480@nixpkgs.nixlore.dev>
References: <508480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508480/commits/d8af1240ea88b37bf6562b44f7a4045d0623a5c6
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/ge/generate_html/package.nix      | 28 +++++++++++++++++++
 .../octave-modules/generate_html/default.nix  | 28 -------------------
 pkgs/top-level/octave-packages.nix            |  2 --
 3 files changed, 28 insertions(+), 30 deletions(-)
 create mode 100644 pkgs/development/octave-modules/by-name/ge/generate_html/package.nix
 delete mode 100644 pkgs/development/octave-modules/generate_html/default.nix

diff --git a/pkgs/development/octave-modules/by-name/ge/generate_html/package.nix b/pkgs/development/octave-modules/by-name/ge/generate_html/package.nix
new file mode 100644
index 000000000000..391de931f5a8
--- /dev/null
+++ b/pkgs/development/octave-modules/by-name/ge/generate_html/package.nix
@@ -0,0 +1,28 @@
+{
+  buildOctavePackage,
+  lib,
+  fetchurl,
+}:
+
+buildOctavePackage rec {
+  pname = "generate_html";
+  version = "0.3.3";
+
+  src = fetchurl {
+    url = "mirror://sourceforge/octave/${pname}-${version}.tar.gz";
+    sha256 = "sha256-CHJ0+90+SNXmslLrQc+8aetSnHK0m9PqEBipFuFjwHw=";
+  };
+
+  meta = {
+    homepage = "https://gnu-octave.github.io/packages/generate_html/";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ ravenjoad ];
+    description = "Provides functions for generating HTML pages that contain the help texts for a set of functions";
+    longDescription = ''
+      This package provides functions for generating HTML pages that contain
+      the help texts for a set of functions. The package is designed to be as
+      general as possible, but also contains convenience functions for generating
+      a set of pages for entire packages.
+    '';
+  };
+}
diff --git a/pkgs/development/octave-modules/generate_html/default.nix b/pkgs/development/octave-modules/generate_html/default.nix
deleted file mode 100644
index 391de931f5a8..000000000000
--- a/pkgs/development/octave-modules/generate_html/default.nix
+++ /dev/null
@@ -1,28 +0,0 @@
-{
-  buildOctavePackage,
-  lib,
-  fetchurl,
-}:
-
-buildOctavePackage rec {
-  pname = "generate_html";
-  version = "0.3.3";
-
-  src = fetchurl {
-    url = "mirror://sourceforge/octave/${pname}-${version}.tar.gz";
-    sha256 = "sha256-CHJ0+90+SNXmslLrQc+8aetSnHK0m9PqEBipFuFjwHw=";
-  };
-
-  meta = {
-    homepage = "https://gnu-octave.github.io/packages/generate_html/";
-    license = lib.licenses.gpl3Plus;
-    maintainers = with lib.maintainers; [ ravenjoad ];
-    description = "Provides functions for generating HTML pages that contain the help texts for a set of functions";
-    longDescription = ''
-      This package provides functions for generating HTML pages that contain
-      the help texts for a set of functions. The package is designed to be as
-      general as possible, but also contains convenience functions for generating
-      a set of pages for entire packages.
-    '';
-  };
-}
diff --git a/pkgs/top-level/octave-packages.nix b/pkgs/top-level/octave-packages.nix
index 297ed5a7a102..eaf33840b906 100644
--- a/pkgs/top-level/octave-packages.nix
+++ b/pkgs/top-level/octave-packages.nix
@@ -65,8 +65,6 @@ makeScope newScope (
         writeRequiredOctavePackagesHook
         ;
 
-      generate_html = callPackage ../development/octave-modules/generate_html { };
-
       geometry = callPackage ../development/octave-modules/geometry { };
 
       gsl = callPackage ../development/octave-modules/gsl {
