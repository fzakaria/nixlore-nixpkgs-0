From: "Connor Nelson" <Connor@ConnorNelson.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/11] fstar: migrate pinned Z3 solvers to CMake
Date: Wed, 28 Oct 2026 08:09:09 +0000
Message-ID: <579961.patch.a8ea7c970313@nixpkgs.nixlore.dev>
In-Reply-To: <579961@nixpkgs.nixlore.dev>
References: <579961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579961/commits/a8ea7c970313de149637fa558d98933883ce7996
X-GitHub-Login: ConnorNelson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build the existing Z3 4.8.5 and 4.13.3 pins with CMake and disable their unused Python bindings.
Share solver construction through mkZ3 and consolidate the per-version patches. Reset inherited source edits so the pinned releases remain independent of the main Z3 pkg-config fix.

Assisted-by: OpenAI Codex (GPT-6)
---
 pkgs/by-name/fs/fstar/z3/4-8-5-typos.diff     |  26 ----
 pkgs/by-name/fs/fstar/z3/4.13.3.patch         |  19 +++
 pkgs/by-name/fs/fstar/z3/4.8.5.patch          |  59 ++++++++
 pkgs/by-name/fs/fstar/z3/default.nix          | 138 ++++++------------
 .../by-name/fs/fstar/z3/lower-bound-typo.diff |  13 --
 pkgs/by-name/fs/fstar/z3/tail-matrix.diff     |  12 --
 6 files changed, 122 insertions(+), 145 deletions(-)
 delete mode 100644 pkgs/by-name/fs/fstar/z3/4-8-5-typos.diff
 create mode 100644 pkgs/by-name/fs/fstar/z3/4.13.3.patch
 create mode 100644 pkgs/by-name/fs/fstar/z3/4.8.5.patch
 delete mode 100644 pkgs/by-name/fs/fstar/z3/lower-bound-typo.diff
 delete mode 100644 pkgs/by-name/fs/fstar/z3/tail-matrix.diff

diff --git a/pkgs/by-name/fs/fstar/z3/4-8-5-typos.diff b/pkgs/by-name/fs/fstar/z3/4-8-5-typos.diff
deleted file mode 100644
index 64a4887e0ef4..000000000000
--- a/pkgs/by-name/fs/fstar/z3/4-8-5-typos.diff
+++ /dev/null
@@ -1,26 +0,0 @@
-diff --git a/src/util/lp/lp_core_solver_base.h b/src/util/lp/lp_core_solver_base.h
-index 4c17df2..4c3c311 100644
---- a/src/util/lp/lp_core_solver_base.h
-+++ b/src/util/lp/lp_core_solver_base.h
-@@ -600,8 +600,6 @@ public:
-            out << " \n";
-     }
- 
--    bool column_is_free(unsigned j) const { return this->m_column_type[j] == free; }
--
-     bool column_has_upper_bound(unsigned j) const {
-         switch(m_column_types[j]) {
-         case column_type::free_column:
-diff --git a/src/util/lp/static_matrix_def.h b/src/util/lp/static_matrix_def.h
-index 7949573..2f1cb42 100644
---- a/src/util/lp/static_matrix_def.h
-+++ b/src/util/lp/static_matrix_def.h
-@@ -86,7 +86,7 @@ static_matrix<T, X>::static_matrix(static_matrix const &A, unsigned * /* basis *
-     init_row_columns(m, m);
-     while (m--) {
-         for (auto & col : A.m_columns[m]){
--            set(col.var(), m, A.get_value_of_column_cell(col));
-+            set(col.var(), m, A.get_column_cell(col));
-         }
-     }
- }
diff --git a/pkgs/by-name/fs/fstar/z3/4.13.3.patch b/pkgs/by-name/fs/fstar/z3/4.13.3.patch
new file mode 100644
index 000000000000..47dbcbd10f8c
--- /dev/null
+++ b/pkgs/by-name/fs/fstar/z3/4.13.3.patch
@@ -0,0 +1,19 @@
+--- a/z3.pc.cmake.in
++++ b/z3.pc.cmake.in
+@@ -1,13 +1,10 @@
+-prefix=@CMAKE_INSTALL_PREFIX@
+-exec_prefix=@CMAKE_INSTALL_PREFIX@
+-libdir=${exec_prefix}/@CMAKE_INSTALL_LIBDIR@
+-sharedlibdir=${exec_prefix}/@CMAKE_INSTALL_LIBDIR@
+-includedir=${prefix}/@CMAKE_INSTALL_INCLUDEDIR@
++libdir=@CMAKE_INSTALL_FULL_LIBDIR@
++includedir=@CMAKE_INSTALL_FULL_INCLUDEDIR@
+ 
+ Name: z3
+ Description: The Z3 Theorem Prover
+ Version: @Z3_VERSION@
+ 
+ Requires:
+-Libs: -L${libdir} -L${sharedlibdir} -lz3
++Libs: -L${libdir} -lz3
+ Cflags: -I${includedir}
diff --git a/pkgs/by-name/fs/fstar/z3/4.8.5.patch b/pkgs/by-name/fs/fstar/z3/4.8.5.patch
new file mode 100644
index 000000000000..299a849152cb
--- /dev/null
+++ b/pkgs/by-name/fs/fstar/z3/4.8.5.patch
@@ -0,0 +1,59 @@
+Build Z3 4.8.5 with current C++ compilers.
+
+The static_matrix.h change is backported from:
+https://github.com/Z3Prover/z3/commit/2ce89e5f491fa817d02d8fdce8c62798beab258b
+
+--- a/src/util/lp/static_matrix.h
++++ b/src/util/lp/static_matrix.h
+@@ -79,7 +79,7 @@
+         ref(static_matrix & m, unsigned row, unsigned col):m_matrix(m), m_row(row), m_col(col) {}
+         ref & operator=(T const & v) { m_matrix.set( m_row, m_col, v); return *this; }
+ 
+-        ref operator=(ref & v) { m_matrix.set(m_row, m_col, v.m_matrix.get(v.m_row, v.m_col)); return *this; }
++        ref operator=(ref & v) { m_matrix.set(m_row, m_col, v.m_matrix.get_elem(v.m_row, v.m_col)); return *this; }
+ 
+         operator T () const { return m_matrix.get_elem(m_row, m_col); }
+     };
+--- a/src/util/lp/column_info.h
++++ b/src/util/lp/column_info.h
+@@ -47,7 +47,7 @@ public:
+             m_lower_bound_is_strict == c.m_lower_bound_is_strict &&
+             m_upper_bound_is_set == c.m_upper_bound_is_set&&
+             m_upper_bound_is_strict == c.m_upper_bound_is_strict&&
+-            (!m_lower_bound_is_set || m_lower_bound == c.m_low_bound) &&
++            (!m_lower_bound_is_set || m_lower_bound == c.m_lower_bound) &&
+             (!m_upper_bound_is_set || m_upper_bound == c.m_upper_bound) &&
+             m_cost == c.m_cost &&
+             m_is_fixed == c.m_is_fixed &&
+--- a/src/util/lp/tail_matrix.h
++++ b/src/util/lp/tail_matrix.h
+@@ -43,7 +43,6 @@ public:
+         const tail_matrix & m_A;
+         unsigned m_row;
+         ref_row(const tail_matrix& m, unsigned row): m_A(m), m_row(row) {}
+-        T operator[](unsigned j) const { return m_A.get_elem(m_row, j);}
+     };
+     ref_row operator[](unsigned i) const { return ref_row(*this, i);}
+ };
+--- a/src/util/lp/lp_core_solver_base.h
++++ b/src/util/lp/lp_core_solver_base.h
+@@ -600,8 +600,6 @@ public:
+            out << " \n";
+     }
+ 
+-    bool column_is_free(unsigned j) const { return this->m_column_type[j] == free; }
+-
+     bool column_has_upper_bound(unsigned j) const {
+         switch(m_column_types[j]) {
+         case column_type::free_column:
+--- a/src/util/lp/static_matrix_def.h
++++ b/src/util/lp/static_matrix_def.h
+@@ -86,7 +86,7 @@ static_matrix<T, X>::static_matrix(static_matrix const &A, unsigned * /* basis *
+     init_row_columns(m, m);
+     while (m--) {
+         for (auto & col : A.m_columns[m]){
+-            set(col.var(), m, A.get_value_of_column_cell(col));
++            set(col.var(), m, A.get_column_cell(col));
+         }
+     }
+ }
diff --git a/pkgs/by-name/fs/fstar/z3/default.nix b/pkgs/by-name/fs/fstar/z3/default.nix
index ff6ce37e9394..2c6a36d95791 100644
--- a/pkgs/by-name/fs/fstar/z3/default.nix
+++ b/pkgs/by-name/fs/fstar/z3/default.nix
@@ -1,118 +1,68 @@
 {
   fetchFromGitHub,
-  fetchpatch,
   lib,
-  replaceVars,
   stdenvNoCC,
   z3,
 }:
 
 let
-  z3' = z3.override { useCmakeBuild = false; };
+  z3' = z3.override { pythonBindings = false; };
 
-  # fstar has a pretty hard dependency on certain z3 patch versions.
-  # https://github.com/FStarLang/FStar/issues/3689#issuecomment-2625073641
-  # We need to package all the Z3 versions it prefers here.
-  fstarNewZ3Version = "4.13.3";
-  fstarNewZ3 =
-    if z3'.version == fstarNewZ3Version then
-      z3'
-    else
-      z3'.overrideAttrs (final: rec {
-        version = fstarNewZ3Version;
-        src = fetchFromGitHub {
-          owner = "Z3Prover";
-          repo = "z3";
-          rev = "z3-${version}";
-          hash = "sha256-odwalnF00SI+sJGHdIIv4KapFcfVVKiQ22HFhXYtSvA=";
-        };
-      });
+  mkZ3 =
+    version: hash:
+    z3'.overrideAttrs {
+      inherit version;
+      patches = [ (./. + "/${version}.patch") ];
+      postPatch = "";
+      src = fetchFromGitHub {
+        owner = "Z3Prover";
+        repo = "z3";
+        rev = "z3-${version}";
+        inherit hash;
+      };
+    };
 
-  fstarOldZ3Version = "4.8.5";
-  fstarOldZ3 =
-    if z3'.version == fstarOldZ3Version then
-      z3'
-    else
-      z3'.overrideAttrs (prev: rec {
-        version = fstarOldZ3Version;
-        src = fetchFromGitHub {
-          owner = "Z3Prover";
-          repo = "z3";
-          rev = "Z3-${version}"; # caps matter
-          hash = "sha256-ytG5O9HczbIVJAiIGZfUXC/MuYH7d7yLApaeTRlKXoc=";
-        };
-        patches =
-          let
-            static-matrix-patch = fetchpatch {
-              # clang / gcc fixes. fixes typos in some member names
-              name = "gcc-15-fixes.patch";
-              url = "https://github.com/Z3Prover/z3/commit/2ce89e5f491fa817d02d8fdce8c62798beab258b.patch";
-              includes = [ "src/@dir@/lp/static_matrix.h" ];
-              stripLen = 3;
-              extraPrefix = "src/@dir@/";
-              hash = "sha256-+H1/VJPyI0yq4M/61ay8SRCa6OaoJ/5i+I3zVTAPUVo=";
-            };
+  withLegacyFixes =
+    solver:
+    solver.overrideAttrs (prev: {
+      # Older releases use an uppercase Z3 tag prefix.
+      src = prev.src.override { rev = "Z3-${prev.version}"; };
 
-            # replace @dir@ in the path of the given list of patches
-            fixupPatches = dir: map (patch: replaceVars patch { dir = dir; });
-          in
-          prev.patches or [ ]
-          ++ fixupPatches "util" [
-            ./lower-bound-typo.diff
-            static-matrix-patch
-            ./tail-matrix.diff
-          ]
-          ++ [
-            ./4-8-5-typos.diff
-            (fetchpatch {
-              url = "https://github.com/Z3Prover/z3/commit/40183d7b73fcc4020b4d4b2e658b24a8c4b648ee.patch";
-              hash = "sha256-+VpPYUBVAVB9BQIp+phmL6IAEc0RC+YoUVCIsIe5TSQ=";
-            })
-            (fetchpatch {
-              url = "https://github.com/Z3Prover/z3/commit/03ae6d86cb4db88c71d6b245e29400e9a44cb59f.patch";
-              hash = "sha256-nNjkQpaSCyAqnPEZcRtG+cMTPeA+CQfvmNUe5fAK93Q=";
-            })
-            (fetchpatch {
-              url = "https://github.com/Z3Prover/z3/commit/f6c9ead10c0cf904925d7495f5c08dae66643b7a.patch";
-              hash = "sha256-eUeFayyfdg9Q8s97H6khBXst9nLYWM7NSEoQ2btMHEE=";
-            })
-          ];
+      cmakeFlags = map (lib.replaceStrings [ "-DZ3_" ] [ "-D" ]) prev.cmakeFlags ++ [
+        (lib.cmakeFeature "CMAKE_POLICY_VERSION_MINIMUM" "3.5")
+      ];
 
-        postPatch =
-          let
-            python = lib.findFirst (pkg: lib.hasPrefix "python" pkg.pname) null prev.nativeBuildInputs;
-          in
+      # The API generator imports distutils even without Python bindings.
+      postPatch = (prev.postPatch or "") + ''
+        substituteInPlace scripts/mk_util.py \
+          --replace-fail "distutils.sysconfig.get_python_lib()" "sysconfig.get_path('purelib')" \
+          --replace-fail "distutils.sysconfig" "sysconfig"
+      '';
 
-          assert python != null;
+      meta = prev.meta // {
+        pkgConfigModules = [ ];
+      };
+    });
 
-          prev.postPatch or ""
-          +
-            lib.optionalString
-              ((lib.versionAtLeast python.version "3.12") && (lib.versionOlder version "4.8.14"))
-              ''
-                # See https://github.com/Z3Prover/z3/pull/5729. This is a specialization of this patch for 4.8.5.
-                for file in scripts/mk_util.py src/api/python/CMakeLists.txt; do
-                  substituteInPlace "$file" \
-                    --replace-fail "distutils.sysconfig.get_python_lib()" "sysconfig.get_path('purelib')" \
-                    --replace-fail "distutils.sysconfig" "sysconfig"
-                done
-              '';
-
-      });
+  # Keep the exact versions distributed with this F* release.
+  # https://github.com/NixOS/nixpkgs/pull/374917#issuecomment-2661497006
+  solvers = {
+    z3_4_8_5 = withLegacyFixes (mkZ3 "4.8.5" "sha256-ytG5O9HczbIVJAiIGZfUXC/MuYH7d7yLApaeTRlKXoc=");
+    z3_4_13_3 = mkZ3 "4.13.3" "sha256-odwalnF00SI+sJGHdIIv4KapFcfVVKiQ22HFhXYtSvA=";
+  };
 in
 stdenvNoCC.mkDerivation {
   name = "fstar-z3";
   dontUnpack = true;
 
   installPhase = ''
+    runHook preInstall
     mkdir -p $out/bin
-    ln -s ${lib.getExe fstarNewZ3} $out/bin/z3-${lib.escapeShellArg fstarNewZ3.version}
-    ln -s ${lib.getExe fstarOldZ3} $out/bin/z3-${lib.escapeShellArg fstarOldZ3.version}
+    ${lib.concatMapStringsSep "\n" (solver: ''
+      ln -s ${lib.getExe solver} $out/bin/z3-${solver.version}
+    '') (builtins.attrValues solvers)}
+    runHook postInstall
   '';
 
-  passthru = {
-    "z3_${lib.replaceStrings [ "." ] [ "_" ] fstarNewZ3.version}" = fstarNewZ3;
-
-    "z3_${lib.replaceStrings [ "." ] [ "_" ] fstarOldZ3.version}" = fstarOldZ3;
-  };
+  passthru = solvers;
 }
diff --git a/pkgs/by-name/fs/fstar/z3/lower-bound-typo.diff b/pkgs/by-name/fs/fstar/z3/lower-bound-typo.diff
deleted file mode 100644
index 254c35be5369..000000000000
--- a/pkgs/by-name/fs/fstar/z3/lower-bound-typo.diff
+++ /dev/null
@@ -1,13 +0,0 @@
-diff --git a/src/@dir@/lp/column_info.h b/src/@dir@/lp/column_info.h
-index 1dc0c60..9cbeea6 100644
---- a/src/@dir@/lp/column_info.h
-+++ b/src/@dir@/lp/column_info.h
-@@ -47,7 +47,7 @@ public:
-             m_lower_bound_is_strict == c.m_lower_bound_is_strict &&
-             m_upper_bound_is_set == c.m_upper_bound_is_set&&
-             m_upper_bound_is_strict == c.m_upper_bound_is_strict&&
--            (!m_lower_bound_is_set || m_lower_bound == c.m_low_bound) &&
-+            (!m_lower_bound_is_set || m_lower_bound == c.m_lower_bound) &&
-             (!m_upper_bound_is_set || m_upper_bound == c.m_upper_bound) &&
-             m_cost == c.m_cost &&
-             m_is_fixed == c.m_is_fixed &&
diff --git a/pkgs/by-name/fs/fstar/z3/tail-matrix.diff b/pkgs/by-name/fs/fstar/z3/tail-matrix.diff
deleted file mode 100644
index 4f680e7617d2..000000000000
--- a/pkgs/by-name/fs/fstar/z3/tail-matrix.diff
+++ /dev/null
@@ -1,12 +0,0 @@
-diff --git a/src/@dir@/lp/tail_matrix.h b/src/@dir@/lp/tail_matrix.h
-index 2047e8c..c84340e 100644
---- a/src/@dir@/lp/tail_matrix.h
-+++ b/src/@dir@/lp/tail_matrix.h
-@@ -43,7 +43,6 @@ public:
-         const tail_matrix & m_A;
-         unsigned m_row;
-         ref_row(const tail_matrix& m, unsigned row): m_A(m), m_row(row) {}
--        T operator[](unsigned j) const { return m_A.get_elem(m_row, j);}
-     };
-     ref_row operator[](unsigned i) const { return ref_row(*this, i);}
- };
