From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/75] various: lib usage improvements
Date: Wed, 24 Sep 2025 16:19:28 +0000
Message-ID: <445357.rc2376342601@nixpkgs.nixlore.dev>
In-Reply-To: <445357.patch.6521738f8454@nixpkgs.nixlore.dev>
References: <445357@nixpkgs.nixlore.dev> <445357.patch.6521738f8454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445357#discussion_r2376342601
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/network-interfaces.nix b/nixos/modules/tasks/network-interfaces.nix
> @@ -1866,8 +1866,12 @@ in
> [...]
>                  device: interfaces:
>                  if hasAttr device interfaces then
> -                  mapAttrsToList (n: v: v // { _iName = n; }) (filterAttrs (n: _: n == device) interfaces)
> -                  ++ mapAttrsToList (n: v: v // { _iName = n; }) (filterAttrs (n: _: n != device) interfaces)
> +                  pipe interfaces [
> +                    (mapAttrs (n: v: v // { _iName = n; }))
> +                    attrsToList
> +                    (partition ({ name, ... }: name == device))

This equivalent to just sorting? Whats the point of using partition if we concat the result into a single list?
