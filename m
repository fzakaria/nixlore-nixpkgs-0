From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] top-level/by-name-overlay: don't set _internalCallByNamePackageFile attr
Date: Tue, 28 Jul 2026 21:59:55 +0000
Message-ID: <546052.rc3669479956@nixpkgs.nixlore.dev>
In-Reply-To: <546052.rc3662444194@nixpkgs.nixlore.dev>
References: <546052@nixpkgs.nixlore.dev> <546052.rc3662444194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546052#discussion_r3669479956
X-GitHub-Login: mdaniels5757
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

Doesn't seem to?

Results:
https://github.com/NixOS/nixpkgs/actions/runs/30401385172?pr=546052 (without this change; 81d27f5e674c1fcaceaede46c0e74c3bb494600d)
https://github.com/NixOS/nixpkgs/actions/runs/30401734721?pr=546052 (with this change; 5b42cab2d4740a0555f6a0b531f979b256a2a864)
