From: "Julien Moutinho" <julm@sourcephile.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/26] bonfire: fix `updateScript` to write in expected paths
Date: Fri, 07 Aug 2026 02:45:54 +0000
Message-ID: <550073.patch.a767d95afe45@nixpkgs.nixlore.dev>
In-Reply-To: <550073@nixpkgs.nixlore.dev>
References: <550073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550073/commits/a767d95afe458b6be4c84aedd8663700227f46c9
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bo/bonfire/generic.nix | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/bo/bonfire/generic.nix b/pkgs/by-name/bo/bonfire/generic.nix
index 84a7b0155110..c90243dfd9f0 100644
--- a/pkgs/by-name/bo/bonfire/generic.nix
+++ b/pkgs/by-name/bo/bonfire/generic.nix
@@ -183,7 +183,7 @@ beamPkgs.mixRelease (
                       else
                         originalCargoLock
                     } \
-                      'pkgs/by-name/bo/bonfire-${finalAttrs.env.FLAVOUR}/deps/${finalBeam.env.beamModuleName}/Cargo.lock'
+                      'pkgs/by-name/bo/bonfire/extensions/${finalAttrs.env.FLAVOUR}/deps/${finalBeam.env.beamModuleName}/Cargo.lock'
                   '';
                 };
             };
@@ -272,17 +272,17 @@ beamPkgs.mixRelease (
                 ];
                 text = ''
                   set -eux
-                  mkdir -p "pkgs/by-name/bo/bonfire-${finalAttrs.env.FLAVOUR}/deps/${pname}/"
-                  touch "pkgs/by-name/bo/bonfire-${finalAttrs.env.FLAVOUR}/deps/${pname}"/{yarnBerryOfflineCache.hash,missingHashes.json}
+                  mkdir -p "pkgs/by-name/bo/bonfire/extensions/${finalAttrs.env.FLAVOUR}/deps/${pname}/"
+                  touch "pkgs/by-name/bo/bonfire/extensions/${finalAttrs.env.FLAVOUR}/deps/${pname}"/{yarnBerryOfflineCache.hash,missingHashes.json}
                   nix -L --extra-experimental-features "nix-command" build --no-link -f . \
                     "bonfire-${finalAttrs.env.FLAVOUR}.mixNixDeps.${pname}.src"
                   yarnLock=$(nix -L --extra-experimental-features "nix-command" eval --raw -f . \
                     "bonfire-${finalAttrs.env.FLAVOUR}.yarnBerryOfflineCaches.${pname}.package.yarnLock")
                   yarn-berry-fetcher missing-hashes "$yarnLock" \
-                    >"pkgs/by-name/bo/bonfire-${finalAttrs.env.FLAVOUR}/deps/${pname}/missingHashes.json"
+                    >"pkgs/by-name/bo/bonfire/extensions/${finalAttrs.env.FLAVOUR}/deps/${pname}/missingHashes.json"
                   nurl --expr "let pkgs = import ./. {}; in
                     pkgs.bonfire-${finalAttrs.env.FLAVOUR}.yarnBerryOfflineCaches.${pname}.package
-                  " --hash >"pkgs/by-name/bo/bonfire-${finalAttrs.env.FLAVOUR}/deps/${pname}/yarnBerryOfflineCache.hash"
+                  " --hash >"pkgs/by-name/bo/bonfire/extensions/${finalAttrs.env.FLAVOUR}/deps/${pname}/yarnBerryOfflineCache.hash"
                 '';
               };
 
@@ -582,11 +582,11 @@ beamPkgs.mixRelease (
                             name = "ex_cldr-update";
                             runtimeInputs = [ nurl ];
                             text = ''
-                              mkdir -p pkgs/by-name/bo/bonfire-${finalAttrs.env.FLAVOUR}/deps/ex_cldr/
+                              mkdir -p pkgs/by-name/bo/bonfire/extensions/${finalAttrs.env.FLAVOUR}/deps/ex_cldr/
                               nurl --hash --expr 'let pkgs = import ./. {}; in
                                 pkgs.bonfire-${finalAttrs.env.FLAVOUR}.mixNixDeps.ex_cldr.src.overrideAttrs (previousMixPkg:
                                   { nativeBuildInputs = previousMixPkg.nativeBuildInputs or [] ++ [ pkgs.cacert ]; })
-                              ' >pkgs/by-name/bo/bonfire-${finalAttrs.env.FLAVOUR}/deps/ex_cldr/fetchFromGitHub.hash
+                              ' >pkgs/by-name/bo/bonfire/extensions/${finalAttrs.env.FLAVOUR}/deps/ex_cldr/fetchFromGitHub.hash
                             '';
                           };
                         };
