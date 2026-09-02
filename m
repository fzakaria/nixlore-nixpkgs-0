From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] circleci-cli: 0.1.38646 -> 1.0.48571
Date: Wed, 02 Sep 2026 11:00:58 +0000
Message-ID: <551184.rc3913391043@nixpkgs.nixlore.dev>
In-Reply-To: <551184.patch.90854367dd66@nixpkgs.nixlore.dev>
References: <551184@nixpkgs.nixlore.dev> <551184.patch.90854367dd66@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551184#discussion_r3913391043
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ci/circleci-cli/package.nix b/pkgs/by-name/ci/circleci-cli/package.nix
> @@ -25,17 +27,17 @@ buildGoModule (finalAttrs: {
> [...]
>      installShellCompletion --cmd circleci \
> -      --bash <(HOME=$TMPDIR $out/bin/circleci completion bash --skip-update-check) \
> -      --zsh <(HOME=$TMPDIR $out/bin/circleci completion zsh --skip-update-check)
> +      --bash <(HOME=$TMPDIR $out/bin/circleci completion bash) \
> +      --zsh <(HOME=$TMPDIR $out/bin/circleci completion zsh) \
> +      --fish <(HOME=$TMPDIR $out/bin/circleci completion fish)
> +
> +    HOME=$TMPDIR $out/bin/circleci man --output $TMPDIR/circleci.1

It might be cleaner to add `writableTmpDirAsHomeHook` to `nativeBuildInputs`.
