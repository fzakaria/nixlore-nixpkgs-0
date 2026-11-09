From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] ccusage: fix update script
Date: Mon, 09 Nov 2026 14:18:38 +0000
Message-ID: <585495.patch.c3f8ae4f7282@nixpkgs.nixlore.dev>
In-Reply-To: <585495@nixpkgs.nixlore.dev>
References: <585495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585495/commits/c3f8ae4f7282b1b9f763562f71f22eec8ceee775
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cc/ccusage/package.nix | 21 +++++++++------------
 1 file changed, 9 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/cc/ccusage/package.nix b/pkgs/by-name/cc/ccusage/package.nix
index 155f0e4f0944..f07985851bda 100644
--- a/pkgs/by-name/cc/ccusage/package.nix
+++ b/pkgs/by-name/cc/ccusage/package.nix
@@ -25,10 +25,10 @@ let
   #
   # Both values below are kept in sync with the package version by
   # passthru.updateScript — do not edit them by hand.
-  litellmPricingRev = "d7620c77a1ebaf30bb55f31030418b9da2f8cd21";
+  litellmPricingUrl = "https://raw.githubusercontent.com/BerriAI/litellm/d7620c77a1ebaf30bb55f31030418b9da2f8cd21/model_prices_and_context_window.json";
   litellmPricingHash = "sha256-Sy6wvAfplUF6fhCjm0Qvts2Vsd88qfy1gKGJ0JS2c1U=";
   litellmPricing = fetchurl {
-    url = "https://raw.githubusercontent.com/BerriAI/litellm/${litellmPricingRev}/model_prices_and_context_window.json";
+    url = litellmPricingUrl;
     hash = litellmPricingHash;
   };
 in
@@ -80,11 +80,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
   doInstallCheck = true;
 
   passthru = {
-    # Plain nix-update only refreshes version + src/cargo hashes; it can't know
-    # about the LiteLLM pricing pin above. This wrapper bumps the package as
-    # usual, then reads the litellm revision that ccusage locks at the new tag
-    # and rewrites litellmPricingRev/litellmPricingHash to match, so automated
-    # (r-ryantm) bumps stay complete instead of shipping stale pricing data.
     updateScript = lib.getExe (writeShellApplication {
       name = "ccusage-update";
       runtimeInputs = [
@@ -100,16 +95,18 @@ rustPlatform.buildRustPackage (finalAttrs: {
         nix-update "$attr"
 
         version=$(nix-instantiate --eval --raw -A "$attr.version")
-        rev=$(curl --fail --silent --show-error --location \
+        if ! url=$(curl --fail --silent --show-error --location \
           "https://raw.githubusercontent.com/ccusage/ccusage/v''${version}/flake.lock" \
-          | jq --raw-output '.nodes.litellm.locked.rev')
-        hash=$(nix-prefetch-url --type sha256 \
-          "https://raw.githubusercontent.com/BerriAI/litellm/''${rev}/model_prices_and_context_window.json" \
+          | jq --exit-status --raw-output '.nodes[.nodes.root.inputs.litellm].locked.url'); then
+          echo "Could not find the LiteLLM pricing URL in ccusage v$version flake.lock" >&2
+          exit 1
+        fi
+        hash=$(nix-prefetch-url --type sha256 "$url" \
           | xargs nix --extra-experimental-features nix-command hash convert --hash-algo sha256 --to sri)
 
         file=$(nix-instantiate --eval --raw -A "$attr.meta.position" | sed -re 's/:[0-9]+$//')
         sed -i \
-          -e "s|litellmPricingRev = \"[0-9a-f]*\"|litellmPricingRev = \"''${rev}\"|" \
+          -e "s|litellmPricingUrl = \"[^\"]*\"|litellmPricingUrl = \"''${url}\"|" \
           -e "s|litellmPricingHash = \"sha256-[^\"]*\"|litellmPricingHash = \"''${hash}\"|" \
           "$file"
       '';
