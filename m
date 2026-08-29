From: "Riadh" <22998716+KiKoS0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] inngest: use upstream release binaries
Date: Sat, 29 Aug 2026 23:02:18 +0000
Message-ID: <557842.patch.53657a7ba1fa@nixpkgs.nixlore.dev>
In-Reply-To: <557842@nixpkgs.nixlore.dev>
References: <557842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557842/commits/53657a7ba1fa958dfd289de4915786dedd71851a
X-GitHub-Login: KiKoS0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The SSPL license prevents Inngest from being built by the official
Nixpkgs cache. Consequently, users currently need to build the complete Go
and pnpm dependency graph locally, making installation slow and
inconvenient.

Assisted-by: Amp (GPT-5.6)
---
 pkgs/by-name/in/inngest/package.nix | 116 +++++++++-------------------
 pkgs/by-name/in/inngest/update.sh   |  53 ++++---------
 2 files changed, 51 insertions(+), 118 deletions(-)

diff --git a/pkgs/by-name/in/inngest/package.nix b/pkgs/by-name/in/inngest/package.nix
index d4dd32159b18..bfc47effd26c 100644
--- a/pkgs/by-name/in/inngest/package.nix
+++ b/pkgs/by-name/in/inngest/package.nix
@@ -1,109 +1,69 @@
 {
   lib,
-  buildGoModule,
-  fetchFromGitHub,
-  fetchPnpmDeps,
-  pnpm_10,
-  pnpmConfigHook,
-  nodejs,
-  stdenv,
-  testers,
+  stdenvNoCC,
+  fetchurl,
+  versionCheckHook,
 }:
-let
-  version = "1.43.0";
-  websiteRev = "159c0ac611e85ec85ffe0a8c8bf2c4a0330bdb38";
-
-  src = fetchFromGitHub {
-    owner = "inngest";
-    repo = "inngest";
-    tag = "v${version}";
-    hash = "sha256-4/xKqjSeRV11kGi7MJFCRmm3+86vxmzj9QEQD144KJk=";
-  };
 
-  website = fetchFromGitHub {
-    owner = "inngest";
-    repo = "website";
-    rev = websiteRev;
-    hash = "sha256-EkTIv8jgcqzurz2M7PC6Kfh6x2Zxu7UmIhpTjlj8o88=";
+let
+  platforms = {
+    x86_64-linux = "linux_amd64";
+    aarch64-linux = "linux_arm64";
+    aarch64-darwin = "darwin_arm64";
   };
-
-  ui = stdenv.mkDerivation (finalAttrs: {
-    inherit version src;
-    pname = "inngest-ui";
-
-    nativeBuildInputs = [
-      nodejs
-      pnpm_10
-      pnpmConfigHook
-    ];
-
-    pnpmDeps = fetchPnpmDeps {
-      inherit (finalAttrs) pname version src;
-      pnpm = pnpm_10;
-      sourceRoot = "${finalAttrs.src.name}/ui";
-      fetcherVersion = 4;
-      hash = "sha256-9Aud9JUj2C/Bow7lB+P/BgniQXJa2MVqI7TcPICgxrI=";
-    };
-    pnpmRoot = "ui";
-
-    buildPhase = ''
-      runHook preBuild
-      pnpm --filter dev-server-ui build
-      runHook postBuild
-    '';
-
-    installPhase = ''
-      runHook preInstall
-      mkdir -p $out/dist
-      cp -r ui/apps/dev-server-ui/dist/. $out/dist/
-      runHook postInstall
-    '';
-  });
 in
-buildGoModule (finalAttrs: {
-  inherit version src;
+stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "inngest";
+  version = "1.44.0";
 
   __structuredAttrs = true;
+  strictDeps = true;
 
-  vendorHash = null;
+  src = finalAttrs.passthru.sources.${stdenvNoCC.hostPlatform.system};
+  sourceRoot = ".";
 
-  preBuild = ''
-    cp -r ${ui}/dist/. ./pkg/devserver/static/
-    cp -r ${website}/. ./internal/embeddocs/website/
-  '';
+  dontBuild = true;
 
-  postInstall = ''
-    mv $out/bin/cmd $out/bin/inngest
-  '';
+  installPhase = ''
+    runHook preInstall
 
-  ldflags = [
-    "-s"
-    "-w"
-    "-X github.com/inngest/inngest/pkg/inngest/version.Version=${version}"
-  ];
+    install -Dm755 inngest $out/bin/inngest
 
-  env.CGO_ENABLED = 0;
+    runHook postInstall
+  '';
 
-  subPackages = [ "cmd" ];
+  doInstallCheck = stdenvNoCC.buildPlatform.canExecute stdenvNoCC.hostPlatform;
+  nativeInstallCheckInputs = [ versionCheckHook ];
 
   passthru = {
-    inherit ui website websiteRev;
-    tests.version = testers.testVersion { package = finalAttrs.finalPackage; };
+    sources = lib.mapAttrs (
+      system: platform:
+      fetchurl {
+        url = "https://github.com/inngest/inngest/releases/download/v${finalAttrs.version}/inngest_${finalAttrs.version}_${platform}.tar.gz";
+        hash =
+          {
+            x86_64-linux = "sha256-vvtgP/PNefRpgM+TCdZbNe3NMj3rAAsjfpTGto2PW+I=";
+            aarch64-linux = "sha256-nCi7lDjidvcN3+CRTMNKlgMS7vN8iFd7SyHGSxLdCis=";
+            aarch64-darwin = "sha256-1Cbs7Y//XwUA10rUEeU0AdL5dtdSFAmzSQj3zVaN2mk=";
+          }
+          .${system};
+      }
+    ) platforms;
     updateScript = ./update.sh;
   };
 
   meta = {
     description = "CLI and dev server for Inngest durable workflows";
     homepage = "https://github.com/inngest/inngest";
-    changelog = "https://github.com/inngest/inngest/releases/tag/${finalAttrs.src.tag}";
+    downloadPage = "https://github.com/inngest/inngest/releases";
+    changelog = "https://github.com/inngest/inngest/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.sspl;
-    sourceProvenance = with lib.sourceTypes; [ fromSource ];
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
     maintainers = with lib.maintainers; [
       albertchae
       kikos0
     ];
     mainProgram = "inngest";
-    platforms = lib.lists.remove "x86_64-darwin" lib.platforms.all;
+    platforms = builtins.attrNames platforms;
   };
 })
diff --git a/pkgs/by-name/in/inngest/update.sh b/pkgs/by-name/in/inngest/update.sh
index 6c2ff3314bb7..464ade091989 100755
--- a/pkgs/by-name/in/inngest/update.sh
+++ b/pkgs/by-name/in/inngest/update.sh
@@ -1,46 +1,19 @@
 #!/usr/bin/env nix-shell
-#!nix-shell -I nixpkgs=./. -i bash -p gh jq
+#!nix-shell -I nixpkgs=./. -i bash -p curl jq common-updater-scripts
 # shellcheck shell=bash
 set -euo pipefail
 
-nixpkgs="$(pwd)"
-cd "$(readlink -e "$(dirname "${BASH_SOURCE[0]}")")"
+version=$(curl -fsSL https://api.github.com/repos/inngest/inngest/releases/latest | jq -r '.tag_name | ltrimstr("v")')
 
-nix_attr() { nix eval --json --impure --expr "(import $nixpkgs {}).$1" | jq -r; }
+cd "$(dirname "${BASH_SOURCE[0]}")/../../../.."
 
-update_hash() {
-  old_hash="$(nix_attr "$1.outputHash")"
-  new_hash="$(nix-build --impure --expr "let src = (import $nixpkgs {}).$1; in (src.overrideAttrs or (f: src // f src)) (_: { outputHash = \"\"; outputHashAlgo = \"sha256\"; })" 2>&1 | tr -s ' ' | grep -Po "got: \K.+$")" || true
-  sed -i "s|${old_hash}|${new_hash}|g" package.nix
-  echo "$1: $old_hash -> $new_hash"
-}
-
-latest=$(gh api repos/inngest/inngest/releases/latest --jq '.tag_name' | tr -d 'v')
-current=$(nix_attr inngest.version)
-
-if [[ "$current" == "$latest" ]]; then
-  echo "inngest is already up to date: $current"
-  exit 0
-fi
-
-echo "Updating inngest $current -> $latest"
-
-sed -i "s|version = \"${current}\"|version = \"${latest}\"|" package.nix
-update_hash inngest.src
-
-old_lock=$(gh api "repos/inngest/inngest/contents/ui/pnpm-lock.yaml?ref=v${current}" --jq '.sha')
-new_lock=$(gh api "repos/inngest/inngest/contents/ui/pnpm-lock.yaml?ref=v${latest}" --jq '.sha')
-if [[ "$old_lock" != "$new_lock" ]]; then
-  update_hash inngest.ui.pnpmDeps
-else
-  echo "pnpm lockfile unchanged, skipping"
-fi
-
-new_rev=$(gh api "repos/inngest/inngest/contents/internal/embeddocs/website?ref=v${latest}" --jq '.sha')
-old_rev=$(nix_attr inngest.websiteRev)
-if [[ "$old_rev" != "$new_rev" ]]; then
-  sed -i "s|${old_rev}|${new_rev}|" package.nix
-  update_hash inngest.website
-else
-  echo "website unchanged, skipping"
-fi
+for system in \
+  x86_64-linux \
+  aarch64-linux \
+  aarch64-darwin
+do
+  update-source-version inngest "$version" \
+    --source-key="sources.$system" \
+    --ignore-same-version \
+    --ignore-same-hash
+done
