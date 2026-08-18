From: "Yifei Sun" <ysun@hey.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.ocaml-solo5: init at 1.3.3
Date: Tue, 18 Aug 2026 14:59:07 +0000
Message-ID: <553960.patch.58751d0f35c4@nixpkgs.nixlore.dev>
In-Reply-To: <553960@nixpkgs.nixlore.dev>
References: <553960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553960/commits/58751d0f35c47897cd92db069d07fffea08a0b2b
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/ocaml-solo5/default.nix     | 154 ++++++++++++++++++
 .../ocaml-modules/ocaml-solo5/setup-hook.sh   |  25 +++
 pkgs/top-level/ocaml-packages.nix             |   4 +
 3 files changed, 183 insertions(+)
 create mode 100644 pkgs/development/ocaml-modules/ocaml-solo5/default.nix
 create mode 100644 pkgs/development/ocaml-modules/ocaml-solo5/setup-hook.sh

diff --git a/pkgs/development/ocaml-modules/ocaml-solo5/default.nix b/pkgs/development/ocaml-modules/ocaml-solo5/default.nix
new file mode 100644
index 000000000000..83913643d8f7
--- /dev/null
+++ b/pkgs/development/ocaml-modules/ocaml-solo5/default.nix
@@ -0,0 +1,154 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  buildDunePackage,
+  ocaml,
+  findlib,
+  fmt,
+  opam,
+  solo5,
+  target ?
+    if stdenv.targetPlatform.isx86_64 then
+      "x86_64-solo5-none-static"
+    else if stdenv.targetPlatform.isAarch64 then
+      "aarch64-solo5-none-static"
+    else
+      throw "ocaml-solo5 does not support ${stdenv.targetPlatform.system}",
+}:
+
+assert lib.asserts.assertOneOf "ocaml-solo5's ocaml version" ocaml.version [
+  "5.4.1"
+  "5.5.0"
+];
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "ocaml-solo5";
+  version = "1.3.3";
+
+  src = fetchFromGitHub {
+    owner = "mirage";
+    repo = "ocaml-solo5";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-/xUF98MPhjv9yRWoRDx2uIkCr2Furz1qUJexIxnHhI4=";
+  };
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [
+    findlib
+    ocaml
+    opam
+    solo5
+  ];
+
+  propagatedBuildInputs = [ solo5 ];
+
+  setupHook = ./setup-hook.sh;
+
+  # upstream uses `ocamlfind query ocaml-src` and patch with opatch
+  # override with `ocaml.src` and apply patches
+  postPatch = ''
+    mkdir ocaml
+    tar xf ${ocaml.src} -C ocaml --strip-components=1
+    version=$(head -n1 ocaml/VERSION)
+    if test -d "patches/$version"; then
+      for p in "patches/$version"/*; do
+        patch -d ocaml -p1 < "$p"
+      done
+    fi
+  '';
+
+  # stdenv exports these environment variables
+  # ocaml configure script allow env vars to override target tool detection
+  # which would produce incorrect cross compiler setup
+  # see install check below
+  preConfigure = ''
+    unset CC CXX LD AR AS NM OBJCOPY OBJDUMP RANLIB READELF SIZE STRINGS STRIP
+  '';
+
+  configureScript = "./configure.sh";
+  configureFlags = [ "--target=${target}" ];
+  # only have --prefix, --sysroot, --target, --othertoolprefix, --ocaml-configure-option
+  # don't allow stdenv configurePhase append autotools flags
+  dontAddDisableDepTrack = true;
+  dontAddStaticConfigureFlags = true;
+  configurePlatforms = [ ];
+
+  dontStrip = true;
+
+  enableParallelBuilding = true;
+
+  doCheck = true;
+  checkTarget = "test";
+
+  doInstallCheck = true;
+  installCheckPhase = ''
+    runHook preInstallCheck
+    $out/lib/ocaml-solo5/bin/ocamlopt.opt -config | grep "^c_compiler: .*-solo5-ocaml-"
+    runHook postInstallCheck
+  '';
+
+  passthru = {
+    inherit target;
+
+    tests =
+      let
+        example =
+          mode: attrs:
+          buildDunePackage (
+            {
+              pname = "ocaml-solo5-example-${mode}";
+              inherit (finalAttrs) version src;
+              sourceRoot = "${finalAttrs.src.name}/example";
+
+              __structuredAttrs = true;
+
+              nativeBuildInputs = [ finalAttrs.finalPackage ];
+
+              buildInputs = [ fmt ];
+
+              env.MODE = mode;
+
+              buildPhase = ''
+                runHook preBuild
+                dune build @default
+                runHook postBuild
+              '';
+
+              doCheck = true;
+              checkPhase = ''
+                runHook preCheck
+                dune build @runtest --display short
+                runHook postCheck
+              '';
+
+              installPhase = ''
+                runHook preInstall
+                install -D _build/solo5/hello.exe $out/hello.${mode}
+                runHook postInstall
+              '';
+            }
+            // attrs
+          );
+      in
+      {
+        example-spt = example "spt" { };
+        example-hvt = example "hvt" { requiredSystemFeatures = [ "kvm" ]; };
+      };
+  };
+
+  meta = {
+    description = "OCaml cross-compiler to the freestanding Solo5 backend";
+    homepage = "https://github.com/mirage/ocaml-solo5";
+    changelog = "https://raw.githubusercontent.com/mirage/ocaml-solo5/v${finalAttrs.version}/CHANGES.md";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.stepbrobd ];
+    teams = [ lib.teams.ngi ];
+    platforms = [
+      "aarch64-linux"
+      "x86_64-linux"
+    ];
+  };
+})
diff --git a/pkgs/development/ocaml-modules/ocaml-solo5/setup-hook.sh b/pkgs/development/ocaml-modules/ocaml-solo5/setup-hook.sh
new file mode 100644
index 000000000000..a4a15f866936
--- /dev/null
+++ b/pkgs/development/ocaml-modules/ocaml-solo5/setup-hook.sh
@@ -0,0 +1,25 @@
+# Expose solo5 findlib config for
+# `ocamlfind -toolchain solo5`
+# dune setup with solo5 toolchain
+# etc.
+
+exportSolo5FindlibConf() {
+    command -v ocamlfind >/dev/null || return 0
+
+    local confdir baseconf
+    baseconf="${OCAMLFIND_CONF:-$(ocamlfind printconf conf 2>/dev/null)}"
+    [ -e "$baseconf" ] || return 0
+
+    confdir="$(mktemp -d)"
+    mkdir -p "$confdir/findlib.conf.d"
+    cat "$baseconf" > "$confdir/findlib.conf"
+    cp "${baseconf%/*}/findlib.conf.d/"*.conf "$confdir/findlib.conf.d/" 2>/dev/null || true
+
+    sed -e "s|^path(solo5) = \"\(.*\)\"|path(solo5) = \"\1${OCAMLPATH:+:${OCAMLPATH%:}}\"|" \
+        "@out@/lib/findlib.conf.d/solo5.conf" \
+        > "$confdir/findlib.conf.d/solo5.conf"
+
+    export OCAMLFIND_CONF="$confdir/findlib.conf"
+}
+
+postHooks+=(exportSolo5FindlibConf)
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index 572353bc1f09..f145d8b8596f 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -1513,6 +1513,10 @@ let
 
         ocaml-sat-solvers = callPackage ../development/ocaml-modules/ocaml-sat-solvers { };
 
+        ocaml-solo5 = callPackage ../development/ocaml-modules/ocaml-solo5 {
+          inherit (pkgs) opam solo5;
+        };
+
         ocaml-syntax-shims = callPackage ../development/ocaml-modules/ocaml-syntax-shims { };
 
         ocaml-version = callPackage ../development/ocaml-modules/ocaml-version { };
