From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ci/github-script/labels: auto close package request issues
Date: Wed, 20 Aug 2025 18:23:21 +0000
Message-ID: <434730.rc2288954961@nixpkgs.nixlore.dev>
In-Reply-To: <434730.rc2288930913@nixpkgs.nixlore.dev>
References: <434730@nixpkgs.nixlore.dev> <434730.rc2288930913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434730#discussion_r2288954961
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/github-script/labels.js b/ci/github-script/labels.js
> @@ -172,6 +172,40 @@ module.exports = async function ({ github, context, core, dry }) {
> [...]
> +
> +    if (item.labels.some(({ name }) => name === '0.kind: packaging request')) {
> +      const body = [
> +        'Thanks for opening this package request. Unfortunately, in order to mitigate the unsustainable growth of unmaintained packages, Nixpkgs is no longer using package requests to coordinate new package additions.',
> +        '',
> +        'That said, **we encourage you to [contribute](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#quick-start-to-adding-a-package) this package as a Pull Request yourself** - should you need any help during packaging, feel free to reach out on [Matrix](https://matrix.to/#/#dev:nixos.org) or [Discourse](https://discourse.nixos.org/c/dev/14). You are also welcome to open custom _Tracking_ issues if you would like the assistance of other volunteers in packaging a software ecosystem.',
> +        '',
> +        '*This change has the benefit of decreasing future maintainer burden on the long term, and was implemented after several contributors reached a consensus. You can read more about this on Pull Request [391926](https://www.github.com/NixOS/nixpkgs/issues/391926) and Issue [425040](https://www.github.com/NixOS/nixpkgs/issues/425040).*',

> I don't see any dynamic interpolation (etc). Would it be more maintainable to store this text in a dedicated file?

Yeah, so one of the ideas I had for an extension later on: When we start closing issues where users have upvoted, but nobody commented on... I wondered whether we might want to collect the names of the user who upvoted and ping *them* in the comment as well, in the sense of "hey, *anyone* is encouraged to open a PR". That's because these users are very likely not subscribed to the issue, just by upvoting.

*if* we want to go that way, then this piece would be dynamic.
