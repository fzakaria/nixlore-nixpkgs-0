From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/znc: add maintainers, password tip
Date: Sat, 19 Dec 2020 16:43:57 +0000
Message-ID: <86226.rc546257998@nixpkgs.nixlore.dev>
In-Reply-To: <86226.patch.30b79a270be1@nixpkgs.nixlore.dev>
References: <86226@nixpkgs.nixlore.dev> <86226.patch.30b79a270be1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86226#discussion_r546257998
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

I don't really like how non-generic this is. Feels like this should be configurable independently somehow, though I don't really know how that would look
