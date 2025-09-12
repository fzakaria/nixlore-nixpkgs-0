From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/16] pkgs/top-level/metrics.nix: use -print0 to insulate us from spaces in find
Date: Fri, 12 Sep 2025 21:11:12 +0000
Message-ID: <442477.patch.79feab6cff53@nixpkgs.nixlore.dev>
In-Reply-To: <442477@nixpkgs.nixlore.dev>
References: <442477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442477/commits/79feab6cff53917a2fd40be55547faf68ea0eee5
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/metrics.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/metrics.nix b/pkgs/top-level/metrics.nix
index ee36532d5c41..c6380b74a667 100644
--- a/pkgs/top-level/metrics.nix
+++ b/pkgs/top-level/metrics.nix
@@ -97,7 +97,7 @@ stdenvNoCC.mkDerivation {
     numBroken="$((num - $qaCountDrv))"
     echo "nix-env.qaCountBroken $numBroken" >> hydra-metrics
 
-    lines="$(find "$nixpkgs" -name "*.nix" -type f | xargs cat | wc -l)"
+    lines="$(find "$nixpkgs" -name "*.nix" -type f -print0 | xargs -0 cat | wc -l)"
     echo "loc $lines" >> hydra-metrics
 
     runHook postBuild
