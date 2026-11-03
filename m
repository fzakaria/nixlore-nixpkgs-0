From: "llakala" <llakala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] top-level/by-name-overlay: don't set _internalCallByNamePackageFile attr
Date: Tue, 03 Nov 2026 16:48:09 +0000
Message-ID: <546052.rc4457758798@nixpkgs.nixlore.dev>
In-Reply-To: <546052.patch.b6b6e6c98122@nixpkgs.nixlore.dev>
References: <546052@nixpkgs.nixlore.dev> <546052.patch.b6b6e6c98122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546052#discussion_r4457758798
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/by-name-overlay.nix b/pkgs/top-level/by-name-overlay.nix
> @@ -34,25 +38,23 @@ let
> [...]
> -  # It achieves that with an overlay that modifies both `callPackage` and this attribute to signal whether `callPackage` is used
> -  # and whether it's defined by this file here or `all-packages.nix`.
> -  # TODO: This can be removed once `pkgs/by-name` can handle custom `callPackage` arguments without `all-packages.nix` (or any other way of achieving the same result).
> -  # Because at that point the code in ./stage.nix can be changed to not allow definitions in `all-packages.nix` to override ones from `pkgs/by-name` anymore and throw an error if that happens instead.
> -  _internalCallByNamePackageFile = flip self.callPackage { };
> -}
> -// mapAttrs (name: self._internalCallByNamePackageFile) packageFiles
> +super: mapAttrs (_attrName: flippedCallPackage) packageFiles

I don't think we need a `mapAttrs` here anymore. Can't we just apply the `callPackage` directly? Or is this file called multiple times during bootstrapping?
