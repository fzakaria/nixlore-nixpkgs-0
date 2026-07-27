From: "HigherOrderLogic" <HigherOrderLogic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sessiond: init at 0.1.1
Date: Mon, 27 Jul 2026 07:35:50 +0000
Message-ID: <546074.rc3655224268@nixpkgs.nixlore.dev>
In-Reply-To: <546074.patch.1d838ddcdade@nixpkgs.nixlore.dev>
References: <546074@nixpkgs.nixlore.dev> <546074.patch.1d838ddcdade@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546074#discussion_r3655224268
X-GitHub-Login: HigherOrderLogic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/se/sessiond/package.nix b/pkgs/by-name/se/sessiond/package.nix
> @@ -0,0 +1,73 @@
> [...]
> +    mv $out/bin/ctl $out/bin/sessionctl
> +
> +    installShellCompletion --cmd sessionctl \
> +      --bash <($out/bin/sessionctl completions bash) \
> +      --zsh <($out/bin/sessionctl completions zsh) \
> +      --fish <($out/bin/sessionctl completions fish) \
> +      --nushell <($out/bin/sessionctl completions nushell)
> +  ''

```suggestion
  + lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
    installShellCompletion --cmd sessionctl \
      --bash <($out/bin/sessionctl completions bash) \
      --zsh <($out/bin/sessionctl completions zsh) \
      --fish <($out/bin/sessionctl completions fish) \
      --nushell <($out/bin/sessionctl completions nushell)
  ''
```
