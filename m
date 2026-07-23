From: "daspk04" <dpratyush.k@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] liteparse: 1.5.3 -> 2.8.0
Date: Thu, 23 Jul 2026 20:29:04 +0000
Message-ID: <545013.patch.be5fab7fd396@nixpkgs.nixlore.dev>
In-Reply-To: <545013@nixpkgs.nixlore.dev>
References: <545013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545013/commits/be5fab7fd396a9efa95ededb1c86b00ef270f29e
X-GitHub-Login: daspk04
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/liteparse/package.nix | 140 +++++++++++++++++++++++---
 1 file changed, 124 insertions(+), 16 deletions(-)

diff --git a/pkgs/by-name/li/liteparse/package.nix b/pkgs/by-name/li/liteparse/package.nix
index a4604dea1218..9545faedc614 100644
--- a/pkgs/by-name/li/liteparse/package.nix
+++ b/pkgs/by-name/li/liteparse/package.nix
@@ -1,39 +1,144 @@
 {
   lib,
+  stdenv,
+  rustPlatform,
   fetchFromGitHub,
-  buildNpmPackage,
-  makeBinaryWrapper,
+  fetchurl,
+  cmake,
+  makeWrapper,
   nix-update-script,
+  openssl,
+  pkg-config,
   versionCheckHook,
+  writableTmpDirAsHomeHook,
+  leptonica,
   tesseract,
 }:
 
-buildNpmPackage (finalAttrs: {
+let
+  # Keep in sync with PDFIUM_RELEASE_TAG in upstream:
+  # https://github.com/run-llama/liteparse/blob/main/crates/pdfium-sys/build.rs#L6
+  pdfium =
+    let
+      asset =
+        {
+          "x86_64-linux" = "pdfium-linux-x64";
+          "aarch64-linux" = "pdfium-linux-arm64";
+        }
+        .${stdenv.hostPlatform.system};
+
+      hash =
+        {
+          "pdfium-linux-x64" = "sha256-r5byH9jp1TlVAT2tHRewA9ASACXnh7fOYRpoXVcodZQ=";
+          "pdfium-linux-arm64" = "sha256-6B7ER90ACX6y/CbP+IvlPqMhSVcRpDr56ntQvr3qkiY=";
+        }
+        .${asset};
+    in
+    stdenv.mkDerivation {
+      pname = "pdfium";
+      version = "chromium-7897";
+
+      __structuredAttrs = true;
+      strictDeps = true;
+
+      src = fetchurl {
+        url = "https://github.com/run-llama/pdfium-binaries/releases/download/chromium%2F7897/${asset}.tgz";
+        inherit hash;
+      };
+
+      unpackPhase = ''
+        mkdir source
+        tar -xzf $src -C source
+      '';
+      sourceRoot = "source";
+
+      installPhase = ''
+        cp -r . $out
+      '';
+    };
+
+  # Reuse the same upstream sources as the nixpkgs leptonica/tesseract packages
+  # so versions stay in sync without separate pins in this expression.
+  leptonicaSrc = leptonica.src;
+  tesseractSrc = tesseract.tesseractBase.src;
+in
+rustPlatform.buildRustPackage (finalAttrs: {
   pname = "liteparse";
-  version = "1.5.3";
+  version = "2.8.0";
 
   src = fetchFromGitHub {
     owner = "run-llama";
     repo = "liteparse";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-hbCD9kXuI3Zh4S69FCXtNQxVFWpP172YwJ95BY/INBw=";
+    tag = "crates-v${finalAttrs.version}";
+    hash = "sha256-s6NWlr1zHfnZer31fxUZcitHpjZeQpWmQMgB1Myq+qs=";
   };
 
-  npmDepsHash = "sha256-KhtwPl1J9ZZMT9xT5bQJjPa3fYTvi9oRnxijCm0o+2c=";
-  npmBuildScript = "build";
+  postPatch = ''
+    mkdir -p .tesseract-rs/third_party
+    ln -s ${leptonicaSrc} .tesseract-rs/third_party/leptonica
+    ln -s ${tesseractSrc} .tesseract-rs/third_party/tesseract
+
+    # tesseract-rs builds leptonica/tesseract via cmake and expects libraries under
+    # lib/, while newer upstream sources may install to lib64 on some platforms.
+    tesseractRsBuildRs=$(echo "$cargoDepsCopy"/source-registry-*/tesseract-rs-*/build.rs)
+    substituteInPlace "$tesseractRsBuildRs" \
+      --replace-fail \
+        '.define("CMAKE_INSTALL_PREFIX", &leptonica_install_dir)' \
+        '.define("CMAKE_INSTALL_PREFIX", &leptonica_install_dir)
+                    .define("CMAKE_INSTALL_LIBDIR", "lib")' \
+      --replace-fail \
+        '.define("CMAKE_INSTALL_PREFIX", &tesseract_install_dir)' \
+        '.define("CMAKE_INSTALL_PREFIX", &tesseract_install_dir)
+                    .define("CMAKE_INSTALL_LIBDIR", "lib")'
+  '';
+
+  nativeBuildInputs = [
+    cmake
+    makeWrapper
+    pkg-config
+    writableTmpDirAsHomeHook
+  ];
+
+  buildInputs = [
+    openssl
+    tesseract
+  ];
+
+  cargoHash = "sha256-0rqhhTsL0Jft13KxhFUzCPIHV5qVt3FKZxne8/Ek3Zk=";
+  cargoBuildFlags = [
+    "--package"
+    "liteparse"
+  ];
+  cargoInstallFlags = [
+    "--path"
+    "crates/liteparse"
+  ];
+  doCheck = false;
 
-  nativeBuildInputs = [ makeBinaryWrapper ];
+  preBuild = ''
+    mkdir -p "$HOME/.tesseract-rs"
+    cp -rL .tesseract-rs/third_party "$HOME/.tesseract-rs/"
+    chmod -R u+w "$HOME/.tesseract-rs"
+    mkdir -p "$HOME/.tesseract-rs/tessdata"
+    cp ${tesseract.languages.eng} "$HOME/.tesseract-rs/tessdata/eng.traineddata"
+    cp ${tesseract.languages.tur} "$HOME/.tesseract-rs/tessdata/tur.traineddata"
+  '';
+
+  env = {
+    OPENSSL_NO_VENDOR = true;
+    PDFIUM_INCLUDE_PATH = "${pdfium}/include";
+    PDFIUM_LIB_PATH = "${pdfium}/lib";
+  };
 
   postInstall = ''
     wrapProgram $out/bin/lit \
+      --set PDFIUM_LIB_PATH "${pdfium}/lib" \
       --set TESSDATA_PREFIX "${tesseract}/share/tessdata"
   '';
 
-  # https://github.com/run-llama/liteparse/blob/270d558441fefdc4a53da258c5ee0cf9d5881286/package-lock.json#L3
-  # lock file needs to be updated
-  #  nativeInstallCheckInputs = [
-  #    versionCheckHook
-  #  ];
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
   doInstallCheck = true;
 
   passthru.updateScript = nix-update-script { };
@@ -41,10 +146,13 @@ buildNpmPackage (finalAttrs: {
   meta = {
     description = "Fast and lightweight document parser by LlamaIndex";
     homepage = "https://github.com/run-llama/liteparse";
-    changelog = "https://github.com/run-llama/liteparse/blob/${finalAttrs.src.tag}/CHANGELOG.md";
+    changelog = "https://github.com/run-llama/liteparse/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ daspk04 ];
-    platforms = lib.platforms.all;
+    platforms = [
+      "x86_64-linux"
+      "aarch64-linux"
+    ];
     mainProgram = "lit";
   };
 })
