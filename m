From: "tlvince" <tlvince@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] immich-kiosk: 0.31.0 -> 0.39.3
Date: Thu, 02 Jul 2026 16:30:29 +0000
Message-ID: <537843.rc3514640509@nixpkgs.nixlore.dev>
In-Reply-To: <537843.rc3514478326@nixpkgs.nixlore.dev>
References: <537843@nixpkgs.nixlore.dev> <537843.rc3514478326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537843#discussion_r3514640509
X-GitHub-Login: tlvince
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/im/immich-kiosk/package.nix b/pkgs/by-name/im/immich-kiosk/package.nix
> @@ -3,68 +3,61 @@
> [...]
> +    hash = "sha256-ByszLd5y0J9hHjG/ZNVuXzC+tdTdQbBortuyxIFoXdQ=";
>    };
>  
>    # Delete vendor directory to regenerate it consistently across platforms
> +  # go.mod requires Go 1.26.4 but nixpkgs has Go 1.26.x
>    postPatch = ''
>      rm -rf vendor
> +    substituteInPlace go.mod --replace-fail 'go 1.26.4' 'go 1.26'

Ah yes, I hadn't updated nixpkgs-unstable locally. However, immich-kiosk frequently bumps go at a faster cadence than nixpkgs, which causes the [update bot](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#automatic-package-updates) to fail, which in turn makes this package harder to maintain (for me). It's not sensitive to the patch version in my testing. I just pushed a change to relax it to the minor version.
