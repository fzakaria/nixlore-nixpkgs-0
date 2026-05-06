From: "jackrosenberg" <jackrosenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] typeshare: add nix-update-script
Date: Wed, 06 May 2026 18:37:40 +0000
Message-ID: <513124.rc3196670216@nixpkgs.nixlore.dev>
In-Reply-To: <513124.patch.e206eef5b626@nixpkgs.nixlore.dev>
References: <513124@nixpkgs.nixlore.dev> <513124.patch.e206eef5b626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513124#discussion_r3196670216
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ty/typeshare/package.nix b/pkgs/by-name/ty/typeshare/package.nix
> @@ -30,6 +32,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
>        --zsh <($out/bin/typeshare completions zsh)
>    '';
> 
> +  doInstallCheck = true;
> +  nativeInstallCheckInputs = [ versionCheckHook ];
> +  versionCheckProgramArg = "--version";

```suggestion
```
can be removed, since it is the default :) ([docs](https://nixos.org/manual/nixpkgs/unstable/#versioncheckhook))
