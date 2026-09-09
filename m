From: "KangaZero" <KangaZero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tokui: init at 0.12.0
Date: Wed, 09 Sep 2026 00:58:05 +0000
Message-ID: <561170.rc3963647429@nixpkgs.nixlore.dev>
In-Reply-To: <561170.rc3958882406@nixpkgs.nixlore.dev>
References: <561170@nixpkgs.nixlore.dev> <561170.rc3958882406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561170#discussion_r3963647429
X-GitHub-Login: KangaZero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/to/tokui/package.nix b/pkgs/by-name/to/tokui/package.nix
> @@ -0,0 +1,79 @@
> [...]
> +
> +  postInstall =
> +    lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
> +      installShellCompletion --cmd ${finalAttrs.meta.mainProgram} \
> +        --bash <($out/bin/${finalAttrs.meta.mainProgram} completion bash) \
> +        --fish <($out/bin/${finalAttrs.meta.mainProgram} completion fish) \
> +        --zsh <($out/bin/${finalAttrs.meta.mainProgram} completion zsh)
> +    ''

This is done. Thanks, was not aware of it producing a different result when cross-compiling.
