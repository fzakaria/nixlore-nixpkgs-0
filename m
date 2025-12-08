From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] Contracts RFC 189
Date: Mon, 08 Dec 2025 00:11:17 +0000
Message-ID: <432529.rc2596728811@nixpkgs.nixlore.dev>
In-Reply-To: <432529.rc2277874944@nixpkgs.nixlore.dev>
References: <432529@nixpkgs.nixlore.dev> <432529.rc2277874944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432529#discussion_r2596728811
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/nextcloud/default.nix b/nixos/tests/nextcloud/default.nix
> @@ -63,8 +65,20 @@ let
> [...]
> +              "d '/var/lib/backups/nextcloud' 0750 nextcloud root - -"
> +            ];
> +            services.restic.backups.nextcloud = {
> +              repository = "/var/lib/backups/nextcloud";
> +              passwordFile = toString (pkgs.writeText "password" "password");
> +              initialize = true;
> +
> +              fileBackup.consumer = config.services.nextcloud.fileBackup;

trying more:

`config = config.services.nextcloud.fileBackup.other;` makes `config` depend on itself
```
       … while evaluating the attribute 'drvPath'
         at /home/kiara/code/nixpkgs/lib/customisation.nix:418:7:
          417|     // {
          418|       drvPath =
             |       ^
          419|         assert condition;

...

       … from call site
         at /home/kiara/code/nixpkgs/nixos/modules/services/web-apps/nextcloud.nix:1024:5:
         1023|     # cfg.fileBackup.other
         1024|     config.services.nextcloud.fileBackup.other
             |     ^
         1025|

       … while evaluating the module argument `config' in "/home/kiara/code/nixpkgs/nixos/modules/services/web-apps/nextcloud.nix":

       … while evaluating the attribute 'config'
         at /home/kiara/code/nixpkgs/lib/modules.nix:257:21:
          256|                     options
          257|                     config
             |                     ^
          258|                     specialArgs

       error: infinite recursion encountered
       at /home/kiara/code/nixpkgs/lib/derivations.nix:159:9:
          158|         outputName
          159|         drvPath
             |         ^
          160|         name
```
if i [split it out](https://github.com/KiaraGrouwstra/nixpkgs/compare/contracts-b...contracts-b-2) so `.other` is extracted in a qualified manner (rather than directly into `config`), i instead get:

provider `services.nextcloud.fileBackup.provider`'s `.other` thru the consumer depends on the provider which has `other`... infinite recursion
```
       … from call site
         at /home/kiara/code/nixpkgs/nixos/modules/services/web-apps/nextcloud.nix:1591:44:
         1590|       # services.restic = mkIf cfg.enable cfg.fileBackup.other.services.restic;
         1591|       services.restic = if cfg.enable then cfg.fileBackup.other.services.restic else { };
             |                                            ^
         1592|     }

...

       … from call site
         at /home/kiara/code/nixpkgs/nixos/modules/contracts/default.nix:116:30:
          115|                   # default = consumer.config.provider.other;
          116|                   default = (consumer.config.provider consumer.config.input).other;
             |                              ^
          117|                 };

...

       … while evaluating the option `nodes.nextcloud.services.nextcloud.fileBackup.provider':

...

       … from call site
         at /home/kiara/code/nixpkgs/nixos/tests/nextcloud/default.nix:70:37:
           69|               };
           70|               fileBackup.provider = config.services.restic.backups.nextcloud.fileBackup;
             |                                     ^
           71|             };

...

       … while evaluating the option `nodes.nextcloud.services.restic.backups':

       (8 duplicate frames omitted)

       … while calling the 'zipAttrsWith' builtin
         at /home/kiara/code/nixpkgs/lib/modules.nix:765:30:
          764|       # extract the definitions for each loc
          765|       rawDefinitionsByName = zipAttrsWith (n: v: v) (
             |                              ^
          766|         map (

       … while calling the 'map' builtin
         at /home/kiara/code/nixpkgs/lib/modules.nix:766:9:
          765|       rawDefinitionsByName = zipAttrsWith (n: v: v) (
          766|         map (
             |         ^
          767|           module:

       … in the condition of the assert statement
         at /home/kiara/code/nixpkgs/lib/modules.nix:733:9:
          732|       checkedConfigs =
          733|         assert all (
             |         ^
          734|           c:

       … while calling the 'all' builtin
         at /home/kiara/code/nixpkgs/lib/modules.nix:733:16:
          732|       checkedConfigs =
          733|         assert all (
             |                ^
          734|           c:

       error: infinite recursion encountered
```
narrowing the types down further seemed to not help there either.

i'm starting less confident this is easy / possible. so maybe i should stop pretending i could figure this out.
