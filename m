From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fetchtorrent: use free torrent file for tests
Date: Fri, 08 Aug 2025 22:20:52 +0000
Message-ID: <432091.rc2264073113@nixpkgs.nixlore.dev>
In-Reply-To: <432091.patch.bd13421b2b70@nixpkgs.nixlore.dev>
References: <432091@nixpkgs.nixlore.dev> <432091.patch.bd13421b2b70@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432091#discussion_r2264073113
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchtorrent/tests.nix b/pkgs/build-support/fetchtorrent/tests.nix
> @@ -1,47 +1,58 @@
> [...]
> -    {
> -      spdxID = "CC SAMPLING+ 1.0 Deed";
> -      fullName = "Sampling Plus 1.0 Generic";
> -      url = "https://creativecommons.org/licenses/sampling+/1.0/";
> -      free = true; # no use in advertisement
> -    }
> -  ];
> +  sintel.meta = {

tl;dr if you can think of something smaller, that'd be great, but this is ok.

This will be fetched as many times as the *drv* hash changes due to `invalidateFetcherByDrvHash`.
That's every time *anything* about the implementation is different.
For this reason the size of our choice here is perhaps somewhat significant.
Smaller is better, but it won't be the worst offender, and this copy of Sintel's at 129MB seems acceptable.
Another alleviating factor is that the number of copies that ends up in the cache will be smaller than the number of unique store paths because it gets deduplicated a bit, by *compressed nar* hash, which is an imperfect strategy, but surely reduces the number of copies we'll end up storing.
