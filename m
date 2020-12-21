From: "sorki" <sorki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/znc: add maintainers, password tip
Date: Mon, 21 Dec 2020 11:31:42 +0000
Message-ID: <86226.rc546655955@nixpkgs.nixlore.dev>
In-Reply-To: <86226.rc546257998@nixpkgs.nixlore.dev>
References: <86226@nixpkgs.nixlore.dev> <86226.rc546257998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86226#discussion_r546655955
X-GitHub-Login: sorki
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

It's certainly achievable with overlay or setting a wrapper via `systemd.services...` but this makes it easy to just enable the support.

I'm not concerned about N*M explosion since this is the only commonly used proxy(/wrapper) with ZNC.

Tangentially related this also needs setting up at least

```nix
programs.proxychains.enable = true;
services.tor.client.enable = true;
```

If you prefer I can drop this from the PR and carry that downstream.
