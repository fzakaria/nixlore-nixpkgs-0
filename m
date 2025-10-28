From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scion: 0.12.0 -> 0.12.0-unstable-2025-10-13
Date: Tue, 28 Oct 2025 05:53:23 +0000
Message-ID: <456277.rc2468026530@nixpkgs.nixlore.dev>
In-Reply-To: <456277.rc2467821289@nixpkgs.nixlore.dev>
References: <456277@nixpkgs.nixlore.dev> <456277.rc2467821289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456277#discussion_r2468026530
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sc/scion/package.nix b/pkgs/by-name/sc/scion/package.nix
> @@ -36,15 +36,28 @@ buildGoModule (finalAttrs: {
>      set -e
>    '';
>  
> +  preCheck = ''
> +    # remove tests that require internet access
> +    find -name net_test.go -exec rm '{}' \;

Currently, I think it's only [1 file](https://github.com/scionproto/scion/blob/6787965828cd69474da8b8da0473ffe975846bde/pkg/snet/squic/net_test.go), but it doesn't hurt to be safe, IMO.
