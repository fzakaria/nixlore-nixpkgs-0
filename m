From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] fetchFromRadicle: init
Date: Sun, 17 Aug 2025 17:52:07 +0000
Message-ID: <434360.rc2280966192@nixpkgs.nixlore.dev>
In-Reply-To: <434360.patch.0f4642c7961d@nixpkgs.nixlore.dev>
References: <434360@nixpkgs.nixlore.dev> <434360.patch.0f4642c7961d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434360#discussion_r2280966192
X-GitHub-Login: matthiasbeyer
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

This will mean that this function will only ever work for the default radicle repositories by default (I know that this is just the default value for that argument).

(For details, have a look here: [#support > Why are my PRs on rosa but not on seed?](https://radicle.zulipchat.com/#narrow/channel/369873-support/topic/Why.20are.20my.20PRs.20on.20rosa.20but.20not.20on.20seed.3F))

This is not a problem, IMHO, as I don't see a better default. It should be documented though, that this node does only hold the radicle-project repositories!
