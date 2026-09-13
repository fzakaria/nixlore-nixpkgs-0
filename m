From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] git-pages.services.default: add expiration support
Date: Sun, 13 Sep 2026 19:18:11 +0000
Message-ID: <559642.rc4000598160@nixpkgs.nixlore.dev>
In-Reply-To: <559642.rc3979315859@nixpkgs.nixlore.dev>
References: <559642@nixpkgs.nixlore.dev> <559642.rc3979315859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559642#discussion_r4000598160
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/git-pages/service.nix b/pkgs/by-name/gi/git-pages/service.nix
> @@ -43,6 +67,21 @@ in
>        default = null;
>        type = lib.types.nullOr lib.types.str;
>      };
> +
> +    cleanupInterval = lib.mkOption {

Copy pasting [my thoughts](https://github.com/ngi-nix/infra/pull/73#discussion_r3999906902) into a more correct place (this PR):

My 2 cents: I don't see any reason for us to block on the known issue getting fixed. Software always has bugs/incomplete features. What matters is if the software is useful, and even with this edge case around expiration, it's still useful. (I actually agree with upstream that it's pretty niche, and doesn't affect the usefulness of the feature once you've turned it on.)

If anything, making this feature easier for people to use will lead to more people using it and giving feedback to upstream. If upstream gets lots of people asking for support for backfilling expiration, then they're more likely to prioritize it.
