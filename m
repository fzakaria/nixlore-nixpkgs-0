From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] fetchFromRadicle: init
Date: Sun, 17 Aug 2025 18:26:19 +0000
Message-ID: <434360.rc2280975879@nixpkgs.nixlore.dev>
In-Reply-To: <434360.rc2280966192@nixpkgs.nixlore.dev>
References: <434360@nixpkgs.nixlore.dev> <434360.rc2280966192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434360#discussion_r2280975879
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchradicle/default.nix b/pkgs/build-support/fetchradicle/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +
> +lib.makeOverridable (
> +  {
> +    repo,
> +    node ? null,
> +    rev ? null,
> +    tag ? null,
> +    seed ? "https://seed.radicle.xyz",

I don't think we can have fallbacks without re-implementing at least parts of `fetchgit`, which I would really like to avoid.

Regarding the default, in theory we could do something fancy like hashing the repo id and using that to decide which seed to use. But I'm not sure we really want to do that since it would introduce unnecessary complexity and it's not obvious which seed is used by just looking at the code. So I guess it's either use seed.radicle.xyz or one of the bootstrap nodes as a default for all repos, or not provide a default at all.

In case we don't want to provide a default, should we just merge `seed` and `repo` into one `url` parameter?
