From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pmix: ensure build info pointing to dev outputs is removed
Date: Thu, 23 Apr 2026 15:28:29 +0000
Message-ID: <512074.rc3131921562@nixpkgs.nixlore.dev>
In-Reply-To: <512074.rc3129028811@nixpkgs.nixlore.dev>
References: <512074@nixpkgs.nixlore.dev> <512074.rc3129028811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512074#discussion_r3131921562
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pm/pmix/package.nix b/pkgs/by-name/pm/pmix/package.nix
> @@ -91,8 +91,16 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -    # into the library. This clears all references to $dev/include.
> +    # into the library. This clears all references to $dev/include
> +    # and the dev inputs recorded from build depencies and gcc.
>      remove-references-to -t "''${!outputDev}" $(readlink -f $out/lib/libpmix.so)
> +    remove-references-to -t "${stdenv.cc}" $(readlink -f $out/lib/libpmix.so)
> +    remove-references-to ${
> +      lib.concatStringsSep " " (
> +        map (x: "-t \"${x.dev}\"") (lib.filter (x: x ? dev) finalAttrs.buildInputs)

The alternative is to remove it from the source code, where it gets baked into the library (see new commit).
I wonder which alternative is more robust in the longrun.
