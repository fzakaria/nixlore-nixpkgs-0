From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aurral: 2.9.1 -> 2.10.0
Date: Sat, 03 Oct 2026 02:03:20 +0000
Message-ID: <566932.rc4171259118@nixpkgs.nixlore.dev>
In-Reply-To: <566932.rc4171063636@nixpkgs.nixlore.dev>
References: <566932@nixpkgs.nixlore.dev> <566932.rc4171063636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566932#discussion_r4171259118
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/aurral/package.nix b/pkgs/by-name/au/aurral/package.nix
> @@ -16,37 +17,47 @@
> [...]
> -  # Remove engine constraint not matching upstream dockerfile.
>    patches = [
>      ./package.json.patch
>    ];
>  
> -  # https://github.com/lklynet/aurral/pull/873
> +  # patch needed for upstream test issues and pinned Beets version that is being deprecated see https://github.com/lklynet/aurral/pull/937
> +  # TODO: remove recovery test patch after merging https://github.com/lklynet/aurral/pull/951

Not sure I follow: that is why we have `fetchpatch` - so we can backport relevant fixes instead of vendorizing / reimplementing them.
