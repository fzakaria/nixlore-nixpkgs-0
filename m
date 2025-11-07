From: "Jasi" <normalc@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] duckstation: 0.1-9787-unstable-2025-10-13 -> 0.1-9903
Date: Fri, 07 Nov 2025 15:46:17 +0000
Message-ID: <459495.patch.555f7c9c65ae@nixpkgs.nixlore.dev>
In-Reply-To: <459495@nixpkgs.nixlore.dev>
References: <459495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459495/commits/555f7c9c65aed596840bc4a1b0f064a1fe101a1e
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/du/duckstation/package.nix  | 6 +++---
 pkgs/by-name/du/duckstation/sources.json | 6 +++---
 pkgs/by-name/du/duckstation/update.sh    | 4 ++--
 3 files changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/du/duckstation/package.nix b/pkgs/by-name/du/duckstation/package.nix
index e84c5306363f..6ddc323cfa0c 100644
--- a/pkgs/by-name/du/duckstation/package.nix
+++ b/pkgs/by-name/du/duckstation/package.nix
@@ -64,13 +64,13 @@ let
 
   linuxDrv = llvmPackages.stdenv.mkDerivation (finalAttrs: {
     pname = "duckstation";
-    version = "0.1-9787-unstable-2025-10-13";
+    version = pkgSources.duckstation.version;
 
     src = fetchFromGitHub {
       owner = "stenzek";
       repo = "duckstation";
-      rev = "8f0c9dd171210dfd7f06223a393e2565abbaabf3";
-      hash = "sha256-CzHWdY0RaGBB6CY3PzHHHbq3/Mbf6WtUm6Dizr0IW6I=";
+      tag = "v${finalAttrs.version}";
+      hash = pkgSources.duckstation.hash_linux;
     };
 
     # TODO: Remove once this is fixed upstream.
diff --git a/pkgs/by-name/du/duckstation/sources.json b/pkgs/by-name/du/duckstation/sources.json
index a4db277a14d0..2e258e9e0068 100644
--- a/pkgs/by-name/du/duckstation/sources.json
+++ b/pkgs/by-name/du/duckstation/sources.json
@@ -1,8 +1,8 @@
 {
   "duckstation": {
-    "version": "0.1-9669",
-    "hash_linux": "sha256-Q3vU4PaHMHzA8MTxLQbR++ND4L0iRMw6M7J74jyWBKI=",
-    "hash_darwin": "sha256-qbY1xKqjYAoxU5EWSFRq8Quu3bZBHHsS8nqnLW3xT+k="
+    "version": "0.1-9903",
+    "hash_linux": "sha256-CzHWdY0RaGBB6CY3PzHHHbq3/Mbf6WtUm6Dizr0IW6I=",
+    "hash_darwin": "sha256-7gVpINajfRRDLYBQMQBQtBELosvROiQzTEa2zZbtK44="
   },
   "discord_rpc": {
     "rev": "cc59d26d1d628fbd6527aac0ac1d6301f4978b92",
diff --git a/pkgs/by-name/du/duckstation/update.sh b/pkgs/by-name/du/duckstation/update.sh
index 2e82fa5347e4..0e02fba855bb 100755
--- a/pkgs/by-name/du/duckstation/update.sh
+++ b/pkgs/by-name/du/duckstation/update.sh
@@ -23,13 +23,13 @@ duckstation_storepath=$(nix --extra-experimental-features "nix-command flakes" f
 pinned_versions=$duckstation_storepath/scripts/deps/versions
 
 echo "Using pinned discord_rpc..."
-discord_rpc_rev=$(grep "DISCORD_RPC=" "$pinned_versions" | sed 's|.*=||g')
+discord_rpc_rev=$(grep "DISCORD_RPC_COMMIT=" "$pinned_versions" | sed 's|.*=||g')
 discord_rpc_hash=$(nix --extra-experimental-features "nix-command flakes" \
   flake prefetch github:stenzek/discord-rpc/"$discord_rpc_rev" --json |
   jq -r '.hash')
 
 echo "Using pinned shaderc..."
-shaderc_rev=$(grep "SHADERC=" "$pinned_versions" | sed 's|.*=||g')
+shaderc_rev=$(grep "SHADERC_COMMIT=" "$pinned_versions" | sed 's|.*=||g')
 shaderc_hash=$(nix --extra-experimental-features "nix-command flakes" flake prefetch github:stenzek/shaderc/"$shaderc_rev" --json | jq -r '.hash')
 
 echo "Fetching latest chtdb commit..."
