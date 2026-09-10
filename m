From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tokui: init at 0.12.0
Date: Thu, 10 Sep 2026 13:09:24 +0000
Message-ID: <561170.rc3979382501@nixpkgs.nixlore.dev>
In-Reply-To: <561170.rc3958882406@nixpkgs.nixlore.dev>
References: <561170@nixpkgs.nixlore.dev> <561170.rc3958882406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561170#discussion_r3979382501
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

I personally think that the first pattern is better because, as an example, it would allow me to build the package on my x86-64 NixOS machine even though I don't have ARM emulation enabled.
