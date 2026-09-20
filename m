From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] actionlint: 1.7.12 -> 1.17.0, change fork due to new maintainer
Date: Sun, 20 Sep 2026 19:05:39 +0000
Message-ID: <561437.rc4057791517@nixpkgs.nixlore.dev>
In-Reply-To: <561437.rc3994963477@nixpkgs.nixlore.dev>
References: <561437@nixpkgs.nixlore.dev> <561437.rc3994963477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561437#discussion_r4057791517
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

> As a member of the CI team, I'd also prefer to have access to an actively maintained variant for use in our treefmt config.
> ...
> From my perspective, if the fork is well maintained and the original isn't, then it makes more sense to package the fork.

This seems to ignore the risk of switching to a fork.  In addition, this seems to immediately trust the _newly-created_ fork, which is only one-month old.  Trust has to be built and a fork cannot inherit trust.

Security of Nixpkgs is important.  CI, especially GitHub Actions, is a popular attack vector.  Packages used in Nixpkgs CI must be carefully chosen.
