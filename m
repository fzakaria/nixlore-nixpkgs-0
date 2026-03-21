From: "JarvisCraft" <JarvisCraft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zmk-cli: init at 0.5.0
Date: Sat, 21 Mar 2026 13:05:09 +0000
Message-ID: <501939.rc2969566204@nixpkgs.nixlore.dev>
In-Reply-To: <501939.patch.7e305c5e6ab2@nixpkgs.nixlore.dev>
References: <501939@nixpkgs.nixlore.dev> <501939.patch.7e305c5e6ab2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501939#discussion_r2969566204
X-GitHub-Login: JarvisCraft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zm/zmk-cli/package.nix b/pkgs/by-name/zm/zmk-cli/package.nix
> @@ -0,0 +1,75 @@
> [...]
> +  '';
> +
> +  postInstall = ''
> +    installShellCompletion --cmd zmk \
> +      --bash <(_TYPER_COMPLETE_TEST_DISABLE_SHELL_DETECTION=1 $out/bin/zmk --show-completion bash) \
> +      --zsh <(_TYPER_COMPLETE_TEST_DISABLE_SHELL_DETECTION=1 $out/bin/zmk --show-completion zsh) \
> +      --fish <(_TYPER_COMPLETE_TEST_DISABLE_SHELL_DETECTION=1 $out/bin/zmk --show-completion fish)
> +  '';

`_TYPER_COMPLETE_TEST_DISABLE_SHELL_DETECTION` is used to force generation for specific shell instead of auto-detecting it
