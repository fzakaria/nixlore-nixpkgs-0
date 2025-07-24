From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] glab: 1.61.0 -> 1.62.0, cleanup
Date: Thu, 24 Jul 2025 16:48:27 +0000
Message-ID: <426485.rc2229035649@nixpkgs.nixlore.dev>
In-Reply-To: <426485.rc2227938468@nixpkgs.nixlore.dev>
References: <426485@nixpkgs.nixlore.dev> <426485.rc2227938468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426485#discussion_r2229035649
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gl/glab/package.nix b/pkgs/by-name/gl/glab/package.nix
> @@ -3,35 +3,49 @@
> [...]
>  
>    src = fetchFromGitLab {
>      owner = "gitlab-org";
>      repo = "cli";
>      tag = "v${finalAttrs.version}";
> -    hash = "sha256-pouFnmHCfRFDy+MMbRI82o73jO8hRewHeXgGnJ4hnww=";
> +    hash = "sha256-+dXMlNc54i/vEwYV0YRKXrdWejcgfXFW+tFq3tf8TZY=";
> +    leaveDotGit = true;

> Do you have an idea on how to retrieve the commit id without using leaveDotGit and without specifying it explicitly in the nix file ?

No.

builtins.fetchGit could work, but AFAIK it's banned in nixpkgs, since using it would have all clients start downloading sources just to eval the package set.

If you see at the end of https://github.com/NixOS/nixpkgs/issues/8567, we might get a hook in the future, to export some stuff (reproducibly) before removing the .git directory.

Hm, wait... doesn't the existing fetchers have some post* hooks already? Looking... fetchgit (which fetchFromGitLab automatically uses in some situations, and can be forced with arg `forceFetchGit = true`) has a postFetch hook. Maybe you can run `git rev-parse HEAD > commit-id` there and then reference the `commit-id` file inside the builder?
