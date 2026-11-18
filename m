From: "Angel J" <78835633+iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] oxfmt: 0.75.0 -> 0.80.0
Date: Wed, 18 Nov 2026 15:53:56 +0000
Message-ID: <589971.patch.1b035b8d90d3@nixpkgs.nixlore.dev>
In-Reply-To: <589971@nixpkgs.nixlore.dev>
References: <589971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589971/commits/1b035b8d90d3bdae19f9f34868abed6733dd9582
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use pnpm 12, fetcher v5, and standard build hooks.
Simplify the install and add smoke tests.

Assisted-by: Codex (GPT-6.2-Sol)
---
 pkgs/by-name/ox/oxfmt/package.nix | 120 +++++++++++++++++-------------
 1 file changed, 69 insertions(+), 51 deletions(-)

diff --git a/pkgs/by-name/ox/oxfmt/package.nix b/pkgs/by-name/ox/oxfmt/package.nix
index bded75ad8431..32ada6f3ecfc 100644
--- a/pkgs/by-name/ox/oxfmt/package.nix
+++ b/pkgs/by-name/ox/oxfmt/package.nix
@@ -7,39 +7,52 @@
   cmake,
   makeBinaryWrapper,
   nodejs_24,
-  nodejs-slim,
+  nodejs-slim_24,
+  pnpm_12,
+  pnpmBuildHook,
   pnpmConfigHook,
-  pnpm_10,
   rustPlatform,
   rustc,
   versionCheckHook,
   nix-update-script,
+  darwin,
 }:
 
-# Build with pnpm instead of buildRustPackage because Prettier integration
-# requires the JavaScript runtime and npm dependencies.
-# A pure Rust build would lack the Prettier plugin functionality.
+let
+  pnpm = pnpm_12;
+in
+# Build the upstream npm CLI to retain Prettier support alongside the Rust formatter.
 stdenv.mkDerivation (finalAttrs: {
   pname = "oxfmt";
-  version = "0.75.0";
+  version = "0.80.0";
+
+  strictDeps = true;
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "oxc-project";
     repo = "oxc";
     tag = "oxfmt_v${finalAttrs.version}";
-    hash = "sha256-7tzZNjDZWiE4fS/Q4IiW5bjpxOda7ikxQhm6SCkMKmw=";
+    hash = "sha256-eT/CO5Y276lrSIB7NzSOGlTIquOXbg3SD8Y4zHkUa8k=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) pname version src;
-    hash = "sha256-MACrb5UkJTzA8btBrmNBc0k9WTdzir9ckDkHJmi1klY=";
+    hash = "sha256-ebYn7XXWIKOTTbhEYaAMidg3NamljMvm+0z7RGq/fdA=";
   };
 
+  pnpmWorkspaces = [ "oxfmt-app" ];
+
   pnpmDeps = fetchPnpmDeps {
-    inherit (finalAttrs) pname version src;
-    pnpm = pnpm_10;
-    fetcherVersion = 3;
-    hash = "sha256-pDhvndbEIUJAwGSbMUGB0g/Zat25ecjQXu+Jh5h8XwU=";
+    inherit (finalAttrs)
+      pname
+      version
+      src
+      pnpmWorkspaces
+      ;
+    inherit pnpm;
+    fetcherVersion = 5;
+    hash = "sha256-bEgchFS3dLXL0x7pn4DXSeDItHmxkVEBTAPyiqyLnww=";
   };
 
   nativeBuildInputs = [
@@ -47,57 +60,45 @@ stdenv.mkDerivation (finalAttrs: {
     cmake
     makeBinaryWrapper
     nodejs_24
+    pnpm
+    pnpmBuildHook
     pnpmConfigHook
-    pnpm_10
     rustPlatform.cargoSetupHook
     rustc
   ];
 
-  # cmake is only needed for libmimalloc-sys2 crate, not for top-level build
+  # libmimalloc-sys2 invokes CMake from its Cargo build script.
   dontUseCmakeConfigure = true;
 
-  env.OXC_VERSION = finalAttrs.version;
-
-  # @napi-rs/cli >= 3.8 reads the process start time and machine identity via
-  # host binaries while acquiring its filesystem reconciliation lock. The
-  # Darwin build sandbox denies those execs; Node raises them as synchronous
-  # `spawn EPERM` from execFile, which escapes napi's callback-based error
-  # handling. Point the lookups at a store no-op so the sandbox allows them.
-  # Empty output is treated as unverifiable identity and only disables stale
-  # lock detection.
-  preBuild = lib.optionalString stdenv.hostPlatform.isDarwin ''
-    for cli in node_modules/.pnpm/@napi-rs+cli@*/node_modules/@napi-rs/cli/dist/cli.js; do
-      substituteInPlace "$cli" \
-        --replace-fail '"/bin/ps"' '":"' \
-        --replace-fail '"/usr/sbin/ioreg"' '":"' \
-        --replace-fail '"/usr/sbin/sysctl"' '":"'
-    done
-  '';
-
-  buildPhase = ''
-    runHook preBuild
-
-    pnpm --filter oxfmt-app run build
-
-    runHook postBuild
+  # pnpmConfigHook has already installed the locked dependencies offline.
+  env.pnpm_config_verify_deps_before_run = "false";
+
+  preBuild = ''
+    # Use the Nix shell so pnpm's workspace launchers find sandbox tools on PATH.
+    patchShebangs --build apps/oxfmt/node_modules/.bin
+  ''
+  + lib.optionalString stdenv.hostPlatform.isDarwin ''
+    # Use store paths for napi's lock identity probes in the Darwin sandbox.
+    substituteInPlace apps/oxfmt/node_modules/@napi-rs/cli/dist/cli.js \
+      --replace-fail '"/bin/ps"' '"${lib.getExe' darwin.adv_cmds.ps "ps"}"' \
+      --replace-fail '"/usr/sbin/ioreg"' '"${lib.getExe' darwin.IOKitTools "ioreg"}"' \
+      --replace-fail '"/usr/sbin/sysctl"' '"${lib.getExe' darwin.system_cmds "sysctl"}"'
   '';
 
   installPhase = ''
     runHook preInstall
 
-    local outPath=$out/lib/oxfmt
-    mkdir -p $outPath $out/bin
+    local -r packageRoot="$out/lib/oxfmt"
+    mkdir -p "$packageRoot/bin" "$packageRoot/node_modules"
 
-    # Reinstall production dependencies only
-    find -name 'node_modules' -type d -exec rm -rf {} \; || true
-    pnpm --filter oxfmt-app install --offline --prod --ignore-scripts
+    cp npm/oxfmt/{configuration_schema.json,package.json} "$packageRoot/"
+    install -Dm755 npm/oxfmt/bin/oxfmt "$packageRoot/bin/oxfmt"
+    cp -r apps/oxfmt/dist "$packageRoot/dist"
+    # Upstream bundles the other runtime dependencies into dist.
+    cp -rL apps/oxfmt/node_modules/tinypool "$packageRoot/node_modules/"
 
-    cp -r apps/oxfmt/dist $outPath/
-    cp -rL apps/oxfmt/node_modules $outPath/
-    cp npm/oxfmt/configuration_schema.json $outPath/
-
-    makeWrapper ${lib.getExe nodejs-slim} $out/bin/oxfmt \
-      --add-flags $outPath/dist/cli.js
+    makeBinaryWrapper "${lib.getExe nodejs-slim_24}" "$out/bin/oxfmt" \
+      --add-flags "$packageRoot/bin/oxfmt"
 
     runHook postInstall
   '';
@@ -105,6 +106,20 @@ stdenv.mkDerivation (finalAttrs: {
   doInstallCheck = true;
   nativeInstallCheckInputs = [ versionCheckHook ];
 
+  installCheckPhase = ''
+    runHook preInstallCheck
+
+    cd "$(mktemp -d)"
+    printf 'const x=1\n' | "$out/bin/oxfmt" --stdin-filepath test.js > actual.js
+    diff -u <(printf 'const x = 1;\n') actual.js
+
+    # MDX exercises the bundled Prettier formatter and its worker.
+    printf '#   Hello\n' | "$out/bin/oxfmt" --stdin-filepath test.mdx > actual.mdx
+    diff -u <(printf '# Hello\n') actual.mdx
+
+    runHook postInstallCheck
+  '';
+
   passthru.updateScript = nix-update-script {
     extraArgs = [ "--version-regex=^oxfmt_v([0-9.]+)$" ];
   };
@@ -115,8 +130,11 @@ stdenv.mkDerivation (finalAttrs: {
     downloadPage = "https://github.com/oxc-project/oxc";
     changelog = "https://github.com/oxc-project/oxc/blob/${finalAttrs.src.tag}/apps/oxfmt/CHANGELOG.md";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ natsukium ];
+    maintainers = with lib.maintainers; [
+      iamanaws
+      natsukium
+    ];
     mainProgram = "oxfmt";
-    inherit (nodejs-slim.meta) platforms;
+    inherit (nodejs-slim_24.meta) platforms;
   };
 })
