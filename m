From: "northbymidwest" <northbymidwest@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cdebug: init at 0.0.19
Date: Sat, 05 Sep 2026 02:10:55 +0000
Message-ID: <559748.rc3939106009@nixpkgs.nixlore.dev>
In-Reply-To: <559748.rc3937905655@nixpkgs.nixlore.dev>
References: <559748@nixpkgs.nixlore.dev> <559748.rc3937905655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559748#discussion_r3939106009
X-GitHub-Login: northbymidwest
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

Fixed!
