From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ci/github-script/bot: improve parallelism
Date: Tue, 04 Nov 2025 12:05:42 +0000
Message-ID: <458409.rc2490254771@nixpkgs.nixlore.dev>
In-Reply-To: <458409.patch.1197fe48da1d@nixpkgs.nixlore.dev>
References: <458409@nixpkgs.nixlore.dev> <458409.patch.1197fe48da1d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458409#discussion_r2490254771
X-GitHub-Login: MattSturgeon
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

We can simplify using [`Array.from()`](https://developer.mozilla.org/en-US/docs/Web/JavaScript/Reference/Global_Objects/Array/from) (emphasis mine):
> `Array.from()` lets you create Arrays from:
> - [iterable objects](https://developer.mozilla.org/en-US/docs/Web/JavaScript/Reference/Iteration_protocols) (objects such as [`Map`](https://developer.mozilla.org/en-US/docs/Web/JavaScript/Reference/Global_Objects/Map) and [`Set`](https://developer.mozilla.org/en-US/docs/Web/JavaScript/Reference/Global_Objects/Set)); or, if the object is not iterable,
> - array-like objects (**objects with a `length` property** and indexed elements).

```suggestion
        Array.from({ length: 20 }, async () => {
```
