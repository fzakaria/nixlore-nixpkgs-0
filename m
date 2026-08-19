From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] circleci-cli: 0.1.38646 -> 1.0.48571
Date: Wed, 19 Aug 2026 14:42:23 +0000
Message-ID: <551184.rc3814000139@nixpkgs.nixlore.dev>
In-Reply-To: <551184.patch.90854367dd66@nixpkgs.nixlore.dev>
References: <551184@nixpkgs.nixlore.dev> <551184.patch.90854367dd66@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551184#discussion_r3814000139
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ci/circleci-cli/package.nix b/pkgs/by-name/ci/circleci-cli/package.nix
> @@ -25,17 +27,16 @@ buildGoModule (finalAttrs: {
> [...]
>      installShellCompletion --cmd circleci \
> -      --bash <(HOME=$TMPDIR $out/bin/circleci completion bash --skip-update-check) \
> -      --zsh <(HOME=$TMPDIR $out/bin/circleci completion zsh --skip-update-check)
> +      --bash <(HOME=$TMPDIR $out/bin/circleci completion bash) \
> +      --zsh <(HOME=$TMPDIR $out/bin/circleci completion zsh) \
> +      --fish <(HOME=$TMPDIR $out/bin/circleci completion fish)
> +
> +    HOME=$TMPDIR $out/bin/circleci man --output $out/share/man/man1/circleci.1

Please use installManPage instead
