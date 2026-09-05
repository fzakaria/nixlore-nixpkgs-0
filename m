From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cel-go: 0.31.0 -> 0.32.0
Date: Sat, 05 Sep 2026 22:26:27 +0000
Message-ID: <560345.patch.6891bc048f55@nixpkgs.nixlore.dev>
In-Reply-To: <560345@nixpkgs.nixlore.dev>
References: <560345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560345/commits/6891bc048f55fe55c9c2fba056a838021b444969
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

changelog: https://github.com/cel-expr/cel-go/releases/tag/v0.32.0

diff: https://github.com/cel-expr/cel-go/compare/v0.31.0...v0.32.0
---
 pkgs/by-name/ce/cel-go/package.nix | 41 +++---------------------------
 pkgs/by-name/ce/cel-go/update.sh   | 19 --------------
 2 files changed, 3 insertions(+), 57 deletions(-)
 delete mode 100755 pkgs/by-name/ce/cel-go/update.sh

diff --git a/pkgs/by-name/ce/cel-go/package.nix b/pkgs/by-name/ce/cel-go/package.nix
index d749a04589fc..d11c2e1c1bb5 100644
--- a/pkgs/by-name/ce/cel-go/package.nix
+++ b/pkgs/by-name/ce/cel-go/package.nix
@@ -3,41 +3,21 @@
   buildGoModule,
   fetchFromGitHub,
 }:
-let
-  cel-spec = buildGoModule (finalAttrs: {
-    pname = "cel-spec";
-    version = "0.25.2";
 
-    src = fetchFromGitHub {
-      owner = "cel-expr";
-      repo = "cel-spec";
-      tag = "v${finalAttrs.version}";
-      hash = "sha256-aNyBGUlpTqILCiQHo7BxaZShI6q9xgtRegywd+jQSlo=";
-    };
-
-    vendorHash = "sha256-7Ngemih4jRO6VHSH2QxU/p1Q/E/ukUZ5wuUbZzRj6kA=";
-
-    installPhase = ''
-      runHook preInstall
-      cp -r . $out
-      runHook postInstall
-    '';
-  });
-in
 buildGoModule (finalAttrs: {
   pname = "cel-go";
-  version = "0.31.0";
+  version = "0.32.0";
 
   src = fetchFromGitHub {
     owner = "cel-expr";
     repo = "cel-go";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-d2qteEY7aRKvzD+uF7uNibUv5dECaL61NogbZfd3cAQ=";
+    hash = "sha256-sFS6Kei7KpNFdjR5pyicTZdIDYZi5Juxab4YzgB25sM=";
   };
 
   modRoot = "repl";
 
-  vendorHash = "sha256-SetkDfzfR/zqkNirGeGlczvV5h/CM9GiAPP2pKq6QDU=";
+  vendorHash = "sha256-kJhpVH+Ak2/yICshXreVgPs5W/Cq63l+FwUMW6G1l8k=";
 
   subPackages = [
     "main"
@@ -48,25 +28,10 @@ buildGoModule (finalAttrs: {
     "-w"
   ];
 
-  postPatch = ''
-    substituteInPlace repl/go.mod \
-      --replace-fail "../../cel-spec" "./cel-spec"
-  '';
-
-  preBuild = ''
-    mkdir cel-spec
-    cp -r ${cel-spec}/* cel-spec
-  '';
-
   postInstall = ''
     mv $out/bin/{main,cel-go}
   '';
 
-  passthru = {
-    inherit cel-spec;
-    updateScript = ./update.sh;
-  };
-
   meta = {
     changelog = "https://github.com/cel-expr/cel-go/releases/tag/${finalAttrs.src.tag}";
     description = "Fast, portable, non-Turing complete expression evaluation with gradual typing";
diff --git a/pkgs/by-name/ce/cel-go/update.sh b/pkgs/by-name/ce/cel-go/update.sh
deleted file mode 100755
index b0e22783692c..000000000000
--- a/pkgs/by-name/ce/cel-go/update.sh
+++ /dev/null
@@ -1,19 +0,0 @@
-#!/usr/bin/env nix-shell
-#!nix-shell -i bash -p curl jq nix bash nix-update
-
-set -eou pipefail
-
-PACKAGE_DIR=$(realpath $(dirname $0))
-
-latestTag=$(curl ${GITHUB_TOKEN:+-u ":$GITHUB_TOKEN"} -sL https://api.github.com/repos/google/cel-go/releases/latest | jq --raw-output .tag_name)
-latestVersion=$(echo "$latestTag" | sed 's/^v//')
-
-currentVersion=$(nix-instantiate --eval -E "with import ./. {}; cel-go.version or (lib.getVersion cel-go)" | tr -d '"')
-
-if [[ "$currentVersion" == "$latestVersion" ]]; then
-    echo "package is up-to-date: $currentVersion"
-    exit 0
-fi
-
-nix-update cel-go
-nix-update cel-go.cel-spec
