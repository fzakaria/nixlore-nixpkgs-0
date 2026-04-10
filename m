From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 56/59] octavePackages.symbolic: migrate to by-name
Date: Fri, 10 Apr 2026 00:41:17 +0000
Message-ID: <508480.patch.1e2399d6f4dc@nixpkgs.nixlore.dev>
In-Reply-To: <508480@nixpkgs.nixlore.dev>
References: <508480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508480/commits/1e2399d6f4dcb52000d433cb15856becb87e868b
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/sy/symbolic/package.nix           | 36 +++++++++++++++++++
 .../octave-modules/symbolic/default.nix       | 35 ------------------
 pkgs/top-level/octave-packages.nix            |  4 ---
 3 files changed, 36 insertions(+), 39 deletions(-)
 create mode 100644 pkgs/development/octave-modules/by-name/sy/symbolic/package.nix
 delete mode 100644 pkgs/development/octave-modules/symbolic/default.nix

diff --git a/pkgs/development/octave-modules/by-name/sy/symbolic/package.nix b/pkgs/development/octave-modules/by-name/sy/symbolic/package.nix
new file mode 100644
index 000000000000..625ce30694b8
--- /dev/null
+++ b/pkgs/development/octave-modules/by-name/sy/symbolic/package.nix
@@ -0,0 +1,36 @@
+{
+  buildOctavePackage,
+  lib,
+  fetchFromGitHub,
+  # Octave's Python (Python 3)
+  octave,
+}:
+
+let
+  pythonEnv = python.withPackages (ps: [
+    ps.sympy
+    ps.mpmath
+  ]);
+  inherit (octave) python;
+in
+
+buildOctavePackage rec {
+  pname = "symbolic";
+  version = "3.2.1";
+
+  src = fetchFromGitHub {
+    owner = "cbm755";
+    repo = "octsympy";
+    tag = "v${version}";
+    hash = "sha256-H2242+1zlke4aLoS3gsHpDfopM5oSZ4IpVR3+xxQ0Dc=";
+  };
+
+  propagatedBuildInputs = [ pythonEnv ];
+
+  meta = {
+    homepage = "https://gnu-octave.github.io/packages/symbolic/";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ ravenjoad ];
+    description = "Adds symbolic calculation features to GNU Octave";
+  };
+}
diff --git a/pkgs/development/octave-modules/symbolic/default.nix b/pkgs/development/octave-modules/symbolic/default.nix
deleted file mode 100644
index 541f7ed7d71e..000000000000
--- a/pkgs/development/octave-modules/symbolic/default.nix
+++ /dev/null
@@ -1,35 +0,0 @@
-{
-  buildOctavePackage,
-  lib,
-  fetchFromGitHub,
-  # Octave's Python (Python 3)
-  python,
-}:
-
-let
-  pythonEnv = python.withPackages (ps: [
-    ps.sympy
-    ps.mpmath
-  ]);
-
-in
-buildOctavePackage rec {
-  pname = "symbolic";
-  version = "3.2.1";
-
-  src = fetchFromGitHub {
-    owner = "cbm755";
-    repo = "octsympy";
-    tag = "v${version}";
-    hash = "sha256-H2242+1zlke4aLoS3gsHpDfopM5oSZ4IpVR3+xxQ0Dc=";
-  };
-
-  propagatedBuildInputs = [ pythonEnv ];
-
-  meta = {
-    homepage = "https://gnu-octave.github.io/packages/symbolic/";
-    license = lib.licenses.gpl3Plus;
-    maintainers = with lib.maintainers; [ ravenjoad ];
-    description = "Adds symbolic calculation features to GNU Octave";
-  };
-}
diff --git a/pkgs/top-level/octave-packages.nix b/pkgs/top-level/octave-packages.nix
index 3a9624d55066..ac5b5b4ae365 100644
--- a/pkgs/top-level/octave-packages.nix
+++ b/pkgs/top-level/octave-packages.nix
@@ -73,10 +73,6 @@ makeScope newScope (
         inherit (pkgs) netcdf;
       };
 
-      symbolic = callPackage ../development/octave-modules/symbolic {
-        inherit (octave) python;
-      };
-
       tsa = callPackage ../development/octave-modules/tsa { };
 
       video = callPackage ../development/octave-modules/video { };
