From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/routinator: Add support for reloading
Date: Sun, 29 Nov 2026 12:17:21 +0000
Message-ID: <545583.rc4731341844@nixpkgs.nixlore.dev>
In-Reply-To: <545583.patch.98d62bf6fbd0@nixpkgs.nixlore.dev>
References: <545583@nixpkgs.nixlore.dev> <545583.patch.98d62bf6fbd0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545583#discussion_r4731341844
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/routinator.nix b/nixos/modules/services/networking/routinator.nix
> @@ -137,26 +140,28 @@ in
> [...]
>    config = mkIf cfg.enable {
> +    environment.etc."routinator/routinator.conf".source = configFile;
> +
>      systemd.services.routinator = {
>        description = "Routinator 3000 is free, open-source RPKI Relying Party software made by NLnet Labs.";
>        wantedBy = [ "multi-user.target" ];
>        after = [ "network.target" ];
> +      reloadTriggers = [ config.environment.etc."routinator/routinator.conf".source ];

```suggestion
      reloadTriggers = [ configFile ];
```
