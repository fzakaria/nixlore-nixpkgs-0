From: "Skye Soss" <skye@soss.website>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] upki: init at 0.1.0-beta.3
Date: Sat, 08 Aug 2026 04:40:34 +0000
Message-ID: <550386.patch.18f3bdf865f7@nixpkgs.nixlore.dev>
In-Reply-To: <550386@nixpkgs.nixlore.dev>
References: <550386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550386/commits/18f3bdf865f7809e3aa4b5db40184eb860d946a1
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/up/upki/package.nix | 103 +++++++++++++++++++++++++++++++
 1 file changed, 103 insertions(+)
 create mode 100644 pkgs/by-name/up/upki/package.nix

diff --git a/pkgs/by-name/up/upki/package.nix b/pkgs/by-name/up/upki/package.nix
new file mode 100644
index 000000000000..a9352d23b382
--- /dev/null
+++ b/pkgs/by-name/up/upki/package.nix
@@ -0,0 +1,103 @@
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+  buildPackages,
+  stdenv,
+  testers,
+  versionCheckHook,
+  rustc,
+  cacert,
+  pkg-config,
+  openssl,
+  cargo-c,
+  validatePkgConfig,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "upki";
+  version = "1.0.0-beta.3";
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "rustls";
+    repo = "upki";
+    tag = "upki-${finalAttrs.version}";
+    hash = "sha256-GZkXxidIjG76yIzAcMRsRorMVYpImFN5Q2pe2YgiEUs=";
+  };
+
+  cargoHash = "sha256-/z11KuGP3A3fh/Jk2Kx26x7okh6brHs+t/XC7BuPgcA=";
+
+  cargoBuildFlags = [
+    "--package=upki-cli"
+    "--package=upki-openssl"
+  ];
+
+  cargoInstallFlags = [
+    "--package=upki-cli"
+  ];
+
+  nativeBuildInputs = [
+    cargo-c
+    pkg-config
+  ];
+  buildInputs = [ openssl ];
+
+  env.SSL_CERT_FILE = "${cacert}/etc/ssl/certs/ca-bundle.crt";
+
+  postBuild = ''
+    ${buildPackages.rust.envVars.setEnv} cargo cbuild --release --frozen \
+      --package=upki \
+      --prefix=$out \
+      --target=${stdenv.hostPlatform.rust.rustcTarget}
+    ${buildPackages.rust.envVars.setEnv} cargo cbuild --release --frozen \
+      --package=upki-openssl \
+      --prefix=$out \
+      --target=${stdenv.hostPlatform.rust.rustcTarget}
+  '';
+
+  postInstall = ''
+    ${buildPackages.rust.envVars.setEnv} cargo cinstall --release --frozen \
+      --package=upki \
+      --prefix=$out \
+      --target=${stdenv.hostPlatform.rust.rustcTarget}
+    ${buildPackages.rust.envVars.setEnv} cargo cinstall --release --frozen \
+      --package=upki-openssl \
+      --prefix=$out \
+      --target=${stdenv.hostPlatform.rust.rustcTarget}
+    cp $out/include/upki/upki.h $out/include/upki_openssl/upki.h
+  '';
+
+  nativeInstallCheckInputs = [
+    pkg-config
+    versionCheckHook
+    validatePkgConfig
+  ];
+  doInstallCheck = true;
+
+  passthru = {
+    updateScript = nix-update-script {
+      extraArgs = [ "--version=unstable" ];
+    };
+    tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
+  };
+
+  meta = {
+    description = "Platform-independent browser-grade certificate infrastructure";
+    homepage = "https://github.com/rustls/upki";
+    changelog = "https://github.com/rustls/upki/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.OR [
+      lib.licenses.mit
+      lib.licenses.asl20
+    ];
+    maintainers = [ lib.maintainers.skyesoss ];
+    mainProgram = "upki";
+    pkgConfigModules = [
+      "upki"
+      "upki_openssl"
+    ];
+    platforms = rustc.meta.platforms;
+  };
+})
