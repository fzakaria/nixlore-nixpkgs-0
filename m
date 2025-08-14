From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] Contracts RFC 189
Date: Thu, 14 Aug 2025 22:51:05 +0000
Message-ID: <432529.rc2277874944@nixpkgs.nixlore.dev>
In-Reply-To: <432529.patch.83cff0602c1c@nixpkgs.nixlore.dev>
References: <432529@nixpkgs.nixlore.dev> <432529.patch.83cff0602c1c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432529#discussion_r2277874944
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

on this dual link, my hunch would be to maybe instead have `nixos/modules/services/web-apps/nextcloud.nix` add `config.contracts.fileBackup.consumer.provider.consumer = cfg.fileBackup;`.

this yielded an infinite recursion tho, that seems to say this would make the consumer's type depend on the value of the consumer itself.
```
       … while evaluating the option `nodes.nextcloud.contracts.fileBackup.consumer':
          138|                     default = provider.config.consumer.input or null;
             |                               ^
         at /home/kiara/code/nixpkgs/nixos/modules/contracts/default.nix:132:45:
          132|                     type = lib.types.nullOr interface.config.consumer;
             |                                             ^
       … while evaluating the option `nodes.nextcloud.contracts.fileBackup.consumer':
         at /home/kiara/code/nixpkgs/nixos/modules/services/web-apps/nextcloud.nix:1567:57:
         1567|       contracts.fileBackup.consumer.provider.consumer = cfg.fileBackup;
             |                                                         ^
       … while evaluating the attribute 'options.type'
         at /home/kiara/code/nixpkgs/nixos/modules/services/web-apps/nextcloud.nix:1024:7:
         1024|       type = config.contracts.fileBackup.consumer;
             |              ^
         ...
       error: infinite recursion encountered
```
making it `config.contracts.fileBackup.provider.consumer = cfg.fileBackup;` instead similarly yielded an infinite recursion, that i think says the provider's type would depend on the provider's own value.
```
         at /home/kiara/code/nixpkgs/nixos/modules/services/backup/restic.nix:307:39:
          307|               type = lib.types.nullOr config.contracts.fileBackup.provider;
             |                                       ^
       … while evaluating the option `nodes.nextcloud.contracts.fileBackup.provider':
         at /home/kiara/code/nixpkgs/nixos/modules/contracts/default.nix:98:31:
           98|                     default = consumer.config.provider.output;
             |                               ^
         at /home/kiara/code/nixpkgs/nixos/modules/contracts/default.nix:90:28:
           90|                     type = interface.config.provider;
             |                            ^
```
so hm, looks like i've mostly reproduced your infinite recursion issues so far.
