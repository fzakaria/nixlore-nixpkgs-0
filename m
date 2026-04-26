From: "codgician" <codgician@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/parallels-guest: fix prltoolsd on NixOS for Parallels 26+
Date: Sun, 26 Apr 2026 05:43:15 +0000
Message-ID: <513034.rc3143043821@nixpkgs.nixlore.dev>
In-Reply-To: <513034.patch.d554c58f5ea5@nixpkgs.nixlore.dev>
References: <513034@nixpkgs.nixlore.dev> <513034.patch.d554c58f5ea5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513034#discussion_r3143043821
X-GitHub-Login: codgician
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/parallels-guest.nix b/nixos/modules/virtualisation/parallels-guest.nix
> @@ -60,7 +60,11 @@ in
>        # prltoolsd mount scripts invoke coreutils (tail, mkdir, chmod)
>        # and gnused (sed) without inheriting the service PATH in all
>        # code paths. Make them available alongside prl-tools.
> -      path = [ prl-tools pkgs.coreutils pkgs.gnused ];
> +      path = [
> +        prl-tools
> +        pkgs.coreutils

It would be preferred to update the patching in prl-tools if possible: https://github.com/NixOS/nixpkgs/blob/2fa77d17d7ad998ec98bcff0697eb3d383ed5875/pkgs/by-name/pr/prl-tools/package.nix#L121
