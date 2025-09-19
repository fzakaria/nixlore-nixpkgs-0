From: "balsoft" <balsoft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fetchurl: reuse lib.normalizeHashes
Date: Fri, 19 Sep 2025 12:54:03 +0000
Message-ID: <444328.rc2362792046@nixpkgs.nixlore.dev>
In-Reply-To: <444328.rc2362751868@nixpkgs.nixlore.dev>
References: <444328@nixpkgs.nixlore.dev> <444328.rc2362751868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444328#discussion_r2362792046
X-GitHub-Login: balsoft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/fetchers.nix b/lib/fetchers.nix
> @@ -132,7 +133,10 @@ rec {
>          outputHashAlgo = if h.name == "hash" then null else h.name;
>          outputHash =
>            if h.value == "" then
> -            fakeH.${h.name} or (throw "no “fake hash” defined for ${h.name}")
> +            let
> +              fakeHash = fakeH.${h.name} or (throw "no “fake hash” defined for ${h.name}");
> +            in
> +            trace "found empty ${h.name}, assuming '${fakeHash}'" fakeHash

It used to be `lib.trace` in `fetchurl`. I also agree that `lib.warn` would be a better fit, I'll use it.
