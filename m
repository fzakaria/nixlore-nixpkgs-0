From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] workflows/bot: set "merge-bot eligible" label
Date: Sat, 01 Nov 2025 16:17:46 +0000
Message-ID: <451312.rc2483782281@nixpkgs.nixlore.dev>
In-Reply-To: <451312.rc2423751740@nixpkgs.nixlore.dev>
References: <451312@nixpkgs.nixlore.dev> <451312.rc2423751740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451312#discussion_r2483782281
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/github-script/bot.js b/ci/github-script/bot.js
> @@ -148,20 +151,19 @@ module.exports = async ({ github, context, core, dry }) => {
>        ).labels
>  
>        Object.assign(prLabels, evalLabels, {
> +        '4.workflow: merge-bot eligible': await handleMerge({

With https://github.com/NixOS/nixpkgs/pull/451362 in mind, I follow your argument - some PRs will only become eligible with an approval. I changed the label to `2.status`.
