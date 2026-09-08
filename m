From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tokui: init at 0.12.0
Date: Tue, 08 Sep 2026 14:20:16 +0000
Message-ID: <561170.rc3958882406@nixpkgs.nixlore.dev>
In-Reply-To: <561170.patch.3669b72f0fa2@nixpkgs.nixlore.dev>
References: <561170@nixpkgs.nixlore.dev> <561170.patch.3669b72f0fa2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561170#discussion_r3958882406
X-GitHub-Login: coolcuber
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

Could this be modified to follow a pattern like the one [here](https://github.com/NixOS/nixpkgs/blob/93108a538f079596c9a16c72cf03e9322782b6dd/pkgs/by-name/no/notation/package.nix#L46-L58)?  The way it's written now creates a different result when cross-compiling than when not.
