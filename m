From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] top-level/by-name-overlay: set meta.position
Date: Mon, 09 Mar 2026 21:41:30 +0000
Message-ID: <498346.rc2908088494@nixpkgs.nixlore.dev>
In-Reply-To: <498346.patch.88058c478888@nixpkgs.nixlore.dev>
References: <498346@nixpkgs.nixlore.dev> <498346.patch.88058c478888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498346#discussion_r2908088494
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/by-name-overlay.nix b/pkgs/top-level/by-name-overlay.nix
> @@ -49,6 +49,16 @@ self: super:
> [...]
>    # Because at that point the code in ./stage.nix can be changed to not allow definitions in `all-packages.nix` to override ones from `pkgs/by-name` anymore and throw an error if that happens instead.
> -  _internalCallByNamePackageFile = file: self.callPackage file { };
> +  _internalCallByNamePackageFile =
> +    file:
> +    (self.callPackage file { })
> +    # Ensure that even a package that is a simple override of another package
> +    # has a position that points to its own file.
> +    .overrideAttrs

I also considered this as an option for https://github.com/NixOS/rfcs/pull/180#issuecomment-3984791548, but this slows down performance a bunch.. It's not as a bad as i would've imagined, but still: https://github.com/NixOS/rfcs/pull/180#issuecomment-3984791548 (about ~4% increases across the board)

This would be much lower for RFC#180 though, because `.overrideAttrs` would only be applied to a subset of packages, not all of them. But for this PR I'm not sure if it's worth the cost
