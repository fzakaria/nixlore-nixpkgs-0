From: "Julien Moutinho" <julm@sourcephile.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/26] bonfire: fetch `yarn.lock` from `$out/src` to include any patch
Date: Fri, 07 Aug 2026 02:45:59 +0000
Message-ID: <550073.patch.60d9a1f0176f@nixpkgs.nixlore.dev>
In-Reply-To: <550073@nixpkgs.nixlore.dev>
References: <550073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550073/commits/60d9a1f0176f9fe58ec5ae2732a6df90822ed9fa
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bo/bonfire/generic.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/bo/bonfire/generic.nix b/pkgs/by-name/bo/bonfire/generic.nix
index 5edf5b4b2b97..97dd93199154 100644
--- a/pkgs/by-name/bo/bonfire/generic.nix
+++ b/pkgs/by-name/bo/bonfire/generic.nix
@@ -257,7 +257,7 @@ beamPkgs.mixRelease (
 
               package = finalAttrs.passthru.yarn-berry.fetchYarnBerryDeps {
                 name = "${pname}-yarn-deps";
-                yarnLock = "${finalAttrs.mixNixDeps.${pname}.src}/assets/yarn.lock";
+                yarnLock = "${finalAttrs.mixNixDeps.${pname}}"+"/src/assets/yarn.lock";
                 hash = lib.readFile (
                   extensions/. + "/${finalAttrs.env.FLAVOUR}/deps/${pname}/yarnBerryOfflineCache.hash"
                 );
@@ -276,7 +276,7 @@ beamPkgs.mixRelease (
                   mkdir -p "pkgs/by-name/bo/bonfire/extensions/${finalAttrs.env.FLAVOUR}/deps/${pname}/"
                   touch "pkgs/by-name/bo/bonfire/extensions/${finalAttrs.env.FLAVOUR}/deps/${pname}"/{yarnBerryOfflineCache.hash,missingHashes.json}
                   nix -L --extra-experimental-features "nix-command" build --no-link -f . \
-                    "bonfire-${finalAttrs.env.FLAVOUR}.mixNixDeps.${pname}.src"
+                    "bonfire-${finalAttrs.env.FLAVOUR}.mixNixDeps.${pname}"
                   yarnLock=$(nix -L --extra-experimental-features "nix-command" eval --raw -f . \
                     "bonfire-${finalAttrs.env.FLAVOUR}.yarnBerryOfflineCaches.${pname}.package.yarnLock")
                   yarn-berry-fetcher missing-hashes "$yarnLock" \
