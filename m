From: "NAHO" <90870942+trueNAHO@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/nix-gc: deprecate nix.gc.options string type with attribute set
Date: Fri, 27 Feb 2026 17:36:57 +0000
Message-ID: <494884.patch.d8db6cc4c418@nixpkgs.nixlore.dev>
In-Reply-To: <494884@nixpkgs.nixlore.dev>
References: <494884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494884/commits/d8db6cc4c4189e159b37dfdaac6d45df54d37974
X-GitHub-Login: trueNAHO
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Deprecate the nix.gc.options string type with an attribute set of
strings as a more general application of the NixOS RFC 42.
---
 nixos/modules/services/misc/nix-gc.nix | 24 ++++++++++++++++++++----
 1 file changed, 20 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/services/misc/nix-gc.nix b/nixos/modules/services/misc/nix-gc.nix
index a2aad33b310d..eb076924a841 100644
--- a/nixos/modules/services/misc/nix-gc.nix
+++ b/nixos/modules/services/misc/nix-gc.nix
@@ -61,9 +61,16 @@ in
       };
 
       options = lib.mkOption {
-        default = "";
-        example = "--max-freed $((64 * 1024**3))";
-        type = lib.types.singleLineStr;
+        default = { };
+        example = {
+          max-freed = "$((64 * 1024**3))";
+        };
+        type = with lib.types; either (attrsOf str) str;
+        apply =
+          value:
+          lib.warnIf (lib.oldestSupportedReleaseIsAtLeast 2611 && builtins.isString value)
+            "migrate the `nix.gc.options` string to the `lib.cli.toCommandLineGNU { detachArg = _: true; }` attribute set"
+            value;
         description = ''
           Options given to [`nix-collect-garbage`](https://nixos.org/manual/nix/stable/command-ref/nix-collect-garbage) when the garbage collector is run automatically.
         '';
@@ -85,7 +92,16 @@ in
 
     systemd.services.nix-gc = lib.mkIf config.nix.enable {
       description = "Nix Garbage Collector";
-      script = "exec ${config.nix.package.out}/bin/nix-collect-garbage ${cfg.options}";
+      script = ''
+        exec \
+          ${config.nix.package.out}/bin/nix-collect-garbage \
+          ${
+            if builtins.isString cfg.options then
+              cfg.options
+            else
+              toString (lib.cli.toCommandLineGNU { detachArg = _: true; } cfg.options)
+          }
+      '';
       serviceConfig.Type = "oneshot";
       startAt = lib.optionals cfg.automatic cfg.dates;
       # do not start and delay when switching
