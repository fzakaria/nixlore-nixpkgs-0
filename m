From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci/github-script/bot: label llm-assisted PRs accordingly
Date: Fri, 17 Jul 2026 07:01:08 +0000
Message-ID: <542798.rc3601050766@nixpkgs.nixlore.dev>
In-Reply-To: <542798.rc3600471455@nixpkgs.nixlore.dev>
References: <542798@nixpkgs.nixlore.dev> <542798.rc3600471455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542798#discussion_r3601050766
X-GitHub-Login: ethancedwards8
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

Tbh I had initially started out using ^ and $ then decided against it and forgot to remove. Thanks. Will fix in the morning.

all mistakes are _human_ mistakes :)
