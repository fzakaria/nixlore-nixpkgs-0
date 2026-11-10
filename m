From: "maxxagent" <maxxaaxxx@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] smt-switch: init at 1.1.6-unstable-2026-09-21
Date: Tue, 10 Nov 2026 23:19:56 +0000
Message-ID: <586460.patch.e3343b9fc2f1@nixpkgs.nixlore.dev>
In-Reply-To: <586460@nixpkgs.nixlore.dev>
References: <586460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586460/commits/e3343b9fc2f1ffd2c181e5d78a026f6426da95ea
X-GitHub-Login: maxxagent
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../fix-z3-identity-and-bvcomp.patch          | 110 ++++++++++++++++++
 pkgs/by-name/sm/smt-switch/package.nix        |  99 ++++++++++++++++
 2 files changed, 209 insertions(+)
 create mode 100644 pkgs/by-name/sm/smt-switch/fix-z3-identity-and-bvcomp.patch
 create mode 100644 pkgs/by-name/sm/smt-switch/package.nix

diff --git a/pkgs/by-name/sm/smt-switch/fix-z3-identity-and-bvcomp.patch b/pkgs/by-name/sm/smt-switch/fix-z3-identity-and-bvcomp.patch
new file mode 100644
index 000000000000..dc18806efcc8
--- /dev/null
+++ b/pkgs/by-name/sm/smt-switch/fix-z3-identity-and-bvcomp.patch
@@ -0,0 +1,110 @@
+diff --git a/z3/src/z3_solver.cpp b/z3/src/z3_solver.cpp
+index a6131307..068f7125 100644
+--- a/z3/src/z3_solver.cpp
++++ b/z3/src/z3_solver.cpp
+@@ -37,10 +37,17 @@ typedef Z3_ast (*variadic_fun)(Z3_context c, unsigned num, Z3_ast const args[]);
+ Z3_ast ext_Z3_mk_bvcomp(Z3_context c, Z3_ast t1, Z3_ast t2)
+ {
+   Z3_ast eq = Z3_mk_eq(c, t1, t2);
++  Z3_inc_ref(c, eq);
+   Z3_sort bvsort1 = Z3_mk_bv_sort(c, 1);
+   Z3_ast one = Z3_mk_unsigned_int(c, 1, bvsort1);
++  Z3_inc_ref(c, one);
+   Z3_ast zero = Z3_mk_unsigned_int(c, 0, bvsort1);
+-  return Z3_mk_ite(c, eq, one, zero);
++  Z3_inc_ref(c, zero);
++  Z3_ast result = Z3_mk_ite(c, eq, one, zero);
++  Z3_dec_ref(c, zero);
++  Z3_dec_ref(c, one);
++  Z3_dec_ref(c, eq);
++  return result;
+ }
+ 
+ const std::unordered_map<PrimOp, un_fun> unary_ops(
+diff --git a/z3/src/z3_sort.cpp b/z3/src/z3_sort.cpp
+index fb2b9ab6..c89bcea3 100644
+--- a/z3/src/z3_sort.cpp
++++ b/z3/src/z3_sort.cpp
+@@ -16,7 +16,12 @@ std::size_t Z3Sort::hash() const
+ {
+   if (is_function)
+   {
+-    return z_func.hash();
++    std::size_t h = z_func.range().hash();
++    for (unsigned i = 0; i < z_func.arity(); i++)
++    {
++      h ^= z_func.domain(i).hash() + 0x9e3779b9 + (h << 6) + (h >> 2);
++    }
++    return h;
+   }
+   return type.hash();
+ }
+@@ -137,12 +142,27 @@ Datatype Z3Sort::get_datatype() const
+ bool Z3Sort::compare(const Sort & s) const
+ {
+   std::shared_ptr<Z3Sort> zs = std::static_pointer_cast<Z3Sort>(s);
+-  return hash() == zs->hash();
+-  //	if (zs->is_function) {
+-  //		cout << "FUNCTOIN" << endl;
+-  //		return hash() == (zs->z_func).hash()
+-  //	}
+-  //	return hash() == (zs->type).hash();
++  if (is_function != zs->is_function)
++  {
++    return false;
++  }
++  if (!is_function)
++  {
++    return z3::eq(type, zs->type);
++  }
++  const func_decl & other = zs->z_func;
++  if (z_func.arity() != other.arity() || !z3::eq(z_func.range(), other.range()))
++  {
++    return false;
++  }
++  for (unsigned i = 0; i < z_func.arity(); i++)
++  {
++    if (!z3::eq(z_func.domain(i), other.domain(i)))
++    {
++      return false;
++    }
++  }
++  return true;
+ }
+ 
+ SortKind Z3Sort::get_sort_kind() const
+diff --git a/z3/src/z3_term.cpp b/z3/src/z3_term.cpp
+index 6fccc4c9..09e67a56 100644
+--- a/z3/src/z3_term.cpp
++++ b/z3/src/z3_term.cpp
+@@ -107,11 +107,11 @@ bool Z3Term::compare(const Term & absterm) const
+   std::shared_ptr<Z3Term> zs = std::static_pointer_cast<Z3Term>(absterm);
+   if (is_function && zs->is_function)
+   {
+-    return z_func.hash() == (zs->z_func).hash();
++    return z3::eq(z_func, zs->z_func);
+   }
+   else if (!is_function && !zs->is_function)
+   {
+-    return term.hash() == (zs->term).hash();
++    return z3::eq(term, zs->term);
+   }
+   return false;
+ }
+@@ -250,15 +250,7 @@ Sort Z3Term::get_sort() const
+     return std::make_shared<Z3Sort>(term.get_sort(), *ctx);
+   }
+ 
+-  z3::sort_vector domain(*ctx);
+-  for (int i = 0; i < z_func.arity(); i++)
+-  {
+-    domain.push_back(z_func.domain(i));
+-  }
+-
+-  z3::func_decl func = ctx->function(z_func.name(), domain, z_func.range());
+-
+-  return std::make_shared<Z3Sort>(func, *ctx);
++  return std::make_shared<Z3Sort>(z_func, *ctx);
+ }
+ 
+ bool Z3Term::is_symbol() const
diff --git a/pkgs/by-name/sm/smt-switch/package.nix b/pkgs/by-name/sm/smt-switch/package.nix
new file mode 100644
index 000000000000..d15b558ced8f
--- /dev/null
+++ b/pkgs/by-name/sm/smt-switch/package.nix
@@ -0,0 +1,99 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  ninja,
+  pkg-config,
+  bison,
+  flex,
+  bitwuzla,
+  cvc5,
+  z3,
+  gmp,
+  mpfr,
+  gtest,
+}:
+
+stdenv.mkDerivation {
+  pname = "smt-switch";
+  version = "1.1.6-unstable-2026-09-21";
+
+  # Includes the CMake package export missing from v1.1.6. Newer main
+  # requires cvc5 >= 1.4.0, while nixpkgs currently provides 1.3.4.
+  src = fetchFromGitHub {
+    owner = "stanford-centaur";
+    repo = "smt-switch";
+    rev = "9fb546fa1a29a7365837ceed1e49c58605610ce0";
+    hash = "sha256-4WHcCbkvhKCwamf5DMDeO14AO16azhsNTdeHeIKOHKY=";
+  };
+
+  # Backport upstream b576401ec5ddf284a5896d590b0ce3de75525469 (#713)
+  # and 5804fb40a13eec0258c4470323b075e78fd67f43 (#939): exact Z3
+  # term/sort equality and reference-counted BVComp construction.
+  patches = [ ./fix-z3-identity-and-bvcomp.patch ];
+
+  strictDeps = true;
+  nativeBuildInputs = [
+    cmake
+    ninja
+    pkg-config
+    bison
+    flex
+  ];
+  propagatedBuildInputs = [
+    bitwuzla
+    cvc5
+    z3
+    gmp
+    mpfr
+  ];
+  checkInputs = [ gtest ];
+
+  postPatch = ''
+    # Shared Bitwuzla already resolves its SAT backend dependencies. Do not
+    # require the static build's library names or re-link its private deps.
+    substituteInPlace cmake/FindBitwuzla.cmake \
+      --replace-fail "set(_bitwuzla_libraries bitwuzla bitwuzlals bitwuzlabv bitwuzlabb)" \
+        "set(_bitwuzla_libraries bitwuzla)" \
+      --replace-fail "if(_bitwuzla_needs_cadical)" \
+        "if(FALSE)" \
+      --replace-fail "foreach(_bitwuzla_dep IN LISTS _bitwuzla_stated_deps)" \
+        "foreach(_bitwuzla_dep IN ITEMS)"
+
+    # Nixpkgs' shared cvc5 target does not export private dependencies.
+    # CaDiCaL and LibPoly are resolved in libcvc5; linking the static
+    # cadical/picpoly/picpolyxx archives again is unnecessary and unsafe.
+    substituteInPlace cvc5/CMakeLists.txt \
+      --replace-fail "find_package(CaDiCaL REQUIRED)" "" \
+      --replace-fail "target_link_libraries(smt-switch-cvc5 CaDiCaL::cadical)" ""
+    substituteInPlace cmake/SmtSwitchConfig.cmake.in \
+      --replace-fail "find_dependency(CaDiCaL)" ""
+  '';
+
+  cmakeFlags = [
+    "-DCMAKE_CXX_STANDARD=17"
+    "-DSMT_SWITCH_LIB_TYPE=SHARED"
+    "-DBUILD_BITWUZLA=ON"
+    "-DBUILD_CVC5=ON"
+    "-DBUILD_Z3=ON"
+    "-DSMTLIB_READER=ON"
+    "-DBUILD_TESTS=ON"
+    "-DSYSTEM_GTEST=ON"
+    "-DFETCHCONTENT_FULLY_DISCONNECTED=ON"
+    "-DBitwuzla_ROOT=${bitwuzla}"
+    "-Dcvc5_ROOT=${cvc5}"
+    "-DZ3_ROOT=${z3}"
+    "-DCMAKE_INSTALL_RPATH_USE_LINK_PATH=ON"
+  ];
+
+  doCheck = true;
+
+  meta = {
+    description = "Solver-agnostic C++ API for SMT solving";
+    homepage = "https://github.com/stanford-centaur/smt-switch";
+    license = lib.licenses.bsd3;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ mjliiii ];
+  };
+}
