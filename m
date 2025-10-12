From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] workflows/bot: set "merge-bot eligible" label
Date: Sun, 12 Oct 2025 14:15:12 +0000
Message-ID: <451312.rc2424167438@nixpkgs.nixlore.dev>
In-Reply-To: <451312.rc2423751740@nixpkgs.nixlore.dev>
References: <451312@nixpkgs.nixlore.dev> <451312.rc2423751740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451312#discussion_r2424167438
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

Hm, I don't think so. `status` is something temporary in the *lifecycle* of a PR. It's *currently* merge-conflicted. It's *currently* stale. It's *currently* waiting for upstream.

Whether the PR is eligible for the merge-bot is not temporary - at least to a certain degree. Of course it also depends on which files are changed and currently also on which branch it targets. So `status` seems wrong to me. I'm not 100% happy with `4.workflow`, it just felt the best match, so far.
