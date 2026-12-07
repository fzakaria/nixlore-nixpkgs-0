From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rustledger: init at 0.25.0
Date: Mon, 07 Dec 2026 17:42:00 +0000
Message-ID: <598567.rc4829498445@nixpkgs.nixlore.dev>
In-Reply-To: <598567.patch.1592532cc2a0@nixpkgs.nixlore.dev>
References: <598567@nixpkgs.nixlore.dev> <598567.patch.1592532cc2a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598567#discussion_r4829498445
X-GitHub-Login: coolcuber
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

Could you make this more like the shell completion install in [`pkgs.avalanche`](https://github.com/NixOS/nixpkgs/blob/c555305170f8bdcc9d420912c04cdf3d6d61d08c/pkgs/by-name/av/avalanche-cli/package.nix#L59-L78)?  The way this is written will produce very different results when cross-compiling vs. regularly-compiling (there will be no shell completion in the cross-compiled version without emulation enabled).
