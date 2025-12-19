From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] input-remapper: decouple routine install checks from upstream checks and use `versionCheckHook`
Date: Fri, 19 Dec 2025 16:44:16 +0000
Message-ID: <471966.rc2635684043@nixpkgs.nixlore.dev>
In-Reply-To: <471966.patch.7a140832e209@nixpkgs.nixlore.dev>
References: <471966@nixpkgs.nixlore.dev> <471966.patch.7a140832e209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471966#discussion_r2635684043
X-GitHub-Login: LunNova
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

I shouldn't have named that `withDoCheck` 😅
