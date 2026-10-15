From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild-ng: pass `--no-check-sigs` when copying over `ssh-ng`
Date: Thu, 15 Oct 2026 11:43:42 +0000
Message-ID: <574160.rc4282527905@nixpkgs.nixlore.dev>
In-Reply-To: <574160.patch.e2cad8b9ce40@nixpkgs.nixlore.dev>
References: <574160@nixpkgs.nixlore.dev> <574160.patch.e2cad8b9ce40@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574160#discussion_r4282527905
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/nix.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/nix.py
> @@ -218,11 +218,23 @@ def nix_copy(to_host: Remote | None, from_host: Remote | None) -> None:
>          if to_host is not None:
>              host_flags += ["--to", f"{to_host.store_type}://{to_host.host}"]
>  
> +        # `ssh-ng` copies go through the store protocol, where the destination
> +        # `require-sigs` check applies. `nix-copy-closure`, which handles plain
> +        # `ssh`, never checked signatures, so mirror that behaviour. Without
> +        # this, this result in a very frustrating experience for ssh-ng users.

```suggestion
        # `ssh`, does not check signatures, so mirror that behaviour.
        # This allows users to seamlessly switch between both protocols.
```
