From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glab: 1.80.4 -> 1.81.0
Date: Sat, 24 Jan 2026 18:11:04 +0000
Message-ID: <483415.rc2724458068@nixpkgs.nixlore.dev>
In-Reply-To: <483415.patch.178938d10c9f@nixpkgs.nixlore.dev>
References: <483415@nixpkgs.nixlore.dev> <483415.patch.178938d10c9f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483415#discussion_r2724458068
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gl/glab/package.nix b/pkgs/by-name/gl/glab/package.nix
> @@ -13,13 +13,13 @@
> [...]
>  
>    src = fetchFromGitLab {
>      owner = "gitlab-org";
>      repo = "cli";
>      tag = "v${finalAttrs.version}";
> -    hash = "sha256-HjE7dhXA8RMS7Qm4rUENrAbCg072oxFpvcLRMzKzX28=";
> +    hash = "sha256-L6KFxxg9zW1EZZ0nDd9ft3TsXV4M1P1AhK1/Gg5+4Xk=";
>      leaveDotGit = true;

Note for reviewers: Using leaveDotGit breaks auto-update system.

With `leaveDotGit` enabled, the Git repository is cloned with https://gitlab.com/gitlab-org/cli.git URL (instead of the tarball URL) which breaks the fetch_gitlab_versions in nix-update.

See

* https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/fetchgitlab/default.nix#L111
* https://github.com/Mic92/nix-update/blob/main/nix_update/version/gitlab.py#L14
