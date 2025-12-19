From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] input-remapper: decouple routine install checks from upstream checks and use `versionCheckHook`
Date: Fri, 19 Dec 2025 19:28:38 +0000
Message-ID: <471966.rc2636066446@nixpkgs.nixlore.dev>
In-Reply-To: <471966.rc2635684043@nixpkgs.nixlore.dev>
References: <471966@nixpkgs.nixlore.dev> <471966.rc2635684043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471966#discussion_r2636066446
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/input-remapper/default.nix b/pkgs/tools/inputmethods/input-remapper/default.nix
> @@ -81,9 +81,14 @@ in
> [...]
>  
> -  doCheck = withDoCheck;
> +  # buildPythonApplication maps nativeCheckInputs to nativeInstallCheckInputs.
> +  nativeCheckInputs = [
> +    udevCheckHook
> +    versionCheckHook
> +  ]
> +  ++ lib.optionals withDoCheck [ psutil ];

Anyway. Maybe we just merge this. If there is a need of renaming, we could do it in another PR.
