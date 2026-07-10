From: "Eelco Dolstra" <edolstra@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] system.systemBuilderArgs: Use lazyAttrsOf
Date: Fri, 10 Jul 2026 15:24:56 +0000
Message-ID: <540402.patch.c2e3aede16e3@nixpkgs.nixlore.dev>
In-Reply-To: <540402@nixpkgs.nixlore.dev>
References: <540402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540402/commits/c2e3aede16e3bbbcada1070b9ef3c91b9d2c80b9
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is to make `baseSystem` (i.e. config.system.build.toplevel) more
lazy: evaluating the `name` attribute (e.g. by `nix flake show`)
shouldn't cause thousands of derivations to be instantiated.

Unset value from disabled modules are now passed as null attributes,
but those are filtered out by `mkDerivation` (due to `__ignoreNulls`)
anyway, so this shouldn't change evaluation results.

Assisted-by: Claude Fable 5 <noreply@anthropic.com>
---
 nixos/modules/system/activation/top-level.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/system/activation/top-level.nix b/nixos/modules/system/activation/top-level.nix
index 7ada1c4ae29f..da99061c9940 100644
--- a/nixos/modules/system/activation/top-level.nix
+++ b/nixos/modules/system/activation/top-level.nix
@@ -191,7 +191,13 @@ in
     };
 
     system.systemBuilderArgs = mkOption {
-      type = types.attrsOf types.unspecified;
+      # The laziness of this type is required to keep the WHNF of
+      # `system.build.toplevel` (e.g. its `name` attribute) from forcing
+      # the attribute values, which typically reference store paths.
+      # Attributes whose definitions are disabled by `mkIf` evaluate to
+      # `null` (via the `emptyValue` of `nullOr`) instead of being
+      # removed from the attribute set as `attrsOf` would do.
+      type = types.lazyAttrsOf (types.nullOr types.unspecified);
       internal = true;
       default = { };
       description = ''
