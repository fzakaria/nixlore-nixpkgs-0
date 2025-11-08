From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pmdarima: disable broken tests
Date: Sat, 08 Nov 2025 19:39:22 +0000
Message-ID: <459326.rc2507089442@nixpkgs.nixlore.dev>
In-Reply-To: <459326.rc2503313849@nixpkgs.nixlore.dev>
References: <459326@nixpkgs.nixlore.dev> <459326.rc2503313849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459326#discussion_r2507089442
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/github-script/bot.js b/ci/github-script/bot.js
> @@ -579,7 +579,7 @@ module.exports = async ({ github, context, core, dry }) => {
>    // We'll only boost concurrency when we're running many PRs in parallel on a schedule,
>    // but not for single PRs. This avoids things going wild, when we accidentally make
>    // too many API requests on treewides.
> -  const maxConcurrent = context.eventName === 'pull_request' ? 1 : 20
> +  const maxConcurrent = context.payload.pull_request ? 1 : 20

@jopejoe1 thank you. I sorted out the problem with my copy of master, let me see if I can sort this. If not, I'll take you up on your offer.
