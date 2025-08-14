From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ci/github-script/commits: allow reason for not cherry-picking
Date: Thu, 14 Aug 2025 07:11:15 +0000
Message-ID: <433387.rc2275687856@nixpkgs.nixlore.dev>
In-Reply-To: <433387.rc2274589353@nixpkgs.nixlore.dev>
References: <433387@nixpkgs.nixlore.dev> <433387.rc2274589353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433387#discussion_r2275687856
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/github-script/commits.js b/ci/github-script/commits.js
> @@ -175,10 +214,29 @@ module.exports = async function ({ github, context, core, dry }) {
> [...]
> +      core.summary.addRaw('This requires changes to the unstable `master` and `staging` branches first, before backporting them.', true)
> +      core.summary.addRaw('', true)
> +      core.summary.addRaw('Occasionally, commits are not cherry-picked at all, for example when updating minor versions of packages which have already advanced to the next major on unstable.', true)
> +      core.summary.addRaw('These commits can optionally be marked with a `No-Cherry-Pick: <reason>` footer.', true)
> +      core.summary.addRaw('', true)
> +    }
> +
> +    if (results.some(({ severity, diff }) => severity == 'warning' && diff)) {

I gave each (relevant) result a `type` - these can now easily be checked in this condition. Should be much easier to understand.
