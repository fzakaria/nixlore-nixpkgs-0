From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] envoy-bin: remove as unmaintained
Date: Thu, 04 Sep 2025 14:15:31 +0000
Message-ID: <440178.patch.d056775acde9@nixpkgs.nixlore.dev>
In-Reply-To: <440178@nixpkgs.nixlore.dev>
References: <440178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440178/commits/d056775acde9c5dec91a7bd41fdc2196948ab8a5
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix             |  4 --
 pkgs/by-name/en/envoy-bin/package.nix | 75 ---------------------------
 pkgs/by-name/en/envoy-bin/update.sh   | 32 ------------
 pkgs/top-level/aliases.nix            |  1 +
 4 files changed, 1 insertion(+), 111 deletions(-)
 delete mode 100644 pkgs/by-name/en/envoy-bin/package.nix
 delete mode 100755 pkgs/by-name/en/envoy-bin/update.sh

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index a50c15852666..5eab5bb0484f 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -488,10 +488,6 @@ in
     imports = [ ./envoy.nix ];
     _module.args.envoyPackage = pkgs.envoy;
   };
-  envoy-bin = runTest {
-    imports = [ ./envoy.nix ];
-    _module.args.envoyPackage = pkgs.envoy-bin;
-  };
   ergo = runTest ./ergo.nix;
   ergochat = runTest ./ergochat.nix;
   eris-server = runTest ./eris-server.nix;
diff --git a/pkgs/by-name/en/envoy-bin/package.nix b/pkgs/by-name/en/envoy-bin/package.nix
deleted file mode 100644
index d901f837c7eb..000000000000
--- a/pkgs/by-name/en/envoy-bin/package.nix
+++ /dev/null
@@ -1,75 +0,0 @@
-{
-  lib,
-  stdenv,
-  autoPatchelfHook,
-  fetchurl,
-  makeWrapper,
-  nixosTests,
-  versionCheckHook,
-}:
-let
-  version = "1.35.2";
-  inherit (stdenv.hostPlatform) system;
-  throwSystem = throw "envoy-bin is not available for ${system}.";
-
-  plat =
-    {
-      aarch64-linux = "aarch_64";
-      x86_64-linux = "x86_64";
-    }
-    .${system} or throwSystem;
-
-  hash =
-    {
-      aarch64-linux = "sha256-XfV0d4l8yTsEF9hDXAFnd0wgtu+Hm6VaEfPfXHF9wdE=";
-      x86_64-linux = "sha256-6Uo9Gya7lpkb5GAiB8yxIX81Yw1BWurBUF1ooDuJc9w=";
-    }
-    .${system} or throwSystem;
-in
-stdenv.mkDerivation {
-  pname = "envoy-bin";
-  inherit version;
-
-  src = fetchurl {
-    url = "https://github.com/envoyproxy/envoy/releases/download/v${version}/envoy-${version}-linux-${plat}";
-    inherit hash;
-  };
-
-  nativeBuildInputs = [ autoPatchelfHook ];
-  buildInputs = [ makeWrapper ];
-
-  dontUnpack = true;
-  dontBuild = true;
-
-  installPhase = ''
-    runHook preInstall
-    mkdir -p $out/bin
-    install -m755 $src $out/bin/envoy
-    runHook postInstall
-  '';
-
-  nativeInstallCheckInputs = [ versionCheckHook ];
-  doInstallCheck = true;
-  versionCheckProgram = "${placeholder "out"}/bin/envoy";
-  versionCheckProgramArg = "--version";
-
-  passthru = {
-    tests.envoy-bin = nixosTests.envoy-bin;
-
-    updateScript = ./update.sh;
-  };
-
-  meta = {
-    homepage = "https://envoyproxy.io";
-    changelog = "https://github.com/envoyproxy/envoy/releases/tag/v${version}";
-    description = "Cloud-native edge and service proxy";
-    license = lib.licenses.asl20;
-    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
-    maintainers = with lib.maintainers; [ ];
-    mainProgram = "envoy";
-    platforms = [
-      "x86_64-linux"
-      "aarch64-linux"
-    ];
-  };
-}
diff --git a/pkgs/by-name/en/envoy-bin/update.sh b/pkgs/by-name/en/envoy-bin/update.sh
deleted file mode 100755
index e3b467e95059..000000000000
--- a/pkgs/by-name/en/envoy-bin/update.sh
+++ /dev/null
@@ -1,32 +0,0 @@
-#!/usr/bin/env nix-shell
-#!nix-shell -i bash -p common-updater-scripts coreutils gnused ripgrep
-
-set -euo pipefail
-
-ROOT="$(dirname "$(readlink -f "$0")")"
-NIX_DRV="$ROOT/package.nix"
-if [ ! -f "$NIX_DRV" ]; then
-  echo "ERROR: cannot find package.nix in $ROOT"
-  exit 1
-fi
-
-fetch_arch() {
-  VER="$1"
-  ARCH="$2"
-  URL="https://github.com/envoyproxy/envoy/releases/download/v${VER}/envoy-${VER}-linux-${ARCH}"
-  nix --extra-experimental-features nix-command hash convert --to sri --hash-algo sha256 "$(nix-prefetch-url --type sha256 "$URL")"
-}
-
-replace_hash() {
-  sed -i "s#$1 = \"sha256-.\{44\}\"#$1 = \"$2\"#" "$NIX_DRV"
-}
-
-VER=$(list-git-tags --url=https://github.com/envoyproxy/envoy | rg 'v[0-9\.]*$' | sed -e 's/^v//' | sort -V | tail -n 1)
-
-LINUX_X64_HASH=$(fetch_arch "$VER" "x86_64")
-LINUX_AARCH64_HASH=$(fetch_arch "$VER" "aarch_64")
-
-sed -i "s/version = \".*\"/version = \"$VER\"/" "$NIX_DRV"
-
-replace_hash "x86_64-linux" "$LINUX_X64_HASH"
-replace_hash "aarch64-linux" "$LINUX_AARCH64_HASH"
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index f2f62d816022..f11b1930e0f4 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -837,6 +837,7 @@ mapAliases {
   emacsPackages = emacs.pkgs; # Added 2025-03-02
 
   EmptyEpsilon = empty-epsilon; # Added 2024-07-14
+  envoy-bin = throw "'envoy-bin' has been removed due to being unmaintained"; # Added 2025-09-04
   enyo-doom = enyo-launcher; # Added 2022-09-09
   eolie = throw "'eolie' has been removed due to being unmaintained"; # Added 2025-04-15
   epapirus-icon-theme = throw "'epapirus-icon-theme' has been removed because 'papirus-icon-theme' no longer supports building with elementaryOS icon support"; # Added 2025-06-15
