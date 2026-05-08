From: "Jayman2000" <Jayman2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ecwolf: update source and meta
Date: Fri, 08 May 2026 12:57:35 +0000
Message-ID: <513217.r4252369930@nixpkgs.nixlore.dev>
In-Reply-To: <513217@nixpkgs.nixlore.dev>
References: <513217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513217#pullrequestreview-4252369930
X-GitHub-Login: Jayman2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

[At the moment, `CONTRIBUTING.md` says:](https://github.com/NixOS/nixpkgs/blob/f727483c47a45832bf4b112ab0ae058de8696b02/CONTRIBUTING.md#commit-conventions)

> ## Commit conventions
>
> - Create one commit for each logical unit.
>
> - \[…\]
>
> ### Writing good commit messages
>
> It's important to include relevant information in the *commit message*, so others can later understand *why* a change was made.
> While this potentially can be understood by reading code, PR discussion or upstream changes, doing so often requires a lot of work.

At the moment, this pull request has one commit for five logical units. I think that it would be better if that one commit was split up into smaller commits. Additionally, the commit message for the single commit just says “ecwolf: update source, fix update script and meta”. The commit message doesn’t explain why any of the changes where made.

I created [a branch where I split this pull request’s commit into multiple different smaller commits](https://codeberg.org/JasonYundt/nixpkgs-backup/src/branch/pr-513217-suggestions). In that branch, I also removed the changes that were made to the `ecwolf` package’s update script (see the other comment that is a part of this review). If you want, you can take a look at the changes from that branch and potentially incorporate them into this pull request’s branch by doing the following:

1. Open a terminal.

1. Change directory into a local clone of Nixpkgs by running this command:

    ```bash
    cd <path to Nixpkgs>
    ```
1. Add a Git remote for the version of Nixpkgs that I have on [Codeberg](https://codeberg.org) by running this command:

    ```bash
    git remote add codeberg-JasonYundt https://codeberg.org/JasonYundt/nixpkgs-backup.git
    ```
1. Update the locally stored state for that remote by running this command:

    ```bash
    git fetch codeberg-JasonYundt
    ```
1. Switch to a local copy of the branch that I created by running this command:

    ```bash
    git switch --track codeberg-JasonYundt/pr-513217-suggestions
    ```
1. Review the changes in that branch. I recommend doing so running `git log --reverse --patch master..`

1. _(Optional)_ If you have any suggestions for how things in that branch could be improved, then make changes using `git rebase` and `git commit --amend`.

1. If you want to incorporate the changes from that branch into this pull request, then do the following:

    1. Switch to your local version of this pull request’s branch by doing the following:

        ```bash
        git switch ecwolf-fix
        ```
    1. Make your local `ecwolf-fix` branch match your local `pr-513217-suggestions` branch by running this command:

        ```bash
        git reset --hard pr-513217-suggestions
        ```
    1. Make your remote `ecwolf-fix` branch match your local `ecwolf-fix` branch by running this command:

        ```bash
        git push --force
        ```
