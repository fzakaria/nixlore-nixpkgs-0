From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] top-level/by-name-overlay: remove optimization TODO
Date: Tue, 21 Oct 2025 22:37:58 +0000
Message-ID: <454148.rc2449882538@nixpkgs.nixlore.dev>
In-Reply-To: <454148.patch.cad599f3526b@nixpkgs.nixlore.dev>
References: <454148@nixpkgs.nixlore.dev> <454148.patch.cad599f3526b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454148#discussion_r2449882538
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/by-name-overlay.nix b/pkgs/top-level/by-name-overlay.nix
> @@ -55,4 +51,4 @@ self: super:
>    # Because at that point the code in ./stage.nix can be changed to not allow definitions in `all-packages.nix` to override ones from `pkgs/by-name` anymore and throw an error if that happens instead.
>    _internalCallByNamePackageFile = file: self.callPackage file { };
>  }
> -// mapAttrs (name: self._internalCallByNamePackageFile) packageFiles
> +// mapAttrs (name: self._internalCallByNamePackageFile) (builtins.deepSeq packageFiles packageFiles)

I think you can optimise this even more by putting the `deepSeq` in front of the `self: super:`, because these overlays might be evaluated multiple times, whereas `packageFiles` is constant.
