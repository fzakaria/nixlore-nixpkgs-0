From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci/github-script/bot: label llm-assisted PRs accordingly
Date: Fri, 17 Jul 2026 09:45:00 +0000
Message-ID: <542798.rc3602100536@nixpkgs.nixlore.dev>
In-Reply-To: <542798.rc3601953905@nixpkgs.nixlore.dev>
References: <542798@nixpkgs.nixlore.dev> <542798.rc3601953905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542798#discussion_r3602100536
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/github-script/bot.js b/ci/github-script/bot.js
> @@ -395,6 +395,14 @@ module.exports = async ({ github, context, core, dry }) => {
>          pull_number,
>          per_page: 100,
>        })
> +
> +      // label prs with the label ai-assisted if their
> +      // commits indicate they used AI
> +      const assistedByPattern = /Assisted-by: (?!nix-init)/im
> +      evalLabels['ai-assisted'] = prCommits.some((c) =>

i think this is the name `7. automation`. Imho there is no need to have a nubmer prefix, so that it says as the last tag!
