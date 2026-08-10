From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] taws: init at 1.2.1
Date: Mon, 10 Aug 2026 19:01:17 +0000
Message-ID: <538434.rc3752509133@nixpkgs.nixlore.dev>
In-Reply-To: <538434.rc3647787152@nixpkgs.nixlore.dev>
References: <538434@nixpkgs.nixlore.dev> <538434.rc3647787152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538434#discussion_r3752509133
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/taws/package.nix b/pkgs/by-name/ta/taws/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +  nativeInstallCheckInputs = [ versionCheckHook ];
> +
> +  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
> +    installShellCompletion --cmd taws \
> +      --bash <($out/bin/taws completion bash) \
> +      --fish <($out/bin/taws completion fish) \
> +      --zsh <($out/bin/taws completion zsh)
> +  '';

i agree, but as an aside this is so verbose. we need a better way to do this across nixpkgs lol
