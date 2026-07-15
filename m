From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/vnstat: add RFC-42 settings and NixOS test
Date: Wed, 15 Jul 2026 12:03:52 +0000
Message-ID: <514050.rc3587044256@nixpkgs.nixlore.dev>
In-Reply-To: <514050.patch.6d3c620fa6d2@nixpkgs.nixlore.dev>
References: <514050@nixpkgs.nixlore.dev> <514050.patch.6d3c620fa6d2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514050#discussion_r3587044256
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/vnstat.nix b/nixos/modules/services/monitoring/vnstat.nix
> @@ -6,17 +6,32 @@
> [...]
>      package = lib.mkPackageOption pkgs "vnstat" { };
> +    settings = lib.mkOption {
> +      type = lib.types.submodule { freeformType = settingsFormat.type; };
> +      default = { };
> +      description = ''
> +        Configuration for vnstat. Refer to
> +        [https://humdi.net/vnstat/man/vnstat.conf.html](https://humdi.net/vnstat/man/vnstat.conf.html)
> +        or {manpage}`vnstat.conf(5)` for more information.

```suggestion
        [https://humdi.net/vnstat/man/vnstat.conf.html]
        or {manpage}`vnstat.conf(5)` for more information.
```

nit: markdown will generate a link of the same name already like that
