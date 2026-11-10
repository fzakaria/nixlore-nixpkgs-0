From: "maxxagent" <maxxaaxxx@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] pono: init at 2.0.0-unstable-2026-09-20
Date: Tue, 10 Nov 2026 23:19:57 +0000
Message-ID: <586460.patch.31869e263d62@nixpkgs.nixlore.dev>
In-Reply-To: <586460@nixpkgs.nixlore.dev>
References: <586460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586460/commits/31869e263d620b6a7edfd99374aaf07524d2ebc6
X-GitHub-Login: maxxagent
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../pono/fix-partial-model-hex-values.patch   | 26 ++++++
 pkgs/by-name/po/pono/package.nix              | 87 +++++++++++++++++++
 2 files changed, 113 insertions(+)
 create mode 100644 pkgs/by-name/po/pono/fix-partial-model-hex-values.patch
 create mode 100644 pkgs/by-name/po/pono/package.nix

diff --git a/pkgs/by-name/po/pono/fix-partial-model-hex-values.patch b/pkgs/by-name/po/pono/fix-partial-model-hex-values.patch
new file mode 100644
index 000000000000..f07ef5d7004c
--- /dev/null
+++ b/pkgs/by-name/po/pono/fix-partial-model-hex-values.patch
@@ -0,0 +1,26 @@
+diff --git a/utils/partial_model.cpp b/utils/partial_model.cpp
+index 8f51e973..0801f25a 100644
+--- a/utils/partial_model.cpp
++++ b/utils/partial_model.cpp
+@@ -153,7 +153,7 @@ static inline bool is_all_zero(const std::string & s)
+   if (s == "true") return false;
+   if (s == "false") return true;
+   assert(s.length() > 2);
+-  if (s.substr(0, 2) == "#b") {
++  if (s.substr(0, 2) == "#b" || s.substr(0, 2) == "#x") {
+     for (auto pos = s.begin() + 2; pos != s.end(); ++pos)
+       if (*pos != '0') return false;
+     return true;
+@@ -172,6 +172,12 @@ static inline bool is_all_one(const std::string & s, uint64_t w)
+   if (s == "false") return false;
+ 
+   assert(s.length() > 2);
++  if (s.substr(0, 2) == "#x") {
++    if ((s.length() - 2) * 4 != w) return false;
++    for (auto pos = s.begin() + 2; pos != s.end(); ++pos)
++      if (*pos != 'f' && *pos != 'F') return false;
++    return true;
++  }
+   if (s.substr(0, 2) == "#b") {
+     assert(s.length() - 2 <= w);
+     if (s.length() - 2 < w)  // if it has fewer zeros
diff --git a/pkgs/by-name/po/pono/package.nix b/pkgs/by-name/po/pono/package.nix
new file mode 100644
index 000000000000..9cc7c1c5fcb1
--- /dev/null
+++ b/pkgs/by-name/po/pono/package.nix
@@ -0,0 +1,87 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  ninja,
+  pkg-config,
+  bison,
+  flex,
+  smt-switch,
+  btor2tools,
+  gmp,
+  fmt,
+  gtest,
+}:
+
+stdenv.mkDerivation {
+  pname = "pono";
+  version = "2.0.0-unstable-2026-09-20";
+
+  # This snapshot uses the post-v1.1.6 CMake interface but predates the
+  # smt-switch API updates that require cvc5 >= 1.4.0 on current main.
+  src = fetchFromGitHub {
+    owner = "stanford-centaur";
+    repo = "pono";
+    rev = "fa7f8ced98d624a733166f9915dd5cd20b4f9a27";
+    hash = "sha256-rKiL844Y/BFR/H43kkB3QmglHSd/0gCyE4X4DoTnJaw=";
+  };
+
+  # Z3 prints byte-sized bitvectors as #xNN. Recognize hexadecimal zero
+  # and all-ones values when extracting a sound partial-model cube.
+  patches = [ ./fix-partial-model-hex-values.patch ];
+
+  strictDeps = true;
+  nativeBuildInputs = [
+    cmake
+    ninja
+    pkg-config
+    bison
+    flex
+  ];
+  # FlexLexer.h is a target-side header as well as flex being a build tool.
+  buildInputs = [
+    smt-switch
+    btor2tools
+    gmp
+    fmt
+    flex
+  ];
+  checkInputs = [ gtest ];
+
+  postPatch = ''
+    # btor2tools.dev installs include/btor2parser/btor2parser.h, not
+    # include/btor2parser.h. The find module clears its cache, so fix its search.
+    substituteInPlace cmake/FindBtor2Tools.cmake \
+      --replace-fail "find_path(Btor2Tools_INCLUDE_DIR NAMES btor2parser.h)" \
+        "find_path(Btor2Tools_INCLUDE_DIR NAMES btor2parser.h PATH_SUFFIXES btor2parser)"
+  '';
+
+  cmakeFlags = [
+    "-DPONO_LIB_TYPE=SHARED"
+    "-DPONO_STATIC_EXEC=NO"
+    "-DWITH_Z3=ON"
+    "-DSYSTEM_GTEST=ON"
+    "-DFETCHCONTENT_FULLY_DISCONNECTED=ON"
+    "-DSmtSwitch_ROOT=${smt-switch}"
+    "-DBtor2Tools_ROOT=${lib.getDev btor2tools}"
+    "-DCMAKE_INSTALL_RPATH_USE_LINK_PATH=ON"
+  ];
+
+  doCheck = true;
+  # Tests are EXCLUDE_FROM_ALL; the upstream check target builds them first.
+  checkTarget = "check";
+  preCheck = ''
+    export CTEST_OUTPUT_ON_FAILURE=1
+    export CTEST_PARALLEL_LEVEL=$NIX_BUILD_CORES
+  '';
+
+  meta = {
+    description = "SMT-based model checker";
+    homepage = "https://github.com/stanford-centaur/pono";
+    license = lib.licenses.bsd3;
+    mainProgram = "pono";
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ mjliiii ];
+  };
+}
