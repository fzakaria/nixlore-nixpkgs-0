From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] workflows/bot: improve for treewides
Date: Thu, 06 Nov 2025 16:25:50 +0000
Message-ID: <459170.rc2499766762@nixpkgs.nixlore.dev>
In-Reply-To: <459170.rc2499613033@nixpkgs.nixlore.dev>
References: <459170@nixpkgs.nixlore.dev> <459170.rc2499613033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459170#discussion_r2499766762
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/github-script/bot.js b/ci/github-script/bot.js
> @@ -576,7 +576,10 @@ module.exports = async ({ github, context, core, dry }) => {
>  
>    // Controls level of parallelism. Applies to both the number of concurrent requests
>    // as well as the number of concurrent workers going through the list of PRs.
> -  const maxConcurrent = 20
> +  // We'll only boost concurrency when we're running many PRs in parallel on a schedule,
> +  // but not for single PRs. This avoids things going wild, when we accidentally make
> +  // too many API requests on treewides.
> +  const maxConcurrent = context.eventName === 'pull_request' ? 1 : 20

Entirely right, this is the wrong check to begin with. I'll want to do the same check that is done inside the rate limiter with `context.payload.pull_request`.
