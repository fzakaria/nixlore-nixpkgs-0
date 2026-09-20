From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] actionlint: 1.7.12 -> 1.17.0, change fork due to new maintainer
Date: Sun, 20 Sep 2026 12:21:18 +0000
Message-ID: <561437.rc4056923212@nixpkgs.nixlore.dev>
In-Reply-To: <561437.rc3994963477@nixpkgs.nixlore.dev>
References: <561437@nixpkgs.nixlore.dev> <561437.rc3994963477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561437#discussion_r4056923212
X-GitHub-Login: wolfgangwalther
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

> actionlint is also used in Nixpkgs CI.

Latest zizmor requires using the new [self-repository](https://github.blog/changelog/2026-07-30-reference-same-repository-actions-with-self-repository-syntax/) syntax. [Unforked actionlint doesn't support it](https://github.com/rhysd/actionlint/issues/711).

This means it will be required to deal with this one way or another: Either drop `actionlint` from Nixpkgs CI or be OK with changing to the fork.

(or ignore the zizmor suggestion, but that would be actively bad... this is a good and important change to make)
