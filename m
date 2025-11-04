From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ci/github-script/bot: improve parallelism
Date: Tue, 04 Nov 2025 11:56:56 +0000
Message-ID: <458409.rc2490232321@nixpkgs.nixlore.dev>
In-Reply-To: <458409.patch.810b9ba51da5@nixpkgs.nixlore.dev>
References: <458409@nixpkgs.nixlore.dev> <458409.patch.810b9ba51da5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458409#discussion_r2490232321
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/github-script/withRateLimit.js b/ci/github-script/withRateLimit.js
> @@ -13,7 +13,7 @@ module.exports = async ({ github, core }, callback) => {
>    //   https://docs.github.com/en/rest/using-the-rest-api/best-practices-for-using-the-rest-api
>    const allLimits = new Bottleneck({
>      // Avoid concurrent requests
> -    maxConcurrent: 1,
> +    maxConcurrent: 20,

Would it be better to make this configurable, so that other workflows can continue to have `maxConcurrent: 1` while `bot.js` specifically can increase its value?
