From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {riseup,calyx}-vpn: migrate to by-name
Date: Fri, 27 Mar 2026 15:44:26 +0000
Message-ID: <503064.rc3001751098@nixpkgs.nixlore.dev>
In-Reply-To: <503064.rc3000052215@nixpkgs.nixlore.dev>
References: <503064@nixpkgs.nixlore.dev> <503064.rc3000052215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503064#discussion_r3001751098
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/bitmask-vpn/package.nix b/pkgs/by-name/bi/bitmask-vpn/package.nix
> @@ -5,22 +5,16 @@
> [...]
>    procps,
> -  qtbase,
> -  qtdeclarative,
> -  qtsvg,
> -  qttools,
> -  qtwayland,
> +  qt6Packages,
>    provider ? "riseup",

And yes, that PR makes `bitmask-vpn` a package, and an alias to `riseup-vpn`.

AFAICS there's no way to have a directory in `pkgs/by-name/` without a `package.nix` file, so I guess we should either move  `pkgs/by-name/bi/bitmask/package.nix` to `pkgs/by-name/ri/riseup-vpn/generic.nix` or to `pkgs/tools/networking/bitmask-vpn/generic.nix`, and use it from there.
@guylamar2006 I've opened a PR on your fork to propose the latest:
https://github.com/guylamar2006/nixpkgs/pull/1
