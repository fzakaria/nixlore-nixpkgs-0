From: "kpbaks" <kpbaks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] envdiff: init at 0.2.1
Date: Sun, 22 Feb 2026 17:56:11 +0000
Message-ID: <481387.rc2838317795@nixpkgs.nixlore.dev>
In-Reply-To: <481387.rc2702786292@nixpkgs.nixlore.dev>
References: <481387@nixpkgs.nixlore.dev> <481387.rc2702786292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481387#discussion_r2838317795
X-GitHub-Login: kpbaks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/en/envdiff/package.nix b/pkgs/by-name/en/envdiff/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +
> +  nativeBuildInputs = [ installShellFiles ];
> +
> +  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
> +    installShellCompletion --cmd ${finalAttrs.meta.mainProgram} \
> +      --bash <($out/bin/${finalAttrs.meta.mainProgram} completion bash) \
> +      --fish <($out/bin/${finalAttrs.meta.mainProgram} completion fish) \
> +      --zsh <($out/bin/${finalAttrs.meta.mainProgram} completion zsh)

I do not have a strong opinion on this. I can change it to `envdiff` if that is more common
