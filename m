From: "rhendric" <rhendric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci/github-script/bot: label PRs for unmaintained packages
Date: Wed, 23 Sep 2026 00:32:24 +0000
Message-ID: <565394.rc4077944427@nixpkgs.nixlore.dev>
In-Reply-To: <565394.rc4077696118@nixpkgs.nixlore.dev>
References: <565394@nixpkgs.nixlore.dev> <565394.rc4077696118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565394#discussion_r4077944427
X-GitHub-Login: rhendric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/github-script/bot.js b/ci/github-script/bot.js
> @@ -483,6 +483,18 @@ export default async ({ github, context, core, dry }) => {
> [...]
> +            await readFile(`${pull_number}/maintainers.json`, 'utf-8'),
> +          ),
> +        ).map((id) => parseInt(id))
> +
> +        prLabels['7.unmaintained'] =
> +          user_maintainers.length === 0 &&
> +          team_maintainers.length === 0 &&
> +          owners.length === 0

*Sweet mercy.* Thank you for catching that.
