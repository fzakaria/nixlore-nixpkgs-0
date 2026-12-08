From: "robcohen" <robcohen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rustledger: init at 0.25.0
Date: Tue, 08 Dec 2026 17:45:23 +0000
Message-ID: <598567.rc4845093244@nixpkgs.nixlore.dev>
In-Reply-To: <598567.rc4829498445@nixpkgs.nixlore.dev>
References: <598567@nixpkgs.nixlore.dev> <598567.rc4829498445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598567#discussion_r4845093244
X-GitHub-Login: robcohen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ru/rustledger/package.nix b/pkgs/by-name/ru/rustledger/package.nix
> @@ -0,0 +1,74 @@
> [...]
> +  doInstallCheck = true;
> +
> +  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
> +    installShellCompletion --cmd rledger \
> +      --bash <($out/bin/rledger completions bash) \
> +      --fish <($out/bin/rledger completions fish) \
> +      --zsh <($out/bin/rledger completions zsh)
> +  '';

Thanks, I changed it to follow avalanche-cli as suggested. 

The completions are generated with buildPackages.rustledger instead of being skipped. Both the native and pkgsCross.aarch64-multiplatform builds evaluate, and a native rebuild installs all three completions. 

I also dropped "Fast" from the description, might be too editorialized even though it's way faster than beancount.
