From: "hanna" <me@hanna.lol>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] jacket: init at 0.44.0
Date: Thu, 03 Dec 2026 01:05:01 +0000
Message-ID: <596871.patch.1673f8f27889@nixpkgs.nixlore.dev>
In-Reply-To: <596871@nixpkgs.nixlore.dev>
References: <596871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596871/commits/1673f8f2788901cccbc365bcafa22029f8e72c5f
X-GitHub-Login: hqnna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ja/jacket/package.nix | 130 +++++++++++++++++++++++++++++
 1 file changed, 130 insertions(+)
 create mode 100644 pkgs/by-name/ja/jacket/package.nix

diff --git a/pkgs/by-name/ja/jacket/package.nix b/pkgs/by-name/ja/jacket/package.nix
new file mode 100644
index 000000000000..66e8e3be14f6
--- /dev/null
+++ b/pkgs/by-name/ja/jacket/package.nix
@@ -0,0 +1,130 @@
+{
+  lib,
+  stdenv,
+  rustPlatform,
+  fetchFromGitHub,
+  llvmPackages_23,
+  makeWrapper,
+  curl,
+  git,
+  libffi,
+  libxml2,
+  ncurses,
+  pkg-config,
+  sqlite,
+  zlib,
+  zstd,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "jacket";
+  version = "0.44.0";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "matteopolak";
+    repo = "jacket";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-fsNuhbCCJ39/kH6FhqgTfuaXDypEhx3neEotRNB8VKU=";
+  };
+
+  cargoHash = "sha256-k6n8YQMNCR1CJiWtuL3wcca6fXH9T4EAN5DTTXn7ngw=";
+
+  # Cargo's dependency-age policy needs crates.io; dependencies are vendored here.
+  postPatch = ''
+    rm .cargo/config.toml
+  '';
+
+  cargoBuildFlags = [
+    "-p"
+    "jacket"
+    "-p"
+    "jaic-cli"
+    "-p"
+    "jai-language-server"
+    "-p"
+    "jailint"
+  ];
+
+  nativeBuildInputs = [
+    llvmPackages_23.llvm.dev
+    makeWrapper
+    pkg-config
+  ];
+
+  buildInputs = [
+    llvmPackages_23.llvm
+    libffi
+    libxml2
+    ncurses
+    sqlite
+    zlib
+    zstd
+  ];
+
+  env.LLVM_SYS_231_PREFIX = "${llvmPackages_23.llvm.dev}";
+
+  # Integration tests require additional host toolchains and native libraries.
+  doCheck = false;
+
+  # cargo-auditable incorrectly passes jaic-cli's mimalloc feature to jailint.
+  auditable = false;
+
+  postInstall = ''
+    mkdir -p $out/share/jacket
+    cp -r stdlib $out/share/jacket/
+    find $out/share/jacket/stdlib -type d -name tests -prune -exec rm -rf {} +
+
+    for tool in jacket jaic jailsp jailint; do
+      wrapProgram "$out/bin/$tool" \
+        --set-default JAIC_STDLIB "$out/share/jacket/stdlib" \
+        --set-default JAI_LIBCLANG "${lib.getLib llvmPackages_23.libclang}/lib/libclang${stdenv.hostPlatform.extensions.sharedLibrary}" \
+        ${lib.optionalString stdenv.hostPlatform.isDarwin "--set-default JAIC_LINKER ${stdenv.cc}/bin/cc"} \
+        --suffix PATH : ${
+          lib.makeBinPath (
+            [
+              stdenv.cc
+              stdenv.cc.bintools
+              curl
+              git
+            ]
+            ++ lib.optional stdenv.hostPlatform.isDarwin llvmPackages_23.llvm
+          )
+        }
+    done
+
+    # Bootstrap the Jai formatter with the installed compiler.
+    export JAIC_CACHE_DIR=$TMPDIR/jaic-cache
+    $out/bin/jaic jaifmt/main.jai -O2 -no_debug_info -exe $out/bin/jaifmt
+  '';
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Unofficial Jai toolchain with a compiler, language server, formatter, linter and project manager";
+    homepage = "https://github.com/matteopolak/jacket";
+    changelog = "https://github.com/matteopolak/jacket/blob/v${finalAttrs.version}/CHANGELOG.md";
+    license =
+      with lib.licenses;
+      AND [
+        agpl3Plus # Compiler and tools
+        (OR [
+          mit
+          asl20
+        ]) # Standard library
+      ];
+    maintainers = [ lib.maintainers.hqnna ];
+    mainProgram = "jacket";
+    platforms = [
+      "aarch64-darwin"
+      "aarch64-linux"
+      "x86_64-linux"
+    ];
+  };
+})
