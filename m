From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cardwire: init and nixos/cardwired: init
Date: Thu, 13 Aug 2026 04:34:19 +0000
Message-ID: <520557.rc3772451763@nixpkgs.nixlore.dev>
In-Reply-To: <520557.patch.b10318756379@nixpkgs.nixlore.dev>
References: <520557@nixpkgs.nixlore.dev> <520557.patch.b10318756379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520557#discussion_r3772451763
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/cardwire/package.nix b/pkgs/by-name/ca/cardwire/package.nix
> @@ -0,0 +1,122 @@
> [...]
> +  ''
> +  + lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
> +    installShellCompletion --cmd cardwire \
> +      --fish <($out/bin/cardwire completion fish) \
> +      --bash <($out/bin/cardwire completion bash) \
> +      --zsh <($out/bin/cardwire completion zsh)
> +  '';
> +

```suggestion

  doInstallCheck = true;
  nativeInstallCheckInputs = [ versionCheckHook ];

```
