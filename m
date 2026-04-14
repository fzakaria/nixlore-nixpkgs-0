From: "squat" <squat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.fli: init at 0.8.4
Date: Tue, 14 Apr 2026 10:20:25 +0000
Message-ID: <509495.rc3078749680@nixpkgs.nixlore.dev>
In-Reply-To: <509495.rc3077718528@nixpkgs.nixlore.dev>
References: <509495@nixpkgs.nixlore.dev> <509495.rc3077718528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509495#discussion_r3078749680
X-GitHub-Login: squat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fli/default.nix b/pkgs/development/python-modules/fli/default.nix
> @@ -0,0 +1,76 @@
> [...]
> +  ];
> +
> +  postInstall = ''
> +    installShellCompletion --cmd fli \
> +      --bash <($out/bin/fli --show-completion bash) \
> +      --fish <($out/bin/fli --show-completion fish) \
> +      --zsh <($out/bin/fli --show-completion zsh)
> +  '';

:+1:  added pythestCheckHook, needed to disable a few and documented why. unfortunately, versionCheckHook doesn't work because the CLI doesn't expose a `version` command or `--version` flag
