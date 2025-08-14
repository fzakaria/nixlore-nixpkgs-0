From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ci/github-script/commits: allow reason for not cherry-picking
Date: Thu, 14 Aug 2025 16:24:46 +0000
Message-ID: <433387.rc2277106300@nixpkgs.nixlore.dev>
In-Reply-To: <433387.rc2277100566@nixpkgs.nixlore.dev>
References: <433387@nixpkgs.nixlore.dev> <433387.rc2277100566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433387#discussion_r2277106300
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/github-script/commits.js b/ci/github-script/commits.js
> @@ -202,10 +217,29 @@ module.exports = async function ({ github, context, core, dry }) {
> [...]
> +      core.summary.addRaw('This requires changes to the unstable `master` and `staging` branches first, before backporting them.', true)
> +      core.summary.addEOL()
> +      core.summary.addRaw('Occasionally, commits are not cherry-picked at all, for example when updating minor versions of packages which have already advanced to the next major on unstable.', true)
> +      core.summary.addRaw('These commits can optionally be marked with a `No-Cherry-Pick: <reason>` footer.', true)
> +      core.summary.addEOL()
> +    }
> +
> +    if (results.some(({ type }) => type === 'diff')) {

A single commit can never produce multiple types, because the code doesn't continue when a type is `return`ed. When it says "no hash", it will never get to make a diff, because how could it, without a hash?

(maybe I misunderstood the question)
