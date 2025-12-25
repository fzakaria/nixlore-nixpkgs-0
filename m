From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/45] fetchDenoDeps: init
Date: Thu, 25 Dec 2025 09:37:00 +0000
Message-ID: <453904.rc2646796163@nixpkgs.nixlore.dev>
In-Reply-To: <453904.rc2644550788@nixpkgs.nixlore.dev>
References: <453904@nixpkgs.nixlore.dev> <453904.rc2644550788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453904#discussion_r2646796163
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/deno/fetch-deno-deps/default.nix b/pkgs/build-support/deno/fetch-deno-deps/default.nix
> @@ -0,0 +1,266 @@
> [...]
> +      # use together with `fodNameGenerator` and `argNamesForFodInvalidation`
> +      # by default all derivation args in `argNamesForFodInvalidation` are used to create a hash,
> +      # which becomes part of the name of the fetcher fod, if any of those args change, the fod gets a new name and is invalidated
> +      #
> +      # we do this to make sure that we become aware of bugs in the fetcher immediately,
> +      # e.g. after breaking changes in deno upstream force source changes to the fetcher,
> +      # and not after years, when the fods slowly get removed from the nix cache
> +      enableAutoFodInvalidation ? true,

I think we need to discuss what kind of things need to invalidate an FOD in a practical world. @SuperSandro2000
I don't have much experience with stale FODs in nixpkgs. But it seems at least some control should invalidate the FODs, otherwise they might become stale. It seemed the easiest, to invalidate them defensively on any fetcher updates. Do you have a suggested list of attributes that should be included / excluded ?

In an theoretical ideal world, any change would invalidate the FOD, such as it does with a normal derivation. (If not for the caching)
But that's not how FODs work. They keep their hash, even when you change the builder leading to data in the nix-store out of sync with the builder in the code.
