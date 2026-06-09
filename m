From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cppcheck: 2.18.3 -> 2.21.0
Date: Tue, 09 Jun 2026 13:55:00 +0000
Message-ID: <529946.rc3381175384@nixpkgs.nixlore.dev>
In-Reply-To: <529946.patch.e42a1fcc6ce1@nixpkgs.nixlore.dev>
References: <529946@nixpkgs.nixlore.dev> <529946.patch.e42a1fcc6ce1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529946#discussion_r3381175384
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ay/ayatana-indicator-display/package.nix b/pkgs/by-name/ay/ayatana-indicator-display/package.nix
> @@ -39,6 +40,14 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>    };
>  
> +  patches = [
> +    # This should be dropped once the issue is fixed upstream.
> +    (fetchpatch {
> +      url = "https://github.com/AyatanaIndicators/ayatana-indicator-display/pull/108.patch";
> +      sha256 = "sha256-OnfZCsAdpZFMTHlHRRLawWrmxiFdpkVqWkXZ6id+HYs=";
> +    })

https://github.com/NixOS/nixpkgs/blob/9dc0bcac9683e45bac790d8dc16fac1e39bfb445/pkgs/README.md#vendoring-patches

Commits from unmerged PRs should be vendored as patch files.
