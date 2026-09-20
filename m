From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] actionlint: 1.7.12 -> 1.17.0, change fork due to new maintainer
Date: Sun, 20 Sep 2026 12:57:39 +0000
Message-ID: <561437.rc4056989892@nixpkgs.nixlore.dev>
In-Reply-To: <561437.rc3994963477@nixpkgs.nixlore.dev>
References: <561437@nixpkgs.nixlore.dev> <561437.rc3994963477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561437#discussion_r4056989892
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ac/actionlint/package.nix b/pkgs/by-name/ac/actionlint/package.nix
> @@ -5,34 +5,70 @@
> [...]
>    src = fetchFromGitHub {
> -    owner = "rhysd";
> +    owner = "kjanat";
>      repo = "actionlint";
>      tag = "v${finalAttrs.version}";
> -    hash = "sha256-mACSb3sYQtkijzk10mPi2ndy3zakonW1jlU7D/DV+SM=";
> +    hash = "sha256-zlBSx7zFUEmTMmCL8J0SSUGN8kQrWPlmq84BzYqsuXw=";
>    };

@wolfgangwalther I also come here due to zizmor.  Actually, there are more ways to solve this specific issue:

- [Ignore the issue][1] in actionlint instead of zizmor
- Cherry-pick a patch supporting self-repository syntax to actionlint
- Use [a minimal fork][2] of actionlint, instead of `kjanat`'s

Also note that there is risk in switching to a fork and it is possible to package multiple variants/forks together in Nixpkgs.

[1]: https://github.com/jian-lin/nima/blob/8a1d5c3fea79ad6f4c70ce66866611dc7adfb227/dev-shells/git-hooks.nix#L23
[2]: https://github.com/rhysd/actionlint/issues/719#issuecomment-5724360029
