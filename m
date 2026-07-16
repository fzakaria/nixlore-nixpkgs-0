From: "Miroslav Vadkerti" <mvadkert@redhat.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ccusage: sync litellm pricing pin in updateScript
Date: Thu, 16 Jul 2026 20:57:16 +0000
Message-ID: <542709.patch.6cf631626c9a@nixpkgs.nixlore.dev>
In-Reply-To: <542709@nixpkgs.nixlore.dev>
References: <542709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542709/commits/6cf631626c9a92f4b4964bd8c635ee7b25df3d3a
X-GitHub-Login: thrix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `litellmPricing` fetch pins a `BerriAI/litellm` revision that must
track the `litellm` input in ccusage's own `flake.lock` at the matching
tag, so the embedded pricing table stays byte-identical to what upstream
ships. The previous `nix-update-script { }` only refreshed `version` and
the `src`/`cargo` hashes, leaving the pricing pin untouched — so every
automated (r-ryantm) bump silently shipped stale pricing data.

Replace it with a wrapper that runs `nix-update`, then reads the litellm
revision locked at the freshly-bumped tag and rewrites the new
`litellmPricingRev`/`litellmPricingHash` bindings to match.

Assisted-by: Claude Code
Signed-off-by: Miroslav Vadkerti <mvadkert@redhat.com>
---
 pkgs/by-name/cc/ccusage/package.nix | 60 +++++++++++++++++++++++------
 1 file changed, 49 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/cc/ccusage/package.nix b/pkgs/by-name/cc/ccusage/package.nix
index cad32ecb86ea..3e3ef18b70e5 100644
--- a/pkgs/by-name/cc/ccusage/package.nix
+++ b/pkgs/by-name/cc/ccusage/package.nix
@@ -8,22 +8,27 @@
   apple-sdk_15,
   libiconv,
   versionCheckHook,
-  nix-update-script,
+  nix-update,
+  writeShellApplication,
+  curl,
   runCommand,
   jq,
 }:
 
 let
-  # ccusage embeds the LiteLLM model-pricing table at build time. Its build
-  # script otherwise downloads this file from the network, which fails in the
-  # sandbox. Upstream pins the data via a flake input and points
-  # CCUSAGE_PRICING_JSON_PATH at it; mirror that exact revision here so the
-  # build is offline and reproducible (see package.nix + flake.lock in the
-  # upstream repo at tag v20.0.6). Bump this revision together with the package
-  # version; nix-update only refreshes the src and cargo hashes.
+  # ccusage embeds the LiteLLM model-pricing table at build time instead of
+  # downloading it (the Nix sandbox has no network). Upstream pins the exact
+  # data revision via its flake.lock and points CCUSAGE_PRICING_JSON_PATH at it;
+  # we mirror that revision here so the build is offline, reproducible, and
+  # byte-identical to what upstream ships.
+  #
+  # Both values below are kept in sync with the package version by
+  # passthru.updateScript — do not edit them by hand.
+  litellmPricingRev = "f27df8d516802ce4c1b32973992154fe83b851cf";
+  litellmPricingHash = "sha256-zJa6H2EwP9s+hMVs78Y+hwo4UX1dHRtvX5J3MdGh5aI=";
   litellmPricing = fetchurl {
-    url = "https://raw.githubusercontent.com/BerriAI/litellm/f27df8d516802ce4c1b32973992154fe83b851cf/model_prices_and_context_window.json";
-    hash = "sha256-zJa6H2EwP9s+hMVs78Y+hwo4UX1dHRtvX5J3MdGh5aI=";
+    url = "https://raw.githubusercontent.com/BerriAI/litellm/${litellmPricingRev}/model_prices_and_context_window.json";
+    hash = litellmPricingHash;
   };
 in
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -72,7 +77,40 @@ rustPlatform.buildRustPackage (finalAttrs: {
   doInstallCheck = true;
 
   passthru = {
-    updateScript = nix-update-script { };
+    # Plain nix-update only refreshes version + src/cargo hashes; it can't know
+    # about the LiteLLM pricing pin above. This wrapper bumps the package as
+    # usual, then reads the litellm revision that ccusage locks at the new tag
+    # and rewrites litellmPricingRev/litellmPricingHash to match, so automated
+    # (r-ryantm) bumps stay complete instead of shipping stale pricing data.
+    updateScript = lib.getExe (writeShellApplication {
+      name = "ccusage-update";
+      runtimeInputs = [
+        curl
+        jq
+        nix-update
+      ];
+      text = ''
+        set -euo pipefail
+
+        attr="''${UPDATE_NIX_ATTR_PATH:-ccusage}"
+
+        nix-update "$attr"
+
+        version=$(nix-instantiate --eval --raw -A "$attr.version")
+        rev=$(curl --fail --silent --show-error --location \
+          "https://raw.githubusercontent.com/ccusage/ccusage/v''${version}/flake.lock" \
+          | jq --raw-output '.nodes.litellm.locked.rev')
+        hash=$(nix-prefetch-url --type sha256 \
+          "https://raw.githubusercontent.com/BerriAI/litellm/''${rev}/model_prices_and_context_window.json" \
+          | xargs nix --extra-experimental-features nix-command hash convert --hash-algo sha256 --to sri)
+
+        file=$(nix-instantiate --eval --raw -A "$attr.meta.position" | sed -re 's/:[0-9]+$//')
+        sed -i \
+          -e "s|litellmPricingRev = \"[0-9a-f]*\"|litellmPricingRev = \"''${rev}\"|" \
+          -e "s|litellmPricingHash = \"sha256-[^\"]*\"|litellmPricingHash = \"''${hash}\"|" \
+          "$file"
+      '';
+    });
 
     tests = {
       # With no agent data on disk, ccusage must still emit a valid, empty JSON
