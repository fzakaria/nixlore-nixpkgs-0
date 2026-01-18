From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] envdiff: init at 0.2.1
Date: Sun, 18 Jan 2026 22:44:48 +0000
Message-ID: <481387.rc2702786292@nixpkgs.nixlore.dev>
In-Reply-To: <481387.patch.d713a4791fff@nixpkgs.nixlore.dev>
References: <481387@nixpkgs.nixlore.dev> <481387.patch.d713a4791fff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481387#discussion_r2702786292
X-GitHub-Login: ethancedwards8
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

afaik the current meta is to hardcode these instead of using mainProgram like this
