From: "stig" <stig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] circleci-cli: 0.1.38646 -> 1.0.48571
Date: Mon, 10 Aug 2026 16:41:51 +0000
Message-ID: <551184.rc3751490760@nixpkgs.nixlore.dev>
In-Reply-To: <551184.patch.90854367dd66@nixpkgs.nixlore.dev>
References: <551184@nixpkgs.nixlore.dev> <551184.patch.90854367dd66@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551184#discussion_r3751490760
X-GitHub-Login: stig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ci/circleci-cli/package.nix b/pkgs/by-name/ci/circleci-cli/package.nix
> @@ -25,17 +27,16 @@ buildGoModule (finalAttrs: {
> [...]
> +    "-X main.version=${finalAttrs.version}"
>    ];
> 
>    postInstall = ''
> -    mv $out/bin/circleci-cli $out/bin/circleci
> -
>      installShellCompletion --cmd circleci \
> -      --bash <(HOME=$TMPDIR $out/bin/circleci completion bash --skip-update-check) \

Dropping `--skip-update-check` mirrors https://github.com/Homebrew/homebrew-core/pull/297306/changes
