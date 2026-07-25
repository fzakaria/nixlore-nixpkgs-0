From: "LuckShiba" <LuckShiba@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dms-greeter: init at 1.6.0
Date: Sat, 25 Jul 2026 05:07:40 +0000
Message-ID: <545231.rc3649494408@nixpkgs.nixlore.dev>
In-Reply-To: <545231.patch.bef1d9e91834@nixpkgs.nixlore.dev>
References: <545231@nixpkgs.nixlore.dev> <545231.patch.bef1d9e91834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545231#discussion_r3649494408
X-GitHub-Login: LuckShiba
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dm/dms-greeter/package.nix b/pkgs/by-name/dm/dms-greeter/package.nix
> @@ -0,0 +1,84 @@
> [...]
> +  postInstall = lib.optionalString (stdenvNoCC.buildPlatform.canExecute stdenvNoCC.hostPlatform) ''
> +    installShellCompletion --cmd dms-greeter \
> +      --bash <($out/bin/dms-greeter completion bash) \
> +      --fish <($out/bin/dms-greeter completion fish) \
> +      --zsh <($out/bin/dms-greeter completion zsh)
> +  '';
> +
> +  passthru.updateScript = ./update.sh;

I'm pretty sure we can just use `nix-update-script` here instead.
