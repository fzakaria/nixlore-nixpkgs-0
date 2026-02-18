From: "David Morgan" <djm_uk@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cdktn-cli: rename from cdktf-cli; 0.21.0 -> 0.22.0
Date: Wed, 18 Feb 2026 14:16:06 +0000
Message-ID: <491778.patch.33cf5032af55@nixpkgs.nixlore.dev>
In-Reply-To: <491778@nixpkgs.nixlore.dev>
References: <491778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491778/commits/33cf5032af557f7ec7eb30215d8fdb2a9fcce2e1
X-GitHub-Login: deejayem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cd/cdktf-cli/package.nix | 164 --------------------------
 pkgs/by-name/cd/cdktn-cli/package.nix | 164 ++++++++++++++++++++++++++
 pkgs/top-level/aliases.nix            |   1 +
 3 files changed, 165 insertions(+), 164 deletions(-)
 delete mode 100644 pkgs/by-name/cd/cdktf-cli/package.nix
 create mode 100644 pkgs/by-name/cd/cdktn-cli/package.nix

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
diff --git a/pkgs/by-name/cd/cdktn-cli/package.nix b/pkgs/by-name/cd/cdktn-cli/package.nix
new file mode 100644
index 000000000000..33b3856011d8
--- /dev/null
+++ b/pkgs/by-name/cd/cdktn-cli/package.nix
@@ -0,0 +1,164 @@
+{
+  lib,
+  stdenv,
+  buildGoModule,
+  faketty,
+  fetchFromGitHub,
+  fetchYarnDeps,
+  fixup-yarn-lock,
+  go,
+  makeWrapper,
+  nodejs_20,
+  nix-update-script,
+  patchelf,
+  removeReferencesTo,
+  testers,
+  yarn,
+  versionCheckHook,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "cdktn-cli";
+  version = "0.22.0";
+
+  src = fetchFromGitHub {
+    owner = "open-constructs";
+    repo = "cdk-terrain";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-KgDRQ76ePLJEdULMCTJTouMaWu0SCeV4NwNW2WpoaNY=";
+  };
+
+  offlineCache = fetchYarnDeps {
+    yarnLock = "${finalAttrs.src}/yarn.lock";
+    hash = "sha256-0aOwRdfCTiQHmWzOk+ExLX+/EAryxheyILe7L7oyd4w=";
+  };
+
+  hcl2json-go-modules =
+    (buildGoModule {
+      pname = "cdktn-hcl2json-go-modules";
+      inherit (finalAttrs) version src;
+      modRoot = "packages/@cdktn/hcl2json";
+      vendorHash = "sha256-OiKPq0CHkOxJaFzgsaNJ02tasvHtHWylmaPRPayJob4=";
+      proxyVendor = true;
+      doCheck = false;
+      env.GOWORK = "off";
+    }).goModules;
+
+  hcltools-go-modules =
+    (buildGoModule {
+      pname = "cdktn-hcltools-go-modules";
+      inherit (finalAttrs) version src;
+      modRoot = "packages/@cdktn/hcl-tools";
+      vendorHash = "sha256-orGxkYEQVtTKvXb7/FD/CLwqSINgBQFTF5arbR0xAvE=";
+      proxyVendor = true;
+      doCheck = false;
+      env.GOWORK = "off";
+    }).goModules;
+
+  strictDeps = true;
+  disallowedReferences = [ go ];
+
+  nativeBuildInputs = [
+    faketty
+    fixup-yarn-lock
+    go
+    makeWrapper
+    nodejs_20
+    patchelf
+    removeReferencesTo
+    yarn
+  ];
+
+  postPatch = ''
+    # wasm_exec has moved to lib in newer versions of Go
+    substituteInPlace packages/@cdktn/hcl-tools/prebuild.sh \
+      --replace-fail "misc/wasm/wasm_exec.js" "lib/wasm/wasm_exec.js"
+    substituteInPlace packages/@cdktn/hcl2json/prebuild.sh \
+      --replace-fail "misc/wasm/wasm_exec.js" "lib/wasm/wasm_exec.js"
+  '';
+
+  preConfigure = ''
+    export GOCACHE=$TMPDIR/go-cache
+    export GOPATH=$TMPDIR/go
+    export GOPROXY=file://${finalAttrs.hcltools-go-modules},file://${finalAttrs.hcl2json-go-modules}
+    export GOSUMDB=off
+
+    # Stop the build from trying to write checkpoints to /var/empty/
+    export CHECKPOINT_DISABLE=1
+  '';
+
+  configurePhase = ''
+    runHook preConfigure
+
+    export HOME=$(mktemp -d)
+    yarn config --offline set yarn-offline-mirror $offlineCache
+    fixup-yarn-lock yarn.lock
+    yarn --offline --frozen-lockfile --ignore-platform --ignore-scripts --no-progress --non-interactive install
+    patchShebangs node_modules packages
+
+    runHook postConfigure
+  '';
+
+  buildPhase = ''
+    runHook preBuild
+
+    bash ./tools/align-version.sh
+
+    faketty yarn --offline build
+
+    runHook postBuild
+  '';
+
+  doCheck = true;
+  checkPhase = ''
+    runHook preCheck
+
+    # Skip tests that require terraform (unfree)
+    yarn --offline workspace cdktn-cli test -- \
+      --testPathIgnorePatterns \
+       "src/test/cmds/(convert|init).test.ts"
+
+    runHook postCheck
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    yarn --offline --production install
+
+    mkdir -p "$out/lib/node_modules/cdktn-cli"
+    cp -rL node_modules packages/cdktn-cli/bundle packages/cdktn-cli/package.json "$out/lib/node_modules/cdktn-cli/"
+
+    makeWrapper "${lib.getExe nodejs_20}" "$out/bin/cdktn" \
+      --add-flags "$out/lib/node_modules/cdktn-cli/bundle/bin/cdktn.js"
+
+    runHook postInstall
+  '';
+
+  postInstall = ''
+    # Go isn't needed at runtime, so remove these to decrease the closure size
+    remove-references-to -t ${go} \
+      "$out/lib/node_modules/cdktn-cli/node_modules/@cdktn/hcl-tools/main.wasm" \
+      "$out/lib/node_modules/cdktn-cli/node_modules/@cdktn/hcl2json/main.wasm"
+  '';
+
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+
+  # Tries to write to /var/empty/.terraform.d on darwin
+  # even with writableTmpDirAsHomeHook and CHECKPOINT_DISABLE=1
+  doInstallCheck = stdenv.hostPlatform.isLinux;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "CDK for Terraform CLI";
+    homepage = "https://cdktn.io";
+    changelog = "https://github.com/open-constructs/cdk-terrain/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mpl20;
+    mainProgram = "cdktn";
+    maintainers = with lib.maintainers; [ deejayem ];
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 7e120ce0cd62..2fa309af0f3e 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -426,6 +426,7 @@ mapAliases {
   cataract-unstable = throw "'cataract-unstable' has been removed due to a lack of maintenace"; # Added 2025-08-25
   catch = throw "catch has been removed. Please upgrade to catch2 or catch2_3"; # Added 2025-08-21
   catnip-gtk4 = throw "'catnip-gtk4' has been removed, as it has been unmaintained upstream since June 2023, use cavasik or cavalier instead"; # Added 2026-01-01
+  cdktf-cli = warnAlias "'cdktf-cli' has been renamed to/replaced by 'cdktn-cli'" cdktn-cli; # Added 2026-02-18
   cdwe = throw "'cdwe' has been removed, as it has been unmaintained upstream since June 2023"; # Added 2026-01-01
   cedille = throw "'cedille' has been removed due to being broken for more than a year; see RFC 180"; # Added 2026-02-05
   cereal_1_3_0 = throw "cereal_1_3_0 has been removed as it was unused; use cereal intsead"; # Added 2025-09-12
