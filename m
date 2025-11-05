From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ci/github-script/bot: request reviewers
Date: Wed, 05 Nov 2025 14:44:34 +0000
Message-ID: <458604.rc2494848720@nixpkgs.nixlore.dev>
In-Reply-To: <458604.rc2494812510@nixpkgs.nixlore.dev>
References: <458604@nixpkgs.nixlore.dev> <458604.rc2494812510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458604#discussion_r2494848720
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/github-script/reviewers.js b/ci/github-script/reviewers.js
> @@ -0,0 +1,129 @@
> +// Caching the list of team members saves API requests when running the bot on the schedule and
> +// processing many PRs at once.
> +const members = {}

I believe this was added in preparation for this TODO:

https://github.com/wolfgangwalther/nixpkgs/blob/fc69b69871461448b6549962ed9b2a7e5bd6fcd7/ci/github-script/bot.js#L389-L393

However, a better way to handle that may be for `bot.js` to pass `reviewers.js` a reference to its `getTeamMembers` function.
