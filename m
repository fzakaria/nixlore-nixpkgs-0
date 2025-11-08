From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prs: fix sandbox build on darwin, modernize
Date: Sat, 08 Nov 2025 04:06:29 +0000
Message-ID: <456387.rc2506153216@nixpkgs.nixlore.dev>
In-Reply-To: <456387.rc2506081821@nixpkgs.nixlore.dev>
References: <456387@nixpkgs.nixlore.dev> <456387.rc2506081821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456387#discussion_r2506153216
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/prs/package.nix b/pkgs/by-name/pr/prs/package.nix
> @@ -54,15 +56,23 @@ rustPlatform.buildRustPackage rec {
> [...]
>  
> +  nativeInstallCheckInputs = [
> +    versionCheckHook
> +  ];
> +  doInstallCheck = true;
> +  versionCheckProgramArg = "--version";
> +
> +  passthru.updateScript = nix-update-script { };

https://github.com/NixOS/nixpkgs/pull/430817#issuecomment-3150376210

I added support for updating this package using the `maintainers/scripts/update.nix` locally.
I did this to keep things consistent, instead of directly running `nix-update`.
