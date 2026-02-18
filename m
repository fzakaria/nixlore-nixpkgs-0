From: "aciceri" <aciceri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] simpledbus: 0.10.4 -> 0.11.0, simplebluez: 0.7.3 -> 0.11.0, zmkbatx: fix build
Date: Wed, 18 Feb 2026 14:10:43 +0000
Message-ID: <486879.rc2822559002@nixpkgs.nixlore.dev>
In-Reply-To: <486879.rc2819609825@nixpkgs.nixlore.dev>
References: <486879@nixpkgs.nixlore.dev> <486879.rc2819609825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486879#discussion_r2822559002
X-GitHub-Login: aciceri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zm/zmkbatx/package.nix b/pkgs/by-name/zm/zmkbatx/package.nix
> @@ -5,11 +5,23 @@
> [...]
>    dbus,
> -  simpleBluez,
> +  simplebluez,
>    simpledbus,
>  }:
> +let
> +  # zmkBATx is incompatible against the new ABI
> +  simplebluez' = simplebluez.overrideAttrs (finalAttrs: {

My bad! I probably got confused with `mkDerivation` with can take `finalAttrs`, switched to a simple `rec` now.

> how does this compile?

Probably when I wrote the code at the beginning I used `rec` or directly hardcoded the version and then I put the correct hash. Then I used `finalAttrs` (which cannot work as you say) but I forgot to update the hash, if nix finds the path in the store with that hash it doesn't even try to re-fetch it.
