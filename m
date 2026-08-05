From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pkgs/README: explain better why to use a `passthru.updateScript`
Date: Wed, 05 Aug 2026 03:47:04 +0000
Message-ID: <545903.rc3717773744@nixpkgs.nixlore.dev>
In-Reply-To: <545903.patch.9ac8839b3b44@nixpkgs.nixlore.dev>
References: <545903@nixpkgs.nixlore.dev> <545903.patch.9ac8839b3b44@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545903#discussion_r3717773744
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/README.md b/pkgs/README.md
> @@ -1079,6 +1057,71 @@ The commit object contains the following values:
> [...]
> +
> +#### `gitUpdater`
> +
> +Used to update `src` attributes defined with `fetchGit` to new Git tags.
> +
> +#### `unstableGitUpdater`
> +
> +Used to update `src` attributes defined with `fetchGit` to new Git revisions, and update the `version` attribute value per [Nixpkgs versioning conventions](#versioning).

Note that, in Nixpkgs, we use `fetchgit` instead of (builtins.)`fetchGit`.

And I wouldn't use `fetchgit` here because `unstableGitUpdater`, by default, actually supports more `src` fetchers than it, as long as the git repo url can be got from fetcher's `src.gitRepoUrl`.  By default, this means many features, including but not limited to `fetchFromGitHub`, `fetchFromGitLab`, `fetchgit` and more.

In addition, you can pass git repo `url` directly to `unstableGitUpdater`.
