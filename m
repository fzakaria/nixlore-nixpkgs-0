From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ci/github-script/bot: improve parallelism
Date: Tue, 04 Nov 2025 15:12:36 +0000
Message-ID: <458409.rc2490905728@nixpkgs.nixlore.dev>
In-Reply-To: <458409.rc2490254771@nixpkgs.nixlore.dev>
References: <458409@nixpkgs.nixlore.dev> <458409.rc2490254771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458409#discussion_r2490905728
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/github-script/bot.js b/ci/github-script/bot.js
> @@ -625,11 +625,25 @@ module.exports = async ({ github, context, core, dry }) => {
> [...]
> +      // Instead of handling all items in parallel we set up some workers to handle the queue
> +      // with more controlled parallelism. This avoids problems with `pull_request` fetched at
> +      // the beginning getting out of date towards the end, because it took the whole job 20
> +      // minutes or more to go through 100's of PRs.
> +      await Promise.all(
> +        Array(20)
> +          .fill(null)
> +          .map(async () => {

Oh, that's much better. I was not satisfied with what I had, this is exactly what I was looking for. Also TIL about `Array.from`'s `mapFn` argument - nice.
