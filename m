From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/28] stdenv: suppress libtool global finish commands
Date: Fri, 24 Jul 2026 02:02:38 +0000
Message-ID: <545092.patch.0b67a255065c@nixpkgs.nixlore.dev>
In-Reply-To: <545092@nixpkgs.nixlore.dev>
References: <545092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545092/commits/0b67a255065c302d5fbaed9d3184678c9335092d
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Skip libtool loader-cache and global-registration commands while preserving sysroot cleanup and source directory permissions.

Assisted-by: Codex
---
 pkgs/stdenv/generic/setup.sh |  36 +++++++++
 pkgs/test/stdenv/default.nix |   6 ++
 pkgs/test/stdenv/libtool.nix | 147 +++++++++++++++++++++++++++++++++++
 3 files changed, 189 insertions(+)
 create mode 100644 pkgs/test/stdenv/libtool.nix

diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
index eed3f63d6144..e9e6caa3390c 100644
--- a/pkgs/stdenv/generic/setup.sh
+++ b/pkgs/stdenv/generic/setup.sh
@@ -1409,6 +1409,27 @@ patchPhase() {
 }
 
 
+fixLibtoolFinish() {
+    # Libtool installs library symlinks itself. Skip its extra ldconfig or
+    # global-library registration commands, preserving .la sysroot cleanup.
+    if grep -Fq 'if test -n "$finish_cmds$finish_eval"' "$1"; then
+        local directory mode= status=0
+        directory=$(dirname -- "$1")
+        # Out-of-source builds may seal the sources before configuring. Keep
+        # sed -i's symlink replacement semantics and restore directory permissions.
+        if [[ ! -w "$directory" ]]; then
+            mode=$(stat -L -c '%a' "$directory") || return
+            chmod u+w "$directory" || return
+        fi
+        sed -i "$1" -e 's^if test -n "$finish_cmds$finish_eval"^if false^' || status=$?
+        if [[ -n "${mode:-}" ]]; then
+            chmod "$mode" "$directory" || return
+        fi
+        return "$status"
+    fi
+}
+
+
 fixLibtool() {
     local search_path
     for flag in $NIX_LDFLAGS; do
@@ -1422,10 +1443,12 @@ fixLibtool() {
     sed -i "$1" \
         -e "s^eval \(sys_lib_search_path=\).*^\1'${search_path:-}'^" \
         -e 's^eval sys_lib_.+search_path=.*^^'
+    fixLibtoolFinish "$1"
 }
 
 
 configurePhase() {
+    local configureSourceRoot=$PWD
     runHook preConfigure
 
     # set to empty if unset
@@ -1443,6 +1466,19 @@ configurePhase() {
             fixLibtool "$i"
         done
 
+        # Earlier phases may enter a subdirectory whose Libtool auxiliary files
+        # are in its parent. Cover the build tree, plus the original directory
+        # for interactive sources outside NIX_BUILD_TOP. Keep search-path fixes
+        # scoped to the current directory as before.
+        local libtoolSourceRoot
+        for libtoolSourceRoot in "${NIX_BUILD_TOP:-}" "$configureSourceRoot"; do
+            if [[ -d "$libtoolSourceRoot" && ! "$libtoolSourceRoot" -ef . ]]; then
+                find "$libtoolSourceRoot"/. -iname "ltmain.sh" -print0 | while IFS='' read -r -d '' i; do
+                    fixLibtoolFinish "$i"
+                done
+            fi
+        done
+
         # replace `/usr/bin/file` with `file` in any `configure`
         # scripts with vendored libtool code.  Preserve mtimes to
         # prevent some packages (e.g. libidn2) from spontaneously
diff --git a/pkgs/test/stdenv/default.nix b/pkgs/test/stdenv/default.nix
index a9d7d338c209..2c89c47ab6c8 100644
--- a/pkgs/test/stdenv/default.nix
+++ b/pkgs/test/stdenv/default.nix
@@ -240,6 +240,12 @@ let
 in
 
 {
+  libtool = import ./libtool.nix {
+    stdenv = bootStdenv;
+    inherit (earlyPkgs) autoreconfHook;
+    inherit lib;
+  };
+
   # tests for hooks in `stdenv.defaultNativeBuildInputs`
   hooks = lib.recurseIntoAttrs (
     import ./hooks.nix {
diff --git a/pkgs/test/stdenv/libtool.nix b/pkgs/test/stdenv/libtool.nix
new file mode 100644
index 000000000000..bffeea063fd6
--- /dev/null
+++ b/pkgs/test/stdenv/libtool.nix
@@ -0,0 +1,147 @@
+{
+  stdenv,
+  autoreconfHook,
+  lib,
+  outOfSource ? false,
+  readOnlySource ? false,
+  parentAuxiliary ? false,
+}:
+
+assert readOnlySource -> outOfSource;
+assert parentAuxiliary -> outOfSource && !readOnlySource;
+
+stdenv.mkDerivation (
+  {
+    name = "test-libtool-finishing${lib.optionalString outOfSource "-out-of-source"}${lib.optionalString readOnlySource "-readonly"}${lib.optionalString parentAuxiliary "-parent-auxiliary"}";
+
+    nativeBuildInputs = [ autoreconfHook ];
+
+    unpackPhase = ''
+      mkdir source
+      cd source
+      cat > configure.ac <<'EOF'
+      AC_INIT([libtool-finishing-test], [1])
+      ${lib.optionalString parentAuxiliary "AC_CONFIG_AUX_DIR([..])"}
+      AM_INIT_AUTOMAKE([foreign])
+      AC_PROG_CC
+      LT_INIT
+      AC_CONFIG_FILES([Makefile])
+      AC_OUTPUT
+      EOF
+      cat > Makefile.am <<'EOF'
+      lib_LTLIBRARIES = libalpha.la libbeta.la
+      libalpha_la_SOURCES = alpha.c
+      libalpha_la_LDFLAGS = -version-info 1:0:0
+      libbeta_la_SOURCES = beta.c
+      libbeta_la_LIBADD = libalpha.la
+      libbeta_la_LDFLAGS = -version-info 1:0:0
+      bin_PROGRAMS = consumer
+      consumer_SOURCES = consumer.c
+      consumer_LDADD = libbeta.la
+      EOF
+      echo 'int alpha(void) { return 40; }' > alpha.c
+      echo 'int alpha(void); int beta(void) { return alpha() + 2; }' > beta.c
+      echo 'int beta(void); int main(void) { return beta() != 42; }' > consumer.c
+      ${lib.optionalString parentAuxiliary ''
+        sourceRoot=$PWD
+        mkdir subproject
+        mv configure.ac Makefile.am alpha.c beta.c consumer.c subproject/
+      ''}
+    '';
+
+    preConfigure = lib.optionalString outOfSource ''
+      libtoolSource=$PWD
+      ${lib.optionalString readOnlySource ''
+        # A source symlink must be replaced without changing its external target.
+        cp ltmain.sh ../original-ltmain.sh
+        chmod a-w ../original-ltmain.sh
+        sha256sum ../original-ltmain.sh > ../original-ltmain.sha256
+        rm ltmain.sh
+        ln -s ../original-ltmain.sh ltmain.sh
+        chmod -R a-w .
+        libtoolSourceMode=$(stat -c '%a' .)
+        libtoolTemplateMode=$(stat -L -c '%a' ltmain.sh)
+      ''}
+      configureScript="$PWD/configure"
+      mkdir ${if parentAuxiliary then "../../build" else "../build"}
+      cd ${if parentAuxiliary then "../../build" else "../build"}
+    '';
+
+    postConfigure = ''
+      ${lib.optionalString parentAuxiliary ''
+        # Confirm configure used the parent template, not another generated copy.
+        test ! -e "$sourceRoot/ltmain.sh"
+        grep -Fq '# nixpkgs-libtool-parent-auxiliary-fixture' libtool
+      ''}
+      ${lib.optionalString readOnlySource ''
+        test ! -L "$libtoolSource/ltmain.sh"
+        test "$(stat -c '%a' "$libtoolSource")" = "$libtoolSourceMode"
+        test "$(stat -c '%a' "$libtoolSource/ltmain.sh")" = "$libtoolTemplateMode"
+        sha256sum --check ../original-ltmain.sha256
+      ''}
+      # Exercise both platform-finishing mechanisms without running system tools.
+      sed -i libtool \
+        -e "s|^finish_cmds=.*|finish_cmds='touch $PWD/finish-cmds-ran'|" \
+        -e "s|^finish_eval=.*|finish_eval='touch $PWD/finish-eval-ran'|"
+      grep -q '^finish_cmds=.*finish-cmds-ran' libtool
+      grep -q '^finish_eval=.*finish-eval-ran' libtool
+    '';
+
+    postInstall = ''
+      test ! -e finish-cmds-ran
+      test ! -e finish-eval-ran
+      test -L "$out/lib/libalpha.so"
+      test -L "$out/lib/libbeta.so"
+      test -e "$out/lib/libalpha.so"
+      test -e "$out/lib/libbeta.so"
+
+      # Finish also cleans sysroot references in .la files. Preserve that operation.
+      cp "$out/lib/libbeta.la" finish.la
+      sed -i finish.la -e "s|^dependency_libs=.*|dependency_libs=' -L=/lib /test-sysroot/lib/libalpha.la'|"
+      cp libtool finish-libtool
+      sed -i finish-libtool -e "s|^lt_sysroot=.*|lt_sysroot=/test-sysroot|"
+      bash ./finish-libtool --mode=finish finish.la
+      grep -q "^dependency_libs=' -L/lib /lib/libalpha.la'" finish.la
+      test ! -e finish-cmds-ran
+      test ! -e finish-eval-ran
+    '';
+
+    doInstallCheck = true;
+    installCheckPhase = ''
+      "$out/bin/consumer"
+    '';
+
+    passthru.tests = lib.optionalAttrs (!outOfSource) (
+      let
+        makeTest = options: import ./libtool.nix ({ inherit stdenv autoreconfHook lib; } // options);
+      in
+      {
+        outOfSource = makeTest { outOfSource = true; };
+        parentAuxiliary = makeTest {
+          outOfSource = true;
+          parentAuxiliary = true;
+        };
+        readOnlySource = makeTest {
+          outOfSource = true;
+          readOnlySource = true;
+        };
+      }
+    );
+
+    meta.platforms = lib.platforms.linux;
+  }
+  // lib.optionalAttrs parentAuxiliary {
+    # Mirror packages whose autoreconf phase descends into a subproject while
+    # AC_CONFIG_AUX_DIR keeps the generated Libtool template in its parent.
+    preAutoreconf = ''
+      sourceRoot=$(readlink -e ./subproject)
+      cd "$sourceRoot"
+    '';
+    postAutoreconf = ''
+      test -f ../ltmain.sh
+      test ! -e ./ltmain.sh
+      # Autoreconf may install a read-only template or a symlink into the store.
+      sed -i '$a# nixpkgs-libtool-parent-auxiliary-fixture' ../ltmain.sh
+    '';
+  }
+)
