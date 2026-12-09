From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/znc: add maintainers, password tip
Date: Wed, 09 Dec 2026 11:52:31 +0000
Message-ID: <86226.rc4856029649@nixpkgs.nixlore.dev>
In-Reply-To: <86226.patch.30b79a270be1@nixpkgs.nixlore.dev>
References: <86226@nixpkgs.nixlore.dev> <86226.patch.30b79a270be1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86226#discussion_r4856029649
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/znc/default.nix b/nixos/modules/services/networking/znc/default.nix
> @@ -280,7 +286,12 @@ in
>          User = cfg.user;
>          Group = cfg.group;
>          Restart = "always";
> -        ExecStart = "${pkgs.znc}/bin/znc --foreground --datadir ${cfg.dataDir} ${escapeShellArgs cfg.extraFlags}";
> +        ExecStart = ''
> +          ${lib.getExe' pkgs.znc znc} \

This is wrong I'm pretty sure, should be:

```suggestion
          ${lib.getExe' pkgs.znc "znc"} \
```
