From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci/github-script/bot: label PRs for unmaintained packages
Date: Tue, 22 Sep 2026 23:47:57 +0000
Message-ID: <565394.rc4077696118@nixpkgs.nixlore.dev>
In-Reply-To: <565394.patch.db2eedfcba59@nixpkgs.nixlore.dev>
References: <565394@nixpkgs.nixlore.dev> <565394.patch.db2eedfcba59@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565394#discussion_r4077696118
X-GitHub-Login: mdaniels5757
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

This won't work as intended because, at least sometimes, `owners` apparently has the value `[ "\n" ]`?! (This can be reproduced, at least at the moment, by adding some logging and running `./run bot NixOS nixpkgs 562671`.

Adding `.map(s => s.trim()).filter(Boolean)` to the code that defines `owners` seems to do the trick. Ew.
