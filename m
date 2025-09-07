From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] Contracts RFC 189
Date: Sun, 07 Sep 2025 14:35:20 +0000
Message-ID: <432529.rc2328710574@nixpkgs.nixlore.dev>
In-Reply-To: <432529.rc2277874944@nixpkgs.nixlore.dev>
References: <432529@nixpkgs.nixlore.dev> <432529.rc2277874944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432529#discussion_r2328710574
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

i just realized `module-interfaces` didn't actually define an `interfaces.*.provider.consumer` option, so i guess that was how they got away without needing dual linking.

in this implementation that's `contracts.*.provider.consumer`, so for the case of nextcloud's restic file back-ups, my (initial) infinite recursion (that is, using `config.contracts.fileBackup.consumer.provider.consumer = cfg.fileBackup;`) seems to have gotten tripped up over its use in [typing the consumer (here: nextcloud)'s `fileBackup`](https://github.com/NixOS/nixpkgs/pull/432529/files#diff-80ddb2d38f0f6e01125ccb8683381d7be20be1df3dce01e5c200dd74f5173623R1024), i.e. its mentioned line:

```
         at nixpkgs/nixos/modules/services/web-apps/nextcloud.nix:1024:7:
         1024|       type = config.contracts.fileBackup.consumer;
             |              ^
```

... which does then actually seem to have involved a value getting propagated up so as to type its parent, causing the mentioned recursion.

my next step would be to actually think if there's a way to address that (or if we're at the limit of what's technically / logically possible).
