From: "eleinah" <eleinah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/unpackerr: init module
Date: Tue, 26 May 2026 08:07:20 +0000
Message-ID: <509954.rc3302201428@nixpkgs.nixlore.dev>
In-Reply-To: <509954.rc3092399515@nixpkgs.nixlore.dev>
References: <509954@nixpkgs.nixlore.dev> <509954.rc3092399515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509954#discussion_r3302201428
X-GitHub-Login: eleinah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/unpackerr.nix b/nixos/modules/services/misc/unpackerr.nix
> @@ -0,0 +1,144 @@
> [...]
> +      };
> +
> +      package = mkPackageOption pkgs "unpackerr" { };
> +    };
> +  };
> +
> +  config = mkIf cfg.enable {
> +    systemd.services.unpackerr = {

I do believe this would work if the package included systemd files, however, [`unpackerr`](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/by-name/un/unpackerr/package.nix) does not.

```
> $ nix build 'nixpkgs#unpackerr'
> $ tree result
result
└── bin
    ├── config
    └── unpackerr

2 directories, 2 files
```
