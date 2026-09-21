From: "HigherOrderLogic" <HigherOrderLogic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci/github-script/bot: label PRs for unmaintained packages
Date: Mon, 21 Sep 2026 02:32:00 +0000
Message-ID: <565394.rc4058914106@nixpkgs.nixlore.dev>
In-Reply-To: <565394.patch.db2eedfcba59@nixpkgs.nixlore.dev>
References: <565394@nixpkgs.nixlore.dev> <565394.patch.db2eedfcba59@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565394#discussion_r4058914106
X-GitHub-Login: HigherOrderLogic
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

Does this assume that new packages will always have maintainers?
