From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cdebug: init at 0.0.19
Date: Fri, 04 Sep 2026 21:10:19 +0000
Message-ID: <559748.rc3937905655@nixpkgs.nixlore.dev>
In-Reply-To: <559748.patch.5534d347db4b@nixpkgs.nixlore.dev>
References: <559748@nixpkgs.nixlore.dev> <559748.patch.5534d347db4b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559748#discussion_r3937905655
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cd/cdebug/package.nix b/pkgs/by-name/cd/cdebug/package.nix
> @@ -0,0 +1,61 @@
> [...]
> +  doCheck = false;
> +
> +  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
> +    installShellCompletion --cmd cdebug \
> +      --bash <($out/bin/cdebug completion bash) \
> +      --fish <($out/bin/cdebug completion fish) \
> +      --zsh <($out/bin/cdebug completion zsh)
> +  '';

Would you consider implementing a pattern like [this one](https://github.com/NixOS/nixpkgs/blob/a5cc6f2c37bf518436dc8d1c288ccd0c43c2f4c4/pkgs/by-name/wi/witness/package.nix#L45-L58)?  The way this is written now will produce a different output when cross-compiled, which isn't ideal.
