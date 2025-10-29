From: "Florian Klink" <flokli@flokli.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] bencher-console: init at 0.5.8
Date: Wed, 29 Oct 2025 06:11:15 +0000
Message-ID: <456672.patch.eb15c88da1c7@nixpkgs.nixlore.dev>
In-Reply-To: <456672@nixpkgs.nixlore.dev>
References: <456672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456672/commits/eb15c88da1c7af1f332d01c01a9ef43fc86a5960
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/be/bencher-console/package.nix | 85 +++++++++++++++++++++
 pkgs/by-name/be/bencher/package.nix         |  1 +
 2 files changed, 86 insertions(+)
 create mode 100644 pkgs/by-name/be/bencher-console/package.nix

diff --git a/pkgs/by-name/be/bencher-console/package.nix b/pkgs/by-name/be/bencher-console/package.nix
new file mode 100644
index 000000000000..5db84173e8c9
--- /dev/null
+++ b/pkgs/by-name/be/bencher-console/package.nix
@@ -0,0 +1,85 @@
+{
+  stdenv,
+  rustPlatform,
+  fetchNpmDeps,
+
+  bencher,
+  binaryen,
+  cargo,
+  clang,
+  lld,
+  makeWrapper,
+  nodejs,
+  npmHooks,
+  rustc,
+  wasm-bindgen-cli_0_2_100,
+  wasm-pack,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "bencher-console";
+  version = bencher.version;
+
+  inherit (bencher) meta src;
+
+  npmRoot = "services/console";
+  npmDeps = fetchNpmDeps {
+    name = "${finalAttrs.pname}-npm-deps";
+    inherit (finalAttrs) version src;
+    sourceRoot = "${finalAttrs.src.name}/${finalAttrs.npmRoot}";
+    hash = "sha256-bOy+H5JLOw4LmPkogeyBLYGe61PuHdQgxgJRHux83ro=";
+  };
+
+  cargoDeps = rustPlatform.fetchCargoVendor {
+    inherit (finalAttrs) pname version src;
+    hash = bencher.cargoHash;
+  };
+
+  nativeBuildInputs = [
+    binaryen
+    cargo
+    clang
+    lld
+    nodejs
+    npmHooks.npmConfigHook
+    rustc
+    rustPlatform.cargoSetupHook
+    wasm-bindgen-cli_0_2_100
+    wasm-pack
+    makeWrapper
+  ];
+  buildPhase = ''
+    runHook preBuild
+
+    cd services/console
+
+    substituteInPlace astro.config.mjs \
+      --replace-fail '// import node from "@astrojs/node";' 'import node from "@astrojs/node";' \
+      --replace-fail 'adapter: undefined' 'adapter: node({mode: "standalone"})'
+
+    wasm-pack build ../../lib/bencher_valid --target web --release --no-default-features --features wasm
+
+    npm run build
+
+    substituteInPlace dist/server/entry.mjs \
+      --replace-fail 'file:///build/source/services/console/dist/client' "file://$out/client" \
+      --replace-fail 'file:///build/source/services/console/dist/server' "file://$out/server"
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    sed -i '1s|^|#!/usr/bin/env node\n|' dist/server/entry.mjs
+    chmod +x  dist/server/entry.mjs
+    patchShebangs dist/server/entry.mjs
+
+    mkdir -p $out
+    cp -r dist/{client,server} node_modules $out
+
+    makeWrapper $out/server/entry.mjs $out/bin/bencher-console \
+      --set-default IS_BENCHER_CLOUD false \
+      --set-default GOOGLE_ANALYTICS_ID "" \
+      --set-default PUBLIC_SENTRY_DSN "" \
+      --set-default BENCHER_API_URL "https://localhost:61016"
+  '';
+})
diff --git a/pkgs/by-name/be/bencher/package.nix b/pkgs/by-name/be/bencher/package.nix
index 49370289a55d..492c901cc96c 100644
--- a/pkgs/by-name/be/bencher/package.nix
+++ b/pkgs/by-name/be/bencher/package.nix
@@ -18,6 +18,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   pname = "bencher";
   version = "0.5.8";
 
+  # When updating, also make sure to update npmDeps.hash in bencher-console!
   src = fetchFromGitHub {
     owner = "bencherdev";
     repo = "bencher";
