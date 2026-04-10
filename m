From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/59] octavePackages.cgi: migrate to by-name
Date: Fri, 10 Apr 2026 00:40:27 +0000
Message-ID: <508480.patch.22a7c8a29fbc@nixpkgs.nixlore.dev>
In-Reply-To: <508480@nixpkgs.nixlore.dev>
References: <508480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508480/commits/22a7c8a29fbc18cd812e47790b945be52929554a
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../octave-modules/by-name/cg/cgi/package.nix | 22 +++++++++++++++++++
 .../octave-modules/cgi/default.nix            | 22 -------------------
 pkgs/top-level/octave-packages.nix            |  2 --
 3 files changed, 22 insertions(+), 24 deletions(-)
 create mode 100644 pkgs/development/octave-modules/by-name/cg/cgi/package.nix
 delete mode 100644 pkgs/development/octave-modules/cgi/default.nix

diff --git a/pkgs/development/octave-modules/by-name/cg/cgi/package.nix b/pkgs/development/octave-modules/by-name/cg/cgi/package.nix
new file mode 100644
index 000000000000..6d5ec298af46
--- /dev/null
+++ b/pkgs/development/octave-modules/by-name/cg/cgi/package.nix
@@ -0,0 +1,22 @@
+{
+  buildOctavePackage,
+  lib,
+  fetchurl,
+}:
+
+buildOctavePackage rec {
+  pname = "cgi";
+  version = "0.1.2";
+
+  src = fetchurl {
+    url = "mirror://sourceforge/octave/${pname}-${version}.tar.gz";
+    sha256 = "0hygj7cpwrs2w9bfb7qrvv7gq410bfiddqvza8smg766pqmfp1s1";
+  };
+
+  meta = {
+    homepage = "https://gnu-octave.github.io/packages/cgi/";
+    license = lib.licenses.gpl2Plus;
+    maintainers = with lib.maintainers; [ ravenjoad ];
+    description = "Common Gateway Interface for Octave";
+  };
+}
diff --git a/pkgs/development/octave-modules/cgi/default.nix b/pkgs/development/octave-modules/cgi/default.nix
deleted file mode 100644
index 6d5ec298af46..000000000000
--- a/pkgs/development/octave-modules/cgi/default.nix
+++ /dev/null
@@ -1,22 +0,0 @@
-{
-  buildOctavePackage,
-  lib,
-  fetchurl,
-}:
-
-buildOctavePackage rec {
-  pname = "cgi";
-  version = "0.1.2";
-
-  src = fetchurl {
-    url = "mirror://sourceforge/octave/${pname}-${version}.tar.gz";
-    sha256 = "0hygj7cpwrs2w9bfb7qrvv7gq410bfiddqvza8smg766pqmfp1s1";
-  };
-
-  meta = {
-    homepage = "https://gnu-octave.github.io/packages/cgi/";
-    license = lib.licenses.gpl2Plus;
-    maintainers = with lib.maintainers; [ ravenjoad ];
-    description = "Common Gateway Interface for Octave";
-  };
-}
diff --git a/pkgs/top-level/octave-packages.nix b/pkgs/top-level/octave-packages.nix
index c39de81d5e11..bb4343190daa 100644
--- a/pkgs/top-level/octave-packages.nix
+++ b/pkgs/top-level/octave-packages.nix
@@ -65,8 +65,6 @@ makeScope newScope (
         writeRequiredOctavePackagesHook
         ;
 
-      cgi = callPackage ../development/octave-modules/cgi { };
-
       communications = callPackage ../development/octave-modules/communications { };
 
       control = callPackage ../development/octave-modules/control { };
