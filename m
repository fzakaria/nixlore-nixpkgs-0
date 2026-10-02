From: "Kieran Hannigan" <overyonderstudios@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] rakec: init at 0.7.0
Date: Fri, 02 Oct 2026 02:46:16 +0000
Message-ID: <569269.patch.a971d15c8743@nixpkgs.nixlore.dev>
In-Reply-To: <569269@nixpkgs.nixlore.dev>
References: <569269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569269/commits/a971d15c8743ff48390f744af774d9d80ccb5ac6
X-GitHub-Login: KaiStarkk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (GPT-6)
Assisted-by: Codex (GPT-5)
Assisted-by: Codex GPT-6.1 Sol
---
 pkgs/by-name/ra/rakec/package.nix | 103 ++++++++++++++++++++++++++++++
 1 file changed, 103 insertions(+)
 create mode 100644 pkgs/by-name/ra/rakec/package.nix

diff --git a/pkgs/by-name/ra/rakec/package.nix b/pkgs/by-name/ra/rakec/package.nix
new file mode 100644
index 000000000000..8faae1f499c2
--- /dev/null
+++ b/pkgs/by-name/ra/rakec/package.nix
@@ -0,0 +1,103 @@
+{
+  lib,
+  fetchFromGitHub,
+  ocamlPackages,
+  makeWrapper,
+  binutils,
+  gcc,
+  llvmPackages,
+  pkgsCross,
+  runCommand,
+  stdenv,
+  testers,
+}:
+
+ocamlPackages.buildDunePackage (finalAttrs: {
+  __structuredAttrs = true;
+  pname = "rakec";
+  version = "0.7.0";
+  dunePackages = [ "rake" ];
+  minimalOCamlVersion = "5.1";
+
+  src = fetchFromGitHub {
+    owner = "rakelang";
+    repo = "rake";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-gxw4vlbFjdsqDu//jyou6gOmyaesWH2FNoDfP4000ZU=";
+  };
+
+  nativeBuildInputs = [
+    ocamlPackages.menhir
+    ocamlPackages.js_of_ocaml-compiler
+    makeWrapper
+  ];
+  buildInputs = with ocamlPackages; [
+    ppx_deriving
+    js_of_ocaml
+    js_of_ocaml-ppx
+    cmdliner
+  ];
+
+  separateDebugInfo = true;
+
+  doCheck = true;
+  nativeCheckInputs = [
+    binutils
+    pkgsCross.aarch64-multiplatform.buildPackages.binutils-unwrapped
+    llvmPackages.clang-unwrapped
+    llvmPackages.llvm
+  ];
+  preBuild = ''
+    export XDG_CACHE_HOME="$TMPDIR/dune-cache"
+  '';
+  postCheck = ''
+    dune build -p rake -j "$NIX_BUILD_CORES" @runtest-native @runtest-wasm
+  '';
+
+  postFixup = ''
+    wrapProgram $out/bin/rakec \
+      --prefix PATH : ${
+        lib.makeBinPath [
+          binutils
+          gcc
+          pkgsCross.aarch64-multiplatform.buildPackages.binutils
+          pkgsCross.aarch64-multiplatform.stdenv.cc
+          llvmPackages.clang-unwrapped
+          llvmPackages.llvm
+          llvmPackages.lld
+        ]
+      } \
+      --set-default RAKE_WASM_CFLAGS "-isystem ${pkgsCross.wasi32.wasilibc.dev}/include"
+  '';
+
+  passthru.tests = {
+    version = testers.testVersion {
+      package = finalAttrs.finalPackage;
+    };
+    backends =
+      runCommand "rakec-installed-backends-${finalAttrs.version}"
+        {
+          nativeBuildInputs = [ finalAttrs.finalPackage ];
+        }
+        ''
+          rakec --verify-native --target wasm-simd128 -o wasm.o ${finalAttrs.src}/demo/safe-root/safe_root.rk
+          rakec --verify-native --target aarch64-neon -o neon.o ${finalAttrs.src}/demo/safe-root/safe_root.rk
+          ${lib.optionalString stdenv.hostPlatform.isx86_64 ''
+            for target in x86-sse2 x86-avx2 x86-avx512; do
+              rakec --verify-native --target "$target" -o "$target.o" ${finalAttrs.src}/demo/safe-root/safe_root.rk
+            done
+          ''}
+          touch "$out"
+        '';
+  };
+
+  meta = {
+    description = "Vector-first programming language for predictable SIMD";
+    homepage = "https://rake-lang.org";
+    changelog = "https://github.com/rakelang/rake/blob/v${finalAttrs.version}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ kaistarkk ];
+    mainProgram = "rakec";
+    platforms = lib.platforms.linux;
+  };
+})
