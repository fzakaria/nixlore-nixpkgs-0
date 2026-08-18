From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.shtab: 1.9.2 -> 1.11.0
Date: Tue, 18 Aug 2026 19:38:11 +0000
Message-ID: <553026.rc3807332666@nixpkgs.nixlore.dev>
In-Reply-To: <553026.patch.c6065371e239@nixpkgs.nixlore.dev>
References: <553026@nixpkgs.nixlore.dev> <553026.patch.c6065371e239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553026#discussion_r3807332666
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/shtab/default.nix b/pkgs/development/python-modules/shtab/default.nix
> @@ -1,41 +1,56 @@
> [...]
>    pythonImportsCheck = [ "shtab" ];
> 
> +  postInstall = lib.optionalString (stdenvNoCC.buildPlatform.canExecute stdenvNoCC.hostPlatform) ''
> +    for SUPPORTED_SHELL in "bash" "fish" "zsh"; do
> +      installShellCompletion \
> +        --cmd shtab \
> +        "--$SUPPORTED_SHELL" <("$out/bin/shtab" --print-own-completion "$SUPPORTED_SHELL")
> +    done

Why not keep it simple?
```suggestion
    installShellCompletion --cmd shtab \
        --bash <("$out/bin/shtab" --print-own-completion bash) \
        --fish <("$out/bin/shtab" --print-own-completion fish) \
        --zsh <("$out/bin/shtab" --print-own-completion zsh)
```
