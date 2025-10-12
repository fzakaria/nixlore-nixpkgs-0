From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] workflows/bot: migrate nixpkgs-merge-bot to GHA
Date: Sun, 12 Oct 2025 17:33:10 +0000
Message-ID: <451168.rc2424654349@nixpkgs.nixlore.dev>
In-Reply-To: <451168.rc2423199671@nixpkgs.nixlore.dev>
References: <451168@nixpkgs.nixlore.dev> <451168.rc2423199671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451168#discussion_r2424654349
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/bot.yml b/.github/workflows/bot.yml
> @@ -3,7 +3,7 @@
>  # access to the GitHub API. This means that it should not evaluate user input in
>  # a way that allows code injection.
>  
> -name: Labels
> +name: Bot

> CI already does the periodic merges with this app.

These have distinguishable commit messages, so that’s fine.

A thought, though: we currently drop the knowledge of *who triggered the merge* from merge‐botted PRs. GitHub lets you customize the description of the merge commit. Perhaps we could put `Co-authored-by: Merger Name <merger@email.example>` in the merge commits? Then there’ll be attribution in the log for the person doing the merge, and it’ll also be easy to distinguish these merge commits.
