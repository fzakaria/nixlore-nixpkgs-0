From: "tuhana" <tuhana.cat+git@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cloudflare-warp{,-headless}: fix `updateScript` shell script
Date: Mon, 19 Jan 2026 09:19:10 +0000
Message-ID: <481582.patch.767d9f84279e@nixpkgs.nixlore.dev>
In-Reply-To: <481582@nixpkgs.nixlore.dev>
References: <481582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481582/commits/767d9f84279e5a8ae5f4bfc4c397418548aa84f1
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit a7b16d982a00c8c273f6832dba3db3f305ef4a44)
---
 pkgs/by-name/cl/cloudflare-warp/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/cl/cloudflare-warp/package.nix b/pkgs/by-name/cl/cloudflare-warp/package.nix
index 4bd56963bca8..52796f8defa6 100644
--- a/pkgs/by-name/cl/cloudflare-warp/package.nix
+++ b/pkgs/by-name/cl/cloudflare-warp/package.nix
@@ -151,7 +151,7 @@ stdenv.mkDerivation (finalAttrs: {
             -H 'Accept: application/vnd.github+json' \
             -H 'X-GitHub-Api-Version: 2022-11-28' \
             'https://api.github.com/repos/cloudflare/cloudflare-docs/git/trees/production?recursive=true' |
-            jq 'last(.tree.[] | select(.path | startswith("src/content/warp-releases/linux/ga/"))).path' |
+            jq -r '[.tree[].path | select(startswith("src/content/warp-releases/linux/ga/"))] | max_by(split("/")[-1] | split(".") | map(tonumber?))' |
             rg '([^/]+)\.0\.yaml\b' --only-matching --replace '$1'
         )"
 
