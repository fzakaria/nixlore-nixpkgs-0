From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] github-desktop: 3.4.13 -> 3.5.7, package from source, add dtomvan as a maintainer
Date: Wed, 24 Sep 2025 08:54:40 +0000
Message-ID: <428742.rc2375062262@nixpkgs.nixlore.dev>
In-Reply-To: <428742.rc2373635207@nixpkgs.nixlore.dev>
References: <428742@nixpkgs.nixlore.dev> <428742.rc2373635207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428742#discussion_r2375062262
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/github-desktop/package.nix b/pkgs/by-name/gi/github-desktop/package.nix
> @@ -1,107 +1,200 @@
> [...]
> +
> +  env = {
> +    ELECTRON_SKIP_BINARY_DOWNLOAD = "1";
> +    # HACK: .git isn't available, so we provide a fake SHA through an
> +    # environment variable that's usually used by CircleCI to override the
> +    # commit hash in the build info
> +    # Source: https://github.com/desktop/desktop/blob/d4443aad6a5880a505222bccdb955cfeb6cec97a/app/git-info.ts#L82
> +    CIRCLE_SHA1 = "Nixpkgs";

Weirdly getting `fatal: not a git repository (or any of the parent directories): .git` when I try that:

```nix
  src = fetchFromGitHub {
    owner = "desktop";
    repo = "desktop";
    tag = "release-${finalAttrs.version}";
    hash = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
    leaveDotGit = true;
    fetchSubmodules = true;
    postFetch = ''
      git rev-parse HEAD > .gitrev
      rm -rf .git
    '';
  };
```
