From: "Angelo Delefortrie" <angelo.delefortrie@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rauthy: init at 0.33.4
Date: Tue, 13 Jan 2026 18:16:57 +0000
Message-ID: <479769.patch.43ad34a7d152@nixpkgs.nixlore.dev>
In-Reply-To: <479769@nixpkgs.nixlore.dev>
References: <479769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479769/commits/43ad34a7d1521e519a18dde90fb18b01c204d400
X-GitHub-Login: angelodlfrtr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update pkgs/by-name/ra/rauthy/package.nix

Co-authored-by: Gergő Gutyina <gutyina.gergo.2@gmail.com>

Update pkgs/by-name/ra/rauthy/package.nix

Co-authored-by: Gergő Gutyina <gutyina.gergo.2@gmail.com>

Update pkgs/by-name/ra/rauthy/package.nix

Co-authored-by: Gergő Gutyina <gutyina.gergo.2@gmail.com>

Update pkgs/by-name/ra/rauthy/package.nix

Co-authored-by: Gergő Gutyina <gutyina.gergo.2@gmail.com>

Update pkgs/by-name/ra/rauthy/package.nix

Co-authored-by: Gergő Gutyina <gutyina.gergo.2@gmail.com>

 Add comments and fix
---
 ...e-files-inside-the-current-directory.patch |  15 ++
 pkgs/by-name/ra/rauthy/package.nix            | 128 ++++++++++++++++++
 2 files changed, 143 insertions(+)
 create mode 100644 pkgs/by-name/ra/rauthy/0001-build-svelte-files-inside-the-current-directory.patch
 create mode 100644 pkgs/by-name/ra/rauthy/package.nix

diff --git a/pkgs/by-name/ra/rauthy/0001-build-svelte-files-inside-the-current-directory.patch b/pkgs/by-name/ra/rauthy/0001-build-svelte-files-inside-the-current-directory.patch
new file mode 100644
index 000000000000..d733e58a7613
--- /dev/null
+++ b/pkgs/by-name/ra/rauthy/0001-build-svelte-files-inside-the-current-directory.patch
@@ -0,0 +1,15 @@
+diff --git a/frontend/svelte.config.js b/frontend/svelte.config.js
+index 397fe4d4..3a08f7a2 100644
+--- a/frontend/svelte.config.js
++++ b/frontend/svelte.config.js
+@@ -12,8 +12,8 @@ const config = {
+         },
+         adapter: adapter({
+             fallback: null,
+-            pages: '../templates/html',
+-            assets: '../static/v1',
++            pages: 'dist/templates/html',
++            assets: 'dist/static/v1',
+             precompress: true,
+             strict: true,
+         }),
diff --git a/pkgs/by-name/ra/rauthy/package.nix b/pkgs/by-name/ra/rauthy/package.nix
new file mode 100644
index 000000000000..c76eca31bb32
--- /dev/null
+++ b/pkgs/by-name/ra/rauthy/package.nix
@@ -0,0 +1,128 @@
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+  buildNpmPackage,
+  nix-update-script,
+  writableTmpDirAsHomeHook,
+  pkg-config,
+  perl,
+  wasm-pack,
+  wasm-bindgen-cli_0_2_106,
+  binaryen,
+  lld,
+}:
+let
+  version = "0.33.4";
+  pname = "rauthy";
+
+  src = fetchFromGitHub {
+    owner = "sebadob";
+    repo = "rauthy";
+    tag = "v${version}";
+    hash = "sha256-MhurQyfB+ydIdnCAu5+h6EeKwPHyQix0dDYIvaV3Juk=";
+  };
+
+  cargoDeps = rustPlatform.fetchCargoVendor {
+    inherit src pname version;
+    hash = "sha256-rFJHXWr50dLHILSgAHLCzgiD543r6xctjw60MOOR7HU=";
+  };
+
+  # Wasm modules are needed to build the frontend and are part of the main Rust repo.
+  #
+  # We use rustPlatform.buildRustPackage to get the correct environment for wasm-pack.
+  # Since the "wasm-modules" crate has no binary output, cargoInstallPostBuildHook fails,
+  # so we disable the cargo install phase.
+  wasmModules = rustPlatform.buildRustPackage {
+    inherit version src cargoDeps;
+    pname = "${pname}-wasm-modules";
+
+    nativeBuildInputs = [
+      writableTmpDirAsHomeHook
+      wasm-pack
+      wasm-bindgen-cli_0_2_106
+      binaryen
+      lld
+    ];
+
+    buildPhase = ''
+      runHook preBuild
+
+      mkdir -p $out/wasm
+      cd src/wasm-modules
+
+      wasm-pack -v build --out-dir $out/wasm/spow --no-pack --out-name spow --features spow
+      wasm-pack -v build --out-dir $out/wasm/md --no-pack --out-name md --features md
+
+      runHook postBuild
+    '';
+
+    dontCargoInstall = true;
+
+    # Skip checks here; they will run in the main package.
+    doCheck = false;
+  };
+
+  frontend = buildNpmPackage {
+    inherit version src;
+    pname = "${pname}-frontend";
+
+    sourceRoot = "${src.name}/frontend";
+
+    patches = [
+      ./0001-build-svelte-files-inside-the-current-directory.patch
+    ];
+
+    patchFlags = [
+      "-p2"
+    ];
+
+    npmDepsHash = "sha256-rTN+CbwnX157qqPLpUfjoCofFiwKYJJH9Oy0MeRFWXE=";
+
+    preBuild = ''
+      mkdir -p ./src/wasm/
+      cp -r ${wasmModules}/wasm/* ./src/wasm/
+    '';
+  };
+in
+rustPlatform.buildRustPackage (finalAttrs: {
+  inherit
+    pname
+    version
+    src
+    cargoDeps
+    ;
+
+  nativeBuildInputs = [
+    pkg-config
+    perl
+  ];
+
+  preBuild = ''
+    cp -r ${frontend}/lib/node_modules/frontend/dist/templates/html/ templates/html
+    cp -r ${frontend}/lib/node_modules/frontend/dist/static/ static
+  '';
+
+  # Tests fail and appear unmaintained upstream.
+  doCheck = false;
+
+  passthru = {
+    inherit frontend;
+
+    updateScript = nix-update-script {
+      extraArgs = [
+        "--subpackage=frontend"
+      ];
+    };
+  };
+
+  meta = {
+    mainProgram = "rauthy";
+    description = "Single Sign-On Identity & Access Management via OpenID Connect, OAuth 2.0 and PAM";
+    homepage = "https://github.com/sebadob/rauthy";
+    changelog = "https://github.com/sebadob/rauthy/blob/${finalAttrs.src.tag}/CHANGELOG.md";
+    license = lib.licenses.asl20;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ angelodlfrtr ];
+  };
+})
