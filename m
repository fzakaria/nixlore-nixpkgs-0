From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buck2: Refactor to be dynamic, clean-up
Date: Thu, 28 Aug 2025 19:28:13 +0000
Message-ID: <437985.rc2308343379@nixpkgs.nixlore.dev>
In-Reply-To: <437985.patch.a9022a9cd608@nixpkgs.nixlore.dev>
References: <437985@nixpkgs.nixlore.dev> <437985.patch.a9022a9cd608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437985#discussion_r2308343379
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bu/buck2/package.nix b/pkgs/by-name/bu/buck2/package.nix
> @@ -42,128 +43,105 @@ let
> [...]
> -    installShellCompletion --cmd buck2 \
> -      --bash <( $out/bin/buck2 completion bash ) \
> -      --fish <( $out/bin/buck2 completion fish ) \
> -      --zsh <( $out/bin/buck2 completion zsh )
> -  '';
> +
> +  # Have to put this at a weird stage because if it is put in
> +  # postInstal, preFixup, or postFixup, autoPatchelf wouldn't

```suggestion
  # postInstall, preFixup, or postFixup, autoPatchelf wouldn't
```

typo
