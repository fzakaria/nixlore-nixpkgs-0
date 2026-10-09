From: "Jared Baur" <jaredbaur@fastmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pydivsufsort: fix shared library installation
Date: Fri, 09 Oct 2026 04:17:06 +0000
Message-ID: <571980.patch.02df8532c0c1@nixpkgs.nixlore.dev>
In-Reply-To: <571980@nixpkgs.nixlore.dev>
References: <571980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571980/commits/02df8532c0c10f39006edf88598bbe67c584f776
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The pydivsufsort python module needs two shared objects present at
runtime, `libdivsufsort` and `libdivsufsort64`. During the build,
multiple libdivsufsort{,64} shared libraries exist, since there are the
actual shared objects and there are symlinks to them (e.g.
`libdifsuvsort64.so.3` and `libdivsufsort64.so.3.0.1`, where the former
links to the latter). The build.sh script employed by this project does
not deterministically install the correct files that actually need to
exist (the 64 and the non-64 variant shared libraries), so the library
can break at runtime. This change ensures we always ship the 64 and
non-64 variants.

(cherry picked from commit 4431dadd552847756373af25cb033f6a5b2f936d)
---
 .../python-modules/pydivsufsort/default.nix        | 10 ++++++++++
 .../deterministic-library-selection.patch          | 14 ++++++++++++++
 2 files changed, 24 insertions(+)
 create mode 100644 pkgs/development/python-modules/pydivsufsort/deterministic-library-selection.patch

diff --git a/pkgs/development/python-modules/pydivsufsort/default.nix b/pkgs/development/python-modules/pydivsufsort/default.nix
index 0679a1f228a3..61c0036f2697 100644
--- a/pkgs/development/python-modules/pydivsufsort/default.nix
+++ b/pkgs/development/python-modules/pydivsufsort/default.nix
@@ -22,6 +22,14 @@ buildPythonPackage (finalAttrs: {
     hash = "sha256-aFpXkfrl4gDOi3pOXVFbYVP/3nF1MxvQ34GkIRCK1N8=";
   };
 
+  patches = [
+    # build.sh picks "the two largest files" out of the cmake output by
+    # allocated disk blocks, which depend on the build filesystem, so it can
+    # select a soname symlink instead of libdivsufsort. Compare apparent sizes
+    # instead.
+    ./deterministic-library-selection.patch
+  ];
+
   postPatch = ''
     substituteInPlace setup.py --replace-fail /bin/bash bash
     patchShebangs build.sh
@@ -36,6 +44,8 @@ buildPythonPackage (finalAttrs: {
     numpy
   ];
 
+  pythonImportsCheck = [ "pydivsufsort" ];
+
   meta = {
     description = "Bindings to `libdivsufsort`";
     homepage = "https://github.com/louisabraham/pydivsufsort";
diff --git a/pkgs/development/python-modules/pydivsufsort/deterministic-library-selection.patch b/pkgs/development/python-modules/pydivsufsort/deterministic-library-selection.patch
new file mode 100644
index 000000000000..c20500ecf395
--- /dev/null
+++ b/pkgs/development/python-modules/pydivsufsort/deterministic-library-selection.patch
@@ -0,0 +1,14 @@
+--- a/build.sh
++++ b/build.sh
+@@ -27,7 +27,9 @@
+ 
+ cd ..
+ 
+-# copy the two largest files, aka the dll of divsufsort and divsufsort64
+-mv $(du $OUTPATH* | sort -nr | head -n2 | cut -f2) pydivsufsort
++# copy the two largest files, aka the dll of divsufsort and divsufsort64.
++# Compare apparent sizes in bytes (-b), not allocated disk blocks: block usage
++# depends on the build filesystem and can rank a symlink above a library.
++mv $(du -b $OUTPATH* | sort -nr | head -n2 | cut -f2) pydivsufsort
+ rm -rf tempbuild
+ 
