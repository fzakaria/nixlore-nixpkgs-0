From: "gonsolo" <gonsolo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nextpnr, trellis: update to fix Boost 1.87+ compatibility
Date: Thu, 26 Feb 2026 00:06:18 +0000
Message-ID: <493397.rc2856130793@nixpkgs.nixlore.dev>
In-Reply-To: <493397.rc2856117028@nixpkgs.nixlore.dev>
References: <493397@nixpkgs.nixlore.dev> <493397.rc2856117028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493397#discussion_r2856130793
X-GitHub-Login: gonsolo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/nextpnr/package.nix b/pkgs/by-name/ne/nextpnr/package.nix
> @@ -23,7 +23,9 @@ let
>    };
>  
>    pname = "nextpnr";
> -  version = "0.9";
> +
> +  # Version 0.9 was patched (c7cfb) for Boost 1.87+ compatibility (boost system)
> +  version = "0.9-unstable-2026-02-08";

> Isn't the commit backportable to 0.9?

Yes. I had to decide whether fetchpatch this one commit or fetch the whole history. I chose the latter because there are other patches that improve nextpnr. From a stability standpoint you are right, fetching just one patch might be theoretically more stable, on the other hand, there may be other fixes for bugs not in the aging release.

I let it to you to decide. (Obviously I prefer the solution that does not involve more work for nearly zero gain.)

(And a two hour run of nix-review just came back sucessful that would have to be repeated.)

(After two unsuccessful two-hour runs of nix-review with aarch64-linux failing because they lost connection. Which is caused by the 16GB limit of Cobalt machines I guess, not the patches here.)
