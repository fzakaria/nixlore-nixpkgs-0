From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] automake117x: remove unused
Date: Thu, 17 Jul 2025 06:14:51 +0000
Message-ID: <426010.patch.f21c5793e27a@nixpkgs.nixlore.dev>
In-Reply-To: <426010@nixpkgs.nixlore.dev>
References: <426010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426010/commits/f21c5793e27afae4c6272d78bb65d481efa722a7
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nothing uses 117x in `nixpkgs` yet and we are
about to add 118x.
---
 .../tools/misc/automake/automake-1.17.x.nix   | 51 -------------------
 pkgs/top-level/all-packages.nix               |  2 -
 2 files changed, 53 deletions(-)
 delete mode 100644 pkgs/development/tools/misc/automake/automake-1.17.x.nix

diff --git a/pkgs/development/tools/misc/automake/automake-1.17.x.nix b/pkgs/development/tools/misc/automake/automake-1.17.x.nix
deleted file mode 100644
index 91f8857c0a22..000000000000
--- a/pkgs/development/tools/misc/automake/automake-1.17.x.nix
+++ /dev/null
@@ -1,51 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  perl,
-  autoconf,
-  updateAutotoolsGnuConfigScriptsHook,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "automake";
-  version = "1.17";
-
-  src = fetchurl {
-    url = "mirror://gnu/automake/automake-${version}.tar.xz";
-    hash = "sha256-iSDB/EEeE7kL9wTvnbbynVQOdtIyyzssn03EzFmb2ZA=";
-  };
-
-  strictDeps = true;
-  nativeBuildInputs = [
-    updateAutotoolsGnuConfigScriptsHook
-    autoconf
-    perl
-  ];
-  buildInputs = [ autoconf ];
-
-  setupHook = ./setup-hook.sh;
-
-  doCheck = false; # takes _a lot_ of time, fails 3 out of 2698 tests, all seem to be related to paths
-  doInstallCheck = false; # runs the same thing, fails the same tests
-
-  # The test suite can run in parallel.
-  enableParallelBuilding = true;
-
-  # Don't fixup "#! /bin/sh" in Libtool, otherwise it will use the
-  # "fixed" path in generated files!
-  dontPatchShebangs = true;
-
-  meta = with lib; {
-    branch = "1.17";
-    homepage = "https://www.gnu.org/software/automake/";
-    description = "GNU standard-compliant makefile generator";
-    license = licenses.gpl2Plus;
-    longDescription = ''
-      GNU Automake is a tool for automatically generating
-      `Makefile.in' files compliant with the GNU Coding
-      Standards.  Automake requires the use of Autoconf.
-    '';
-    platforms = platforms.all;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index bd836269c1ec..16e2ad774e01 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6866,8 +6866,6 @@ with pkgs;
 
   automake116x = callPackage ../development/tools/misc/automake/automake-1.16.x.nix { };
 
-  automake117x = callPackage ../development/tools/misc/automake/automake-1.17.x.nix { };
-
   automake118x = callPackage ../development/tools/misc/automake/automake-1.18.x.nix { };
 
   bandit = with python3Packages; toPythonApplication bandit;
