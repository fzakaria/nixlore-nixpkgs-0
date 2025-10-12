From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] workflows/bot: set "merge-bot eligible" label
Date: Sun, 12 Oct 2025 17:34:50 +0000
Message-ID: <451312.rc2424657881@nixpkgs.nixlore.dev>
In-Reply-To: <451312.rc2423751740@nixpkgs.nixlore.dev>
References: <451312@nixpkgs.nixlore.dev> <451312.rc2423751740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451312#discussion_r2424657881
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/github-script/bot.js b/ci/github-script/bot.js
> @@ -148,20 +151,19 @@ module.exports = async ({ github, context, core, dry }) => {
>        ).labels
>  
>        Object.assign(prLabels, evalLabels, {
> +        '4.workflow: merge-bot eligible': await handleMerge({

Well… being merge‐conflicted depends on the state of the target branch and the state of the PR. So does merge bot eligibility: the maintainer list is in the target branch and the list of changed files is in the PR state. Seems similar to me.
