From: =?utf-8?q?=C4=B0lkecan_Bozdo=C4=9Fan?= <ilkecan@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libffi-wasm: init at 20260905
Date: Tue, 08 Sep 2026 22:46:22 +0000
Message-ID: <561449.patch.fc3466c141ac@nixpkgs.nixlore.dev>
In-Reply-To: <561449@nixpkgs.nixlore.dev>
References: <561449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561449/commits/fc3466c141ac42a339b98b7e79b7f7e873f92aa0
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libffi-wasm/package.nix | 107 ++++++++++++++++++++++++
 pkgs/by-name/li/libffi-wasm/test.nix    |  33 ++++++++
 pkgs/top-level/all-packages.nix         |  10 ++-
 3 files changed, 149 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/by-name/li/libffi-wasm/package.nix
 create mode 100644 pkgs/by-name/li/libffi-wasm/test.nix

diff --git a/pkgs/by-name/li/libffi-wasm/package.nix b/pkgs/by-name/li/libffi-wasm/package.nix
new file mode 100644
index 000000000000..857d3efa5a47
--- /dev/null
+++ b/pkgs/by-name/li/libffi-wasm/package.nix
@@ -0,0 +1,107 @@
+{
+  lib,
+  buildPackages,
+  callPackage,
+  clang-tools,
+  fetchFromGitLab,
+  stdenv,
+  testers,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "libffi-wasm";
+  version = "20260905";
+
+  src = fetchFromGitLab {
+    domain = "gitlab.haskell.org";
+    owner = "haskell-wasm";
+    repo = "libffi-wasm";
+    tag = finalAttrs.version;
+    hash = "sha256-VBsLHSWoq32qwuQOR1dkPIMm3gJiNwThpjEMR4CGOf0=";
+  };
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  outputs = [
+    "out"
+    "dev"
+  ];
+
+  nativeBuildInputs = [
+    (buildPackages.haskellPackages.ghcWithPackages (p: [
+      p.async
+      p.language-c
+    ]))
+    clang-tools
+  ];
+
+  env.NIX_CFLAGS_COMPILE = toString [
+    "-Wall"
+    "-Wextra"
+    "-mcpu=mvp"
+    "-Oz"
+    "-DNDEBUG"
+    "-Icbits"
+  ];
+
+  dontConfigure = true;
+
+  buildPhase = ''
+    runHook preBuild
+
+    runghc -isrc app/Main.hs
+
+    for f in cbits/*.c; do
+      $CC -c "$f" -o "''${f%.c}.o"
+    done
+    $AR rcs libffi.a cbits/*.o
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm444 -t "$dev/include" cbits/*.h
+    install -Dm444 -t "$out/lib" libffi.a
+
+    mkdir -p "$dev/lib/pkgconfig"
+    cat > "$dev/lib/pkgconfig/libffi.pc" <<EOF
+    prefix=$out
+    libdir=\''${prefix}/lib
+    includedir=$dev/include
+
+    Name: libffi-wasm
+    Description: ${finalAttrs.meta.description}
+    Version: ${finalAttrs.version}
+    Libs: -L\''${libdir} -lffi
+    Cflags: -I\''${includedir}
+    EOF
+
+    runHook postInstall
+  '';
+
+  passthru = {
+    tests = {
+      pkg-config = testers.hasPkgConfigModules { package = finalAttrs.finalPackage; };
+      upstream = callPackage ./test.nix { libffi-wasm = finalAttrs.finalPackage; };
+    };
+    updateScript = buildPackages.nix-update-script { };
+  };
+
+  meta = {
+    description = "Limited implementation of libffi for wasm32";
+    longDescription = ''
+      A limited libffi implementation for wasm32. Supports up to 4 arguments
+      and 16 closures per function type. Structures and variadic functions are
+      unsupported. The closure API differs from upstream libffi.
+    '';
+    homepage = "https://gitlab.haskell.org/haskell-wasm/libffi-wasm";
+    changelog = "https://gitlab.haskell.org/haskell-wasm/libffi-wasm/-/tags/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ ilkecan ];
+    platforms = [ "wasm32-wasip1" ];
+    pkgConfigModules = [ "libffi" ];
+  };
+})
diff --git a/pkgs/by-name/li/libffi-wasm/test.nix b/pkgs/by-name/li/libffi-wasm/test.nix
new file mode 100644
index 000000000000..a213258da922
--- /dev/null
+++ b/pkgs/by-name/li/libffi-wasm/test.nix
@@ -0,0 +1,33 @@
+{
+  buildPackages,
+  libffi-wasm,
+  stdenv,
+}:
+
+buildPackages.runCommand "libffi-wasm-upstream-tests"
+  {
+    strictDeps = true;
+    __structuredAttrs = true;
+
+    nativeBuildInputs = [
+      stdenv.cc
+      buildPackages.wasmtime
+    ];
+
+    buildInputs = [
+      libffi-wasm
+    ];
+
+    env = {
+      NIX_CFLAGS_COMPILE = "-mcpu=mvp";
+      NIX_LDFLAGS = "-lffi";
+    };
+  }
+  ''
+    cp -r ${libffi-wasm.src}/cbits_test cbits_test
+    pushd cbits_test
+    chmod +w .
+    HOME=$TMPDIR ./test.sh
+    popd
+    touch $out
+  ''
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c4e905968199..062fb35558fb 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5944,7 +5944,15 @@ with pkgs;
   # merged upstream. This is needed by some packages (such as cffi).
   #
   # `libffiReal` is provided in case the upstream libffi package is needed on Darwin instead of the fork.
-  libffi = if stdenv.hostPlatform.isDarwin then darwin.libffi else libffiReal;
+  #
+  # wasm32-wasi uses a limited libffi implementation because upstream libffi's wasm backend requires Emscripten.
+  libffi =
+    if stdenv.hostPlatform.isDarwin then
+      darwin.libffi
+    else if stdenv.hostPlatform.isWasi && stdenv.hostPlatform.is32bit then
+      libffi-wasm
+    else
+      libffiReal;
 
   # https://git.gnupg.org/cgi-bin/gitweb.cgi?p=libgpg-error.git;a=blob;f=README;h=fd6e1a83f55696c1f7a08f6dfca08b2d6b7617ec;hb=70058cd9f944d620764e57c838209afae8a58c78#l118
   libgpg-error-gen-posix-lock-obj = libgpg-error.override {
