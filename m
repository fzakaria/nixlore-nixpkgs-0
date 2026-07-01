From: "zimward" <zimward@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] run0-sudo-shim: 1.3.1 -> 1.4.2
Date: Wed, 01 Jul 2026 06:22:20 +0000
Message-ID: <537139.c4850861466@nixpkgs.nixlore.dev>
In-Reply-To: <537139@nixpkgs.nixlore.dev>
References: <537139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537139#issuecomment-4850861466
X-GitHub-Login: zimward
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I wonder if [`versionCheckHook`](https://nixos.org/manual/nixpkgs/unstable/#versioncheckhook) makes sense to catch my forgetfulness when bumping version field in cargo toml...
> patch
> 
> ```diff
> diff --git a/pkgs/by-name/ru/run0-sudo-shim/package.nix b/pkgs/by-name/ru/run0-sudo-shim/package.nix
> index 5e0bcc11de8e..6f3714a52816 100644
> --- a/pkgs/by-name/ru/run0-sudo-shim/package.nix
> +++ b/pkgs/by-name/ru/run0-sudo-shim/package.nix
> @@ -6,6 +6,7 @@
>    coreutils,
>    polkit-stdin-agent,
>    installShellFiles,
> +  versionCheckHook,
>  }:
>  rustPlatform.buildRustPackage (finalAttrs: {
>    pname = "run0-sudo-shim";
> @@ -26,6 +27,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
>      installShellFiles
>    ];
>  
> +  nativeInstallCheckInputs = [
> +    versionCheckHook
> +  ];
> +
> +  doInstallCheck = true;
> +
>    env = {
>      POLKIT_STDIN_AGENT = lib.getExe polkit-stdin-agent;
>      TRUE = lib.getExe' coreutils "true";
> ```

possibly. though it makes even more sense in your CI checks
