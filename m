From: "azahi" <azat@bahawi.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] grafana-alloy: 1.17.1 -> 1.21.0
Date: Wed, 21 Oct 2026 21:17:03 +0000
Message-ID: <577020.patch.16b673adb446@nixpkgs.nixlore.dev>
In-Reply-To: <577020@nixpkgs.nixlore.dev>
References: <577020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577020/commits/16b673adb4465f1c2b8678a319289d799555bf3f
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/grafana-alloy/beyla.json  | 10 ++++
 pkgs/by-name/gr/grafana-alloy/package.nix | 57 ++++++++++++-----------
 pkgs/by-name/gr/grafana-alloy/update.sh   | 50 ++++++++++++++++++++
 3 files changed, 90 insertions(+), 27 deletions(-)
 create mode 100644 pkgs/by-name/gr/grafana-alloy/beyla.json
 create mode 100755 pkgs/by-name/gr/grafana-alloy/update.sh

diff --git a/pkgs/by-name/gr/grafana-alloy/beyla.json b/pkgs/by-name/gr/grafana-alloy/beyla.json
new file mode 100644
index 000000000000..3a8a1cbb7734
--- /dev/null
+++ b/pkgs/by-name/gr/grafana-alloy/beyla.json
@@ -0,0 +1,10 @@
+{
+  "amd64": {
+    "url": "https://github.com/grafana/beyla/releases/download/v3.38.0/beyla-linux-amd64-v3.38.0.tar.gz",
+    "hash": "sha256-fXYKankF3Pyf0EaJZLGf4XKPCoPdVBFSQ+c0bI+vN7w="
+  },
+  "arm64": {
+    "url": "https://github.com/grafana/beyla/releases/download/v3.38.0/beyla-linux-arm64-v3.38.0.tar.gz",
+    "hash": "sha256-pvxuhALS3T33AnEZgTVSkBdYSNa/W0NxoGxCXYv+lYY="
+  }
+}
diff --git a/pkgs/by-name/gr/grafana-alloy/package.nix b/pkgs/by-name/gr/grafana-alloy/package.nix
index 99a6e84e4ed4..d90ec62774ee 100644
--- a/pkgs/by-name/gr/grafana-alloy/package.nix
+++ b/pkgs/by-name/gr/grafana-alloy/package.nix
@@ -1,37 +1,54 @@
 {
   lib,
   stdenv,
+  fetchurl,
   fetchFromGitHub,
   fetchNpmDeps,
-  buildGoModule,
+  buildGo127Module,
   buildNpmPackage,
   systemdLibs,
   installShellFiles,
   versionCheckHook,
   nixosTests,
-  nix-update-script,
   lld,
   useLLD ? stdenv.hostPlatform.isArmv7,
+  withBeyla ?
+    stdenv.targetPlatform.system == "x86_64-linux" || stdenv.targetPlatform.system == "aarch64-linux",
 }:
-
-let
-  beylaVersion = "v3.9.8";
-in
-
-buildGoModule (finalAttrs: {
+buildGo127Module (finalAttrs: {
   pname = "grafana-alloy";
-  version = "1.17.1";
+  version = "1.21.0";
+  strictDeps = true;
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "grafana";
     repo = "alloy";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-4HjOerOe+v8GkKgID/oBm5Rt7nQiHjucAQkSYGY5zZs=";
+    hash = "sha256-/RIYG1ScuDm5fz3DcmGo6bgtecnX5upDSJxfI9c/96c=";
   };
 
+  postUnpack = lib.optionalString withBeyla (
+    let
+      inherit (stdenv.targetPlatform) system;
+      arch =
+        {
+          x86_64-linux = "amd64";
+          aarch64-linux = "arm64";
+        }
+        .${system} or (throw "Unsupported system: ${system}");
+      beyla = builtins.fromJSON (builtins.readFile ./beyla.json);
+    in
+    ''
+      tar -xf ${
+        fetchurl { inherit (beyla.${arch}) url hash; }
+      } -C source/internal/component/beyla/ebpf/binaries/${arch} beyla
+    ''
+  );
+
   npmDeps = fetchNpmDeps {
     src = "${finalAttrs.src}/internal/web/ui";
-    hash = "sha256-eGyKXsZzyDovsMY2U1uAOn22nyRTYGJT+kEh61857Ls=";
+    hash = "sha256-rUXEnlgIr+YuQI1abqoUmJMFoYpl41snjbhXVeZNCaU=";
   };
 
   frontend = buildNpmPackage {
@@ -58,18 +75,12 @@ buildGoModule (finalAttrs: {
     # Use only the system CA store. The embedded fallback bundle does not get cacert updates.
     substituteInPlace flowcmd/flowcmd.go \
       --replace-fail '_ "golang.org/x/crypto/x509roots/fallback"' ""
-
-    goSumBeylaVersion="$(grep beyla go.sum | head -1 | cut -d ' ' -f2)"
-    if [[ "$goSumBeylaVersion" != "${beylaVersion}" ]];then
-      echo "beyla version in go.sum ($goSumBeylaVersion) doesn't match the one set in the expression (${beylaVersion}), needs updating."
-      exit 1
-    fi
   '';
 
   modRoot = "collector";
 
   proxyVendor = true;
-  vendorHash = "sha256-C6qVdSfTwmjseCjXKn5f9Q9mn3EBg31CQlLk5QY4YRY=";
+  vendorHash = "sha256-PmVzCrp7UmUQrPPjoa422SPoHhbDROcGPYbh8inl3wk=";
 
   subPackages = [ "." ];
 
@@ -81,7 +92,6 @@ buildGoModule (finalAttrs: {
     "-X github.com/grafana/alloy/internal/build.Revision=v${finalAttrs.version}"
     "-X github.com/grafana/alloy/internal/build.BuildUser=nix@nixpkgs"
     "-X github.com/grafana/alloy/internal/build.BuildDate=1970-01-01T00:00:00Z"
-    "-X github.com/grafana/beyla/pkg/buildinfo=${beylaVersion}"
   ];
 
   tags = [
@@ -136,14 +146,7 @@ buildGoModule (finalAttrs: {
     tests = {
       inherit (nixosTests) alloy;
     };
-    updateScript = nix-update-script {
-      extraArgs = [
-        "--version-regex"
-        "v(.+)"
-      ];
-    };
-    # For nix-update to be able to find and update the hash.
-    inherit (finalAttrs) npmDeps;
+    updateScript = ./update.sh;
   };
 
   meta = {
diff --git a/pkgs/by-name/gr/grafana-alloy/update.sh b/pkgs/by-name/gr/grafana-alloy/update.sh
new file mode 100755
index 000000000000..c110472e103f
--- /dev/null
+++ b/pkgs/by-name/gr/grafana-alloy/update.sh
@@ -0,0 +1,50 @@
+#!/usr/bin/env nix-shell
+#! nix-shell -I nixpkgs=./. -i bash -p nix-update curl yq jq
+
+set -euo pipefail
+
+nix-update grafana-alloy --version-regex='^v([0-9.]+)$'
+
+version="$(
+  nix-instantiate \
+    --eval \
+    -E "with import "$(dirname "${BASH_SOURCE[0]}")/../../../.." {}; lib.getVersion grafana-alloy" |
+    tr -d \"
+)"
+
+beyla_version="$(
+  curl -s "https://raw.githubusercontent.com/grafana/alloy/v${version}/internal/component/beyla/ebpf/internal/config/gen/beyla/beyla_version.yaml" |
+    yq -r '.version' |
+    tr -d v
+)"
+
+url() {
+  arch="$1"
+  printf 'https://github.com/grafana/beyla/releases/download/v%s/beyla-linux-%s-v%s.tar.gz' "$beyla_version" "$arch" "$beyla_version"
+}
+amd64_url="$(url amd64)"
+arm64_url="$(url arm64)"
+
+hash() {
+  url="$1"
+  nix-prefetch-url "$url" 2>/dev/null |
+    xargs nix-hash --type sha256 --to-sri
+}
+amd64_hash="$(hash "$amd64_url")"
+arm64_hash="$(hash "$arm64_url")"
+
+jq \
+  --arg amd64_url "$amd64_url" \
+  --arg amd64_hash "$amd64_hash" \
+  --arg arm64_url "$arm64_url" \
+  --arg arm64_hash "$arm64_hash" \
+  --null-input '{
+  "amd64": {
+    "url": $amd64_url,
+    "hash": $amd64_hash
+  },
+  "arm64": {
+    "url": $arm64_url,
+    "hash": $arm64_hash
+  },
+}' >"$(dirname "${BASH_SOURCE[0]}")/beyla.json"
