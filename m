From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ci/github-script/labels: auto close package request issues
Date: Wed, 20 Aug 2025 18:24:32 +0000
Message-ID: <434730.rc2288957280@nixpkgs.nixlore.dev>
In-Reply-To: <434730.rc2288937647@nixpkgs.nixlore.dev>
References: <434730@nixpkgs.nixlore.dev> <434730.rc2288937647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434730#discussion_r2288957280
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/github-script/labels.js b/ci/github-script/labels.js
> @@ -191,6 +225,9 @@ module.exports = async function ({ github, context, core, dry }) {
>          Object.assign(itemLabels, await handlePullRequest({ item, stats }))
>        } else {
>          stats.issues++
> +        if (item.labels.some(({ name }) => name === '4.workflow: auto-close')) {
> +          if (await handleAutoClose(item)) return

> Q: what's the early return for here?

The idea is that... an issue that we just closed, we don't need to add/remove labels anymore. We posted a comment.. so in this case, we would actually *remove* the stale label, if we continued. Early return seems better.

I fully agree.. I need to add comments here.
