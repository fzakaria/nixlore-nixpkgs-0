From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ci/github-script/bot: skip expired artifacts, log PR author; ci/github-script/reviewers: convert all usernames to lowercase
Date: Sat, 22 Nov 2025 20:32:43 +0000
Message-ID: <464046.rc2553341294@nixpkgs.nixlore.dev>
In-Reply-To: <464046.rc2553299830@nixpkgs.nixlore.dev>
References: <464046@nixpkgs.nixlore.dev> <464046.rc2553299830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464046#discussion_r2553341294
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/github-script/bot.js b/ci/github-script/bot.js
> @@ -46,7 +46,7 @@ module.exports = async ({ github, context, core, dry }) => {
>            name: 'maintainers',
>          })
>        ).data.artifacts[0]
> -      if (!artifact) continue
> +      if (!artifact || artifact.expired) continue

This doesn't seem to work, yet. We still get the same error, which is... really odd, to say the least.
