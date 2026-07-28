From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] top-level/by-name-overlay: don't set _internalCallByNamePackageFile attr
Date: Tue, 28 Jul 2026 03:04:21 +0000
Message-ID: <546052.rc3662444194@nixpkgs.nixlore.dev>
In-Reply-To: <546052.patch.b6b6e6c98122@nixpkgs.nixlore.dev>
References: <546052@nixpkgs.nixlore.dev> <546052.patch.b6b6e6c98122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546052#discussion_r3662444194
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/by-name-overlay.nix b/pkgs/top-level/by-name-overlay.nix
> @@ -22,37 +23,41 @@ let
> [...]
> +      mapAttrs (name: _: baseDirectory + "/${shard}/${name}/package.nix") result;
>  
>    # The attribute set mapping names to the package files defining them
>    # This is defined up here in order to allow reuse of the value (it's kind of expensive to compute)
>    # if the overlay has to be applied multiple times
>    packageFiles = mergeAttrsList (mapAttrsToList namesForShard (readDir baseDirectory));
>  in
>  self: super:

Does it matter if you hoist this let block above the `super` arg?
