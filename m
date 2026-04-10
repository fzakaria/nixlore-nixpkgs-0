From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/59] octavePackages.bim: migrate to by-name
Date: Fri, 10 Apr 2026 00:40:24 +0000
Message-ID: <508480.patch.09738800a225@nixpkgs.nixlore.dev>
In-Reply-To: <508480@nixpkgs.nixlore.dev>
References: <508480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508480/commits/09738800a22575b576c4e5e1b9f390fc29f40ed3
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../octave-modules/bim/default.nix            | 31 -------------------
 .../octave-modules/by-name/bi/bim/package.nix | 31 +++++++++++++++++++
 pkgs/top-level/octave-packages.nix            |  2 --
 3 files changed, 31 insertions(+), 33 deletions(-)
 delete mode 100644 pkgs/development/octave-modules/bim/default.nix
 create mode 100644 pkgs/development/octave-modules/by-name/bi/bim/package.nix

diff --git a/pkgs/development/octave-modules/bim/default.nix b/pkgs/development/octave-modules/bim/default.nix
deleted file mode 100644
index 4793e4652842..000000000000
--- a/pkgs/development/octave-modules/bim/default.nix
+++ /dev/null
@@ -1,31 +0,0 @@
-{
-  buildOctavePackage,
-  lib,
-  fetchFromGitHub,
-  fpl,
-  msh,
-}:
-
-buildOctavePackage rec {
-  pname = "bim";
-  version = "1.1.8";
-
-  src = fetchFromGitHub {
-    owner = "carlodefalco";
-    repo = "bim";
-    tag = "v${version}";
-    sha256 = "sha256-nK/VZ+thMuMU5RBiNYpzylOuVxKbcfSyrXZfka5+g4I=";
-  };
-
-  requiredOctavePackages = [
-    fpl
-    msh
-  ];
-
-  meta = {
-    homepage = "https://gnu-octave.github.io/packages/bim/";
-    license = lib.licenses.gpl2Plus;
-    maintainers = with lib.maintainers; [ ravenjoad ];
-    description = "Package for solving Diffusion Advection Reaction (DAR) Partial Differential Equations";
-  };
-}
diff --git a/pkgs/development/octave-modules/by-name/bi/bim/package.nix b/pkgs/development/octave-modules/by-name/bi/bim/package.nix
new file mode 100644
index 000000000000..4793e4652842
--- /dev/null
+++ b/pkgs/development/octave-modules/by-name/bi/bim/package.nix
@@ -0,0 +1,31 @@
+{
+  buildOctavePackage,
+  lib,
+  fetchFromGitHub,
+  fpl,
+  msh,
+}:
+
+buildOctavePackage rec {
+  pname = "bim";
+  version = "1.1.8";
+
+  src = fetchFromGitHub {
+    owner = "carlodefalco";
+    repo = "bim";
+    tag = "v${version}";
+    sha256 = "sha256-nK/VZ+thMuMU5RBiNYpzylOuVxKbcfSyrXZfka5+g4I=";
+  };
+
+  requiredOctavePackages = [
+    fpl
+    msh
+  ];
+
+  meta = {
+    homepage = "https://gnu-octave.github.io/packages/bim/";
+    license = lib.licenses.gpl2Plus;
+    maintainers = with lib.maintainers; [ ravenjoad ];
+    description = "Package for solving Diffusion Advection Reaction (DAR) Partial Differential Equations";
+  };
+}
diff --git a/pkgs/top-level/octave-packages.nix b/pkgs/top-level/octave-packages.nix
index b0889806401b..4434efac79d3 100644
--- a/pkgs/top-level/octave-packages.nix
+++ b/pkgs/top-level/octave-packages.nix
@@ -69,8 +69,6 @@ makeScope newScope (
         inherit (pkgs) arduino-core-unwrapped;
       };
 
-      bim = callPackage ../development/octave-modules/bim { };
-
       bsltl = callPackage ../development/octave-modules/bsltl { };
 
       cgi = callPackage ../development/octave-modules/cgi { };
