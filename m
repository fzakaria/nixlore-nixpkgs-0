From: "lorenzleutgeb" <lorenzleutgeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] fetchFromRadicle: init
Date: Sun, 17 Aug 2025 19:32:42 +0000
Message-ID: <434360.rc2280994449@nixpkgs.nixlore.dev>
In-Reply-To: <434360.rc2280966192@nixpkgs.nixlore.dev>
References: <434360@nixpkgs.nixlore.dev> <434360.rc2280966192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434360#discussion_r2280994449
X-GitHub-Login: lorenzleutgeb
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

If you really need a default, then iris.radicle.xyz and rosa.radicle.xyz are better than seed.radicle.xyz.

However, I would encourage to not specify a default at all. This is less practical, as users of the fetcher will be forced to specify the node they want to use, but hopefully it makes people think: Using the Radicle projects' servers everywhere is creeping centralization.

The Radicle team is actually thinking in the opposite direction, that is, changing the seeding policy of iris and rosa to non-permissive, or adding some logic to stop replicating under specific conditions (inactivity , abuse).

The beauty of Radicle is that this shouldn't stop anybody.

The best way to ensure that you have an up to date copy of a repository is to run a node yourself.

There's already a tiny bit of interest to have NixOS run a node, and while using that to mirror Nixpkgs into the Radicle network makes a lot of sense, it might also make sense to have it seed the repos that Nixpkgs depend on. See https://discourse.nixos.org/t/could-somebody-setup-an-authorative-mirror-of-nixpkgs-on-radicle/63999/7
