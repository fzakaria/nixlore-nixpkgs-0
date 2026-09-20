From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] actionlint: 1.7.12 -> 1.17.0, change fork due to new maintainer
Date: Sun, 20 Sep 2026 18:02:27 +0000
Message-ID: <561437.rc4057651354@nixpkgs.nixlore.dev>
In-Reply-To: <561437.rc3994963477@nixpkgs.nixlore.dev>
References: <561437@nixpkgs.nixlore.dev> <561437.rc3994963477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561437#discussion_r4057651354
X-GitHub-Login: MattSturgeon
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

As a member of the CI team, I'd also prefer to have access to an actively maintained variant for use in our treefmt config. Whether it's packaged instead-of or alongside the original isn't important to me from that perspective.

> it is possible to package multiple variants/forks together in Nixpkgs.

It is possible, but it's generally discouraged to package multiple variants of the same thing, unless there is a strong reason to package multiple variants.

From my perspective, if the fork is well maintained and the original isn't, then it makes more sense to package the fork.

If users want a specific variant, the overrides system is probably the appropriate method to use a different `src`.
