From: "Julien Moutinho" <julm@sourcephile.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/26] bonfire: remove `mixEnv`
Date: Fri, 07 Aug 2026 02:45:47 +0000
Message-ID: <550073.patch.0cfa8f90bc82@nixpkgs.nixlore.dev>
In-Reply-To: <550073@nixpkgs.nixlore.dev>
References: <550073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550073/commits/0cfa8f90bc8253195c301e3e7c0ee1e66ff3589e
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bo/bonfire/generic.nix    | 4 +---
 pkgs/by-name/bo/bonfire/mix-update.nix | 4 ++--
 2 files changed, 3 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/bo/bonfire/generic.nix b/pkgs/by-name/bo/bonfire/generic.nix
index a9efe298d9ae..f65cfaf9b1b0 100644
--- a/pkgs/by-name/bo/bonfire/generic.nix
+++ b/pkgs/by-name/bo/bonfire/generic.nix
@@ -472,7 +472,6 @@ beamPkgs.mixRelease (
                 # Explanation: let the dependency inherit the environment variables
                 # because some are used in `config/`.
                 env = finalAttrs.env // previousArgs.env or { };
-                inherit (finalAttrs) mixEnv;
                 postConfigure = previousArgs.postConfigure or "" + ''
                   cp --no-preserve=mode -r ${finalAttrs.passthru.bonfire-setup}/extensions .
                 '';
@@ -788,7 +787,6 @@ beamPkgs.mixRelease (
                   );
             };
       };
-      mixEnv = "prod";
       # Explanation: incompatible with `surface`.
       # Issue: https://github.com/surface-ui/surface/issues/762
       erlangDeterministicBuilds = false;
@@ -909,7 +907,7 @@ beamPkgs.mixRelease (
         ''
           rm -rf priv/repo/*
           mkdir -p priv/repo/migrations/
-          for file in _build/${finalAttrs.mixEnv}/lib/bonfire_*/priv/repo/migrations/*; do
+          for file in _build/prod/lib/bonfire_*/priv/repo/migrations/*; do
             cp -ft priv/repo/migrations/ "$file"
           done
         ''
diff --git a/pkgs/by-name/bo/bonfire/mix-update.nix b/pkgs/by-name/bo/bonfire/mix-update.nix
index 682939134c04..303fb8effb80 100644
--- a/pkgs/by-name/bo/bonfire/mix-update.nix
+++ b/pkgs/by-name/bo/bonfire/mix-update.nix
@@ -68,8 +68,8 @@ beamPkgs.mixRelease (
     buildPhase = ''
       mix local.hex --force --if-missing
       mix local.rebar --force --if-missing
-      mix deps.get --only ${packageAttrs.mixEnv}
-      mix deps.nix --env ${packageAttrs.mixEnv}
+      mix deps.get --only prod
+      mix deps.nix --env prod
       nixfmt deps.nix
     '';
     installPhase = ''
