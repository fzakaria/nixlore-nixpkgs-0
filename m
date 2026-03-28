From: "nevivurn" <nevivurn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gvisor: 20251110.0 -> 20260406.0
Date: Sat, 28 Mar 2026 08:58:24 +0000
Message-ID: <503624.rc3004537790@nixpkgs.nixlore.dev>
In-Reply-To: <503624.rc3004519896@nixpkgs.nixlore.dev>
References: <503624@nixpkgs.nixlore.dev> <503624.rc3004519896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503624#discussion_r3004537790
X-GitHub-Login: nevivurn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gv/gvisor/package.nix b/pkgs/by-name/gv/gvisor/package.nix
> @@ -31,7 +31,7 @@ buildGoModule {
>        --replace-fail '"/sbin/ldconfig"' '"${glibc}/bin/ldconfig"'
>    '';
>  
> -  vendorHash = "sha256-Ey4M3NK/+AVkr7r0aA+kAfNk1yVfnDn3Izy7u74HFkE=";
> +  vendorHash = "sha256-WAsNzQBhR133f/nY5nHS7nocmEMJLj4ucSyiTWMOer8=";

By the way, you can probably reproduce this locally w/

```
$ nix derivation show .#gvisor | jq '.. | objects | keys[] | select(endswith("go-modules.drv"))'
"/nix/store/hbnldccnkrry8qqja8h1r77d214nc2p2-gvisor-20260316.0-go-modules.drv"

$ nix-build --check /nix/store/hbnldccnkrry8qqja8h1r77d214nc2p2-gvisor-20260316.0-go-modules.drv
[...]
error: hash mismatch in fixed-output derivation '/nix/store/hbnldccnkrry8qqja8h1r77d214nc2p2-gvisor-20260316.0-go-modules.drv':
         specified: sha256-WAsNzQBhR133f/nY5nHS7nocmEMJLj4ucSyiTWMOer8=
            got:    sha256-8Zkgt5hegYEHnG1lF+wLgdru6t3l+Z/qKRvJHukZbPo=
```
