From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cdktf-cli: drop
Date: Thu, 11 Dec 2025 01:27:42 +0000
Message-ID: <469772.patch.7bce21e09b6b@nixpkgs.nixlore.dev>
In-Reply-To: <469772@nixpkgs.nixlore.dev>
References: <469772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469772/commits/7bce21e09b6bb49ca8a1dc19a47c26c684e30912
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cd/cdktf-cli/package.nix      | 164 ---------------------
 pkgs/development/node-packages/aliases.nix |   2 +-
 pkgs/top-level/aliases.nix                 |   1 +
 3 files changed, 2 insertions(+), 165 deletions(-)
 delete mode 100644 pkgs/by-name/cd/cdktf-cli/package.nix

diff --git a/pkgs/by-name/cd/cdktf-cli/package.nix b/pkgs/by-name/cd/cdktf-cli/package.nix
deleted file mode 100644
index 7d338e863da8..000000000000
--- a/pkgs/by-name/cd/cdktf-cli/package.nix
+++ /dev/null
@@ -1,164 +0,0 @@
-{
-  lib,
-  stdenv,
-  buildGoModule,
-  faketty,
-  fetchFromGitHub,
-  fetchYarnDeps,
-  fixup-yarn-lock,
-  go,
-  makeWrapper,
-  nodejs,
-  nix-update-script,
-  patchelf,
-  removeReferencesTo,
-  testers,
-  yarn,
-  versionCheckHook,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "cdktf-cli";
-  version = "0.21.0";
-
-  src = fetchFromGitHub {
-    owner = "hashicorp";
-    repo = "terraform-cdk";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-iqy8j1bqwjSRBOj8kjFtAq9dLiv6dDbJsiFGQUhGW7k=";
-  };
-
-  offlineCache = fetchYarnDeps {
-    yarnLock = "${finalAttrs.src}/yarn.lock";
-    hash = "sha256-qGjzy/+u8Ui9aHK0sX3MfYbkj5Cqab4RlhOgrwbEmGs=";
-  };
-
-  hcl2json-go-modules =
-    (buildGoModule {
-      pname = "cdktf-hcl2json-go-modules";
-      inherit (finalAttrs) version src;
-      modRoot = "packages/@cdktf/hcl2json";
-      vendorHash = "sha256-OiKPq0CHkOxJaFzgsaNJ02tasvHtHWylmaPRPayJob4=";
-      proxyVendor = true;
-      doCheck = false;
-      env.GOWORK = "off";
-    }).goModules;
-
-  hcltools-go-modules =
-    (buildGoModule {
-      pname = "cdktf-hcltools-go-modules";
-      inherit (finalAttrs) version src;
-      modRoot = "packages/@cdktf/hcl-tools";
-      vendorHash = "sha256-orGxkYEQVtTKvXb7/FD/CLwqSINgBQFTF5arbR0xAvE=";
-      proxyVendor = true;
-      doCheck = false;
-      env.GOWORK = "off";
-    }).goModules;
-
-  strictDeps = true;
-  disallowedReferences = [ go ];
-
-  nativeBuildInputs = [
-    faketty
-    fixup-yarn-lock
-    go
-    makeWrapper
-    nodejs
-    patchelf
-    removeReferencesTo
-    yarn
-  ];
-
-  postPatch = ''
-    # wasm_exec has moved to lib in newer versions of Go
-    substituteInPlace packages/@cdktf/hcl-tools/prebuild.sh \
-      --replace-fail "misc/wasm/wasm_exec.js" "lib/wasm/wasm_exec.js"
-    substituteInPlace packages/@cdktf/hcl2json/prebuild.sh \
-      --replace-fail "misc/wasm/wasm_exec.js" "lib/wasm/wasm_exec.js"
-  '';
-
-  preConfigure = ''
-    export GOCACHE=$TMPDIR/go-cache
-    export GOPATH=$TMPDIR/go
-    export GOPROXY=file://${finalAttrs.hcltools-go-modules},file://${finalAttrs.hcl2json-go-modules}
-    export GOSUMDB=off
-
-    # Stop the build from trying to write checkpoints to /var/empty/
-    export CHECKPOINT_DISABLE=1
-  '';
-
-  configurePhase = ''
-    runHook preConfigure
-
-    export HOME=$(mktemp -d)
-    yarn config --offline set yarn-offline-mirror $offlineCache
-    fixup-yarn-lock yarn.lock
-    yarn --offline --frozen-lockfile --ignore-platform --ignore-scripts --no-progress --non-interactive install
-    patchShebangs node_modules packages
-
-    runHook postConfigure
-  '';
-
-  buildPhase = ''
-    runHook preBuild
-
-    bash ./tools/align-version.sh
-
-    faketty yarn --offline build
-
-    runHook postBuild
-  '';
-
-  doCheck = true;
-  checkPhase = ''
-    runHook preCheck
-
-    # Skip tests that require terraform (unfree)
-    yarn --offline workspace cdktf-cli test -- \
-      --testPathIgnorePatterns \
-       "src/test/cmds/(convert|init).test.ts"
-
-    runHook postCheck
-  '';
-
-  installPhase = ''
-    runHook preInstall
-
-    yarn --offline --production install
-
-    mkdir -p "$out/lib/node_modules/cdktf-cli"
-    cp -rL node_modules packages/cdktf-cli/bundle packages/cdktf-cli/package.json "$out/lib/node_modules/cdktf-cli/"
-
-    makeWrapper "${lib.getExe nodejs}" "$out/bin/cdktf" \
-      --add-flags "$out/lib/node_modules/cdktf-cli/bundle/bin/cdktf.js"
-
-    runHook postInstall
-  '';
-
-  postInstall = ''
-    # Go isn't needed at runtime, so remove these to decrease the closure size
-    remove-references-to -t ${go} \
-      "$out/lib/node_modules/cdktf-cli/node_modules/@cdktf/hcl-tools/main.wasm" \
-      "$out/lib/node_modules/cdktf-cli/node_modules/@cdktf/hcl2json/main.wasm"
-  '';
-
-  nativeInstallCheckInputs = [
-    versionCheckHook
-  ];
-
-  # Tries to write to /var/empty/.terraform.d on darwin
-  # even with writableTmpDirAsHomeHook and CHECKPOINT_DISABLE=1
-  doInstallCheck = stdenv.hostPlatform.isLinux;
-
-  passthru.updateScript = nix-update-script { };
-
-  meta = {
-    description = "CDK for Terraform CLI";
-    homepage = "https://github.com/hashicorp/terraform-cdk";
-    changelog = "https://github.com/hashicorp/terraform-cdk/releases/tag/${finalAttrs.src.tag}";
-    license = lib.licenses.mpl20;
-    mainProgram = "cdktf";
-    maintainers = with lib.maintainers; [ deejayem ];
-    platforms = lib.platforms.unix;
-  };
-})
diff --git a/pkgs/development/node-packages/aliases.nix b/pkgs/development/node-packages/aliases.nix
index 16fd9f469563..6c49baf4c909 100644
--- a/pkgs/development/node-packages/aliases.nix
+++ b/pkgs/development/node-packages/aliases.nix
@@ -85,7 +85,7 @@ mapAliases {
   inherit (pkgs) carto; # added 2023-08-17
   castnow = pkgs.castnow; # added 2023-07-30
   inherit (pkgs) cdk8s-cli; # Added 2025-11-10
-  inherit (pkgs) cdktf-cli; # added 2025-10-02
+  cdktf-cli = throw "'cdktf' and its associated tooling was deprecated upstream on Dec 10, 2025, so it has been removed."; # Added 2025-12-10
   inherit (pkgs) clean-css-cli; # added 2023-08-18
   clipboard-cli = throw "'clipboard-cli' has been removed because it was unmaintainable in nixpkgs"; # Added 2025-11-17
   inherit (pkgs) coc-clangd; # added 2024-06-29
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index cff20ea5df3f..eedbdbb495a5 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -391,6 +391,7 @@ mapAliases {
   cataract = throw "'cataract' has been removed due to a lack of maintenace"; # Added 2025-08-25
   cataract-unstable = throw "'cataract-unstable' has been removed due to a lack of maintenace"; # Added 2025-08-25
   catch = throw "catch has been removed. Please upgrade to catch2 or catch2_3"; # Added 2025-08-21
+  cdktf-cli = throw "'cdktf' and its associated tooling was deprecated upstream on Dec 10, 2025, so it has been removed."; # Added 2025-12-10
   cereal_1_3_0 = throw "cereal_1_3_0 has been removed as it was unused; use cereal intsead"; # Added 2025-09-12
   cereal_1_3_2 = throw "cereal_1_3_2 is now the only version and has been renamed to cereal"; # Added 2025-09-12
   certmgr-selfsigned = throw "'certmgr-selfsigned' has been renamed to/replaced by 'certmgr'"; # Converted to throw 2025-10-27
