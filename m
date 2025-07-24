From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] glab: 1.61.0 -> 1.62.0, cleanup
Date: Thu, 24 Jul 2025 17:12:05 +0000
Message-ID: <426485.rc2229096934@nixpkgs.nixlore.dev>
In-Reply-To: <426485.rc2227938468@nixpkgs.nixlore.dev>
References: <426485@nixpkgs.nixlore.dev> <426485.rc2227938468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426485#discussion_r2229096934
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

Oh, you already use postFetch :-) Sorry I missed that. I'm not sure when the leaveDotGit conditional code is executed, but since you explicitly remove .git I don't think it matters.
