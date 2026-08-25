From: "ak2k" <19240940+ak2k@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] treewide: drop manual pnpm install-state removal
Date: Tue, 25 Aug 2026 01:06:27 +0000
Message-ID: <556271.patch.2c900f5ef9bd@nixpkgs.nixlore.dev>
In-Reply-To: <556271@nixpkgs.nixlore.dev>
References: <556271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556271/commits/2c900f5ef9bda52de3b3a00d130776f12e3923d6
X-GitHub-Login: ak2k
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pnpmConfigHook does this now. Deletions before a later pnpm command
stay in etherpad-lite and n8n.

Assisted-by: Claude Code (Claude Opus 5, claude-opus-5; Claude Opus 5.5, claude-opus-5-5; Claude Fable 5, claude-fable-5)
---
 pkgs/by-name/ba/bash-language-server/package.nix   | 5 -----
 pkgs/by-name/co/concurrently/package.nix           | 3 ---
 pkgs/by-name/do/dotagents/package.nix              | 1 -
 pkgs/by-name/em/emmet-language-server/package.nix  | 4 +---
 pkgs/by-name/et/etherpad-lite/package.nix          | 3 ---
 pkgs/by-name/fi/firecrawl-cli/package.nix          | 2 --
 pkgs/by-name/fi/firecrawl-mcp/package.nix          | 2 --
 pkgs/by-name/gh/ghost-cli/package.nix              | 3 ---
 pkgs/by-name/tu/turborepo-remote-cache/package.nix | 2 --
 pkgs/by-name/vu/vue-language-server/package.nix    | 3 ---
 10 files changed, 1 insertion(+), 27 deletions(-)

diff --git a/pkgs/by-name/ba/bash-language-server/package.nix b/pkgs/by-name/ba/bash-language-server/package.nix
index 7d9c1f2e4ef3..dd20b316c122 100644
--- a/pkgs/by-name/ba/bash-language-server/package.nix
+++ b/pkgs/by-name/ba/bash-language-server/package.nix
@@ -57,8 +57,6 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   '';
 
   preInstall = ''
-    # remove unnecessary files
-    rm node_modules/.modules.yaml
     # `pnpm prune` doesn't support monorepos, and with pnpm 12 it also tries
     # to verify the lockfile against supply-chain policies over the network.
     # Reinstall production dependencies only instead, as `pnpm prune --help`
@@ -74,9 +72,6 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     find -type f \( -name "*.ts" -o -name "*.map" \) -exec rm -rf {} +
     # https://github.com/pnpm/pnpm/issues/3645
     find node_modules server/node_modules -xtype l -delete
-
-    # remove non-deterministic files
-    rm node_modules/.modules.yaml
   '';
 
   installPhase = ''
diff --git a/pkgs/by-name/co/concurrently/package.nix b/pkgs/by-name/co/concurrently/package.nix
index cfaaebbbba5e..b4b35aa7acce 100644
--- a/pkgs/by-name/co/concurrently/package.nix
+++ b/pkgs/by-name/co/concurrently/package.nix
@@ -53,9 +53,6 @@ stdenv.mkDerivation (finalAttrs: {
     find -type f \( -name "*.ts" -o -name "*.map" \) -exec rm -rf {} +
     # https://github.com/pnpm/pnpm/issues/3645
     find node_modules -xtype l -delete
-
-    # remove non-deterministic files
-    rm node_modules/{.modules.yaml,.pnpm-workspace-state-v1.json}
   '';
 
   installPhase = ''
diff --git a/pkgs/by-name/do/dotagents/package.nix b/pkgs/by-name/do/dotagents/package.nix
index b8f34e86ab96..c00eeea9657d 100644
--- a/pkgs/by-name/do/dotagents/package.nix
+++ b/pkgs/by-name/do/dotagents/package.nix
@@ -64,7 +64,6 @@ stdenvNoCC.mkDerivation (finalAttrs: {
       --prod
     find packages/*/dist -type f \( -name "*.d.ts" -o -name "*.map" \) -delete
     find node_modules packages/*/node_modules -xtype l -delete
-    rm node_modules/.modules.yaml
   '';
 
   installPhase = ''
diff --git a/pkgs/by-name/em/emmet-language-server/package.nix b/pkgs/by-name/em/emmet-language-server/package.nix
index a8cc88056844..875afde70bfa 100644
--- a/pkgs/by-name/em/emmet-language-server/package.nix
+++ b/pkgs/by-name/em/emmet-language-server/package.nix
@@ -39,14 +39,12 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     pnpm
   ];
 
-  # remove unnecessary and non-deterministic files
+  # remove unnecessary files
   preInstall = ''
     CI=true pnpm --ignore-scripts --prod prune
     find -type f \( -name "*.ts" -o -name "*.map" \) -exec rm -rf {} +
     # https://github.com/pnpm/pnpm/issues/3645
     find node_modules -xtype l -delete
-
-    rm node_modules/.modules.yaml
   '';
 
   installPhase = ''
diff --git a/pkgs/by-name/et/etherpad-lite/package.nix b/pkgs/by-name/et/etherpad-lite/package.nix
index 526831faf49f..9fd45ad2ecee 100644
--- a/pkgs/by-name/et/etherpad-lite/package.nix
+++ b/pkgs/by-name/et/etherpad-lite/package.nix
@@ -56,9 +56,6 @@ stdenv.mkDerivation (finalAttrs: {
     rm node_modules/.modules.yaml
     CI=true pnpm prune --prod --ignore-scripts
     find -type f \( -name "*.d.ts" -o -name "*.map" \) -exec rm -rf {} +
-
-    # remove non-deterministic files
-    rm node_modules/.modules.yaml
   '';
 
   # Upstream scripts uses `pnpm run prod` which is equivalent to
diff --git a/pkgs/by-name/fi/firecrawl-cli/package.nix b/pkgs/by-name/fi/firecrawl-cli/package.nix
index 3020bb28f3ea..83e952428283 100644
--- a/pkgs/by-name/fi/firecrawl-cli/package.nix
+++ b/pkgs/by-name/fi/firecrawl-cli/package.nix
@@ -68,8 +68,6 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     find -type f \( -name "*.ts" -o -name "*.map" \) -exec rm -rf {} +
     # https://github.com/pnpm/pnpm/issues/3645
     find node_modules -xtype l -delete
-    # - remove non-deterministic files
-    rm node_modules/{.modules.yaml,.pnpm-workspace-state-v1.json}
     # - copy over node modules
     cp -r dist node_modules $out/lib/firecrawl-cli
     cp package.json $out/lib/firecrawl-cli
diff --git a/pkgs/by-name/fi/firecrawl-mcp/package.nix b/pkgs/by-name/fi/firecrawl-mcp/package.nix
index 7724d45596c1..0e59b2968e19 100644
--- a/pkgs/by-name/fi/firecrawl-mcp/package.nix
+++ b/pkgs/by-name/fi/firecrawl-mcp/package.nix
@@ -61,8 +61,6 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     find -type f \( -name "*.ts" -o -name "*.map" \) -exec rm -rf {} +
     # https://github.com/pnpm/pnpm/issues/3645
     find node_modules -xtype l -delete
-    # - remove non-deterministic files
-    rm node_modules/{.modules.yaml,.pnpm-workspace-state-v1.json}
     # - copy over node modules
     cp -r dist node_modules $out/lib/firecrawl-mcp
     cp package.json $out/lib/firecrawl-mcp
diff --git a/pkgs/by-name/gh/ghost-cli/package.nix b/pkgs/by-name/gh/ghost-cli/package.nix
index 035321c5efb3..238f1965c6ef 100644
--- a/pkgs/by-name/gh/ghost-cli/package.nix
+++ b/pkgs/by-name/gh/ghost-cli/package.nix
@@ -52,9 +52,6 @@ stdenv.mkDerivation (finalAttrs: {
 
     # https://github.com/pnpm/pnpm/issues/3645
     find node_modules -xtype l -delete
-
-    # Remove build-directory references from pnpm metadata.
-    rm node_modules/{.modules.yaml,.pnpm-workspace-state-v1.json}
   '';
 
   # Production dependencies are pruned with pnpm above.
diff --git a/pkgs/by-name/tu/turborepo-remote-cache/package.nix b/pkgs/by-name/tu/turborepo-remote-cache/package.nix
index 309ed3b8a2d9..d33d9a11c9a0 100644
--- a/pkgs/by-name/tu/turborepo-remote-cache/package.nix
+++ b/pkgs/by-name/tu/turborepo-remote-cache/package.nix
@@ -54,8 +54,6 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     # Clean up broken symlinks left behind by `pnpm prune`
     # https://github.com/pnpm/pnpm/issues/3645
     find node_modules -xtype l -delete
-     # Remove non-deterministic files
-    rm node_modules/.modules.yaml
     runHook postBuild
   '';
 
diff --git a/pkgs/by-name/vu/vue-language-server/package.nix b/pkgs/by-name/vu/vue-language-server/package.nix
index 12a17927418a..b9733511d155 100644
--- a/pkgs/by-name/vu/vue-language-server/package.nix
+++ b/pkgs/by-name/vu/vue-language-server/package.nix
@@ -60,9 +60,6 @@ stdenv.mkDerivation (finalAttrs: {
 
     # https://github.com/pnpm/pnpm/issues/3645
     find node_modules packages/language-server/node_modules -xtype l -delete
-
-    # remove non-deterministic files
-    rm node_modules/.modules.yaml node_modules/.pnpm-workspace-state-v1.json
   '';
 
   installPhase = ''
