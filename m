From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] redshift: drop and rename service to gammastep
Date: Sat, 28 Nov 2026 11:48:00 +0000
Message-ID: <569651.rc4726841529@nixpkgs.nixlore.dev>
In-Reply-To: <569651.rc4187506201@nixpkgs.nixlore.dev>
References: <569651@nixpkgs.nixlore.dev> <569651.rc4187506201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569651#discussion_r4726841529
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/gammastep.nix b/nixos/modules/services/desktops/gammastep.nix
> @@ -87,14 +105,14 @@ in
> [...]
> -      example = "/bin/redshift-gtk";
> +      default = "/bin/gammastep";
> +      example = "/bin/gammastep-indicator";
>        description = ''
> -        Redshift executable to use within the package.
> +        Gammastep executable to use within the package.
>        '';
>      };

back on that: since the choice is binary (UI-less vs UI-ful) in both programs, it could make more sense to have a boolean `gammastep.indicator` option instead and then have in the systemd service:

```nix
  ExecStart = lib.getExe' cfg.package (if cfg.indicator then "gammastep-indicator" else "gammastep");
```
