From: "Frontear" <Frontear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/stevenblack: add whitelist
Date: Sat, 15 Nov 2025 05:06:06 +0000
Message-ID: <461000.rc2529581714@nixpkgs.nixlore.dev>
In-Reply-To: <461000.patch.f586f5705b21@nixpkgs.nixlore.dev>
References: <461000@nixpkgs.nixlore.dev> <461000.patch.f586f5705b21@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461000#discussion_r2529581714
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/stevenblack.nix b/nixos/modules/config/stevenblack.nix
> @@ -16,6 +16,18 @@ let
> [...]
> +
> +  filterHostsFile =
> +    hostsFile:
> +    if cfg.whitelist == [ ] then
> +      hostsFile
> +    else
> +      let
> +        pattern = lib.concatStringsSep "\\|" (map (lib.escape [ "." ]) cfg.whitelist);

Simplify to the following:

```nix
lib.escape [ "." "|" ] (lib.concatStringsSep "|" cfg.whitelist)
```
