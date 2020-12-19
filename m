From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/znc: add maintainers, password tip
Date: Sat, 19 Dec 2020 16:45:25 +0000
Message-ID: <86226.rc546258147@nixpkgs.nixlore.dev>
In-Reply-To: <86226.rc546257998@nixpkgs.nixlore.dev>
References: <86226@nixpkgs.nixlore.dev> <86226.rc546257998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86226#discussion_r546258147
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/znc/default.nix b/nixos/modules/services/networking/znc/default.nix
> @@ -255,7 +270,12 @@ in
>          User = cfg.user;
>          Group = cfg.group;
>          Restart = "always";
> -        ExecStart = "${pkgs.znc}/bin/znc --foreground --datadir ${cfg.dataDir} ${escapeShellArgs cfg.extraFlags}";
> +        ExecStart = ''
> +          ${optionalString cfg.proxychains.enable "${pkgs.proxychains}/bin/proxychains4 "}${pkgs.znc}/bin/znc \

If we have N different proxy services and M different services, using this pattern means that we need N*M NixOS options to support all combinations
