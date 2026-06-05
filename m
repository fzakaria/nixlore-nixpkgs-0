From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hyfetch: 2.0.5 -> 2.1.0
Date: Fri, 05 Jun 2026 23:33:24 +0000
Message-ID: <528619.rc3365909722@nixpkgs.nixlore.dev>
In-Reply-To: <528619.patch.052f82e8116b@nixpkgs.nixlore.dev>
References: <528619@nixpkgs.nixlore.dev> <528619.patch.052f82e8116b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528619#discussion_r3365909722
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hy/hyfetch/package.nix b/pkgs/by-name/hy/hyfetch/package.nix
> @@ -59,7 +59,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
> [...]
>    doInstallCheck = true;
>  
> -  passthru.updateScript = nix-update-script { };
> +  passthru.updateScript = nix-update-script {
> +    extraArgs = [
> +      "--version-regex"
> +      "^([0-9.]+)$"
> +    ];

nit:

```suggestion
    extraArgs = [ "--version-regex=^(\\d+\\.\\d+\\.\\d+)$" ];
```
