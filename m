From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nerdctl: 1.7.7 -> 2.2.0
Date: Wed, 12 Nov 2025 06:19:00 +0000
Message-ID: <459211.rc2517027492@nixpkgs.nixlore.dev>
In-Reply-To: <459211.rc2515969939@nixpkgs.nixlore.dev>
References: <459211@nixpkgs.nixlore.dev> <459211.rc2515969939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459211#discussion_r2517027492
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/nerdctl/package.nix b/pkgs/by-name/ne/nerdctl/package.nix
> @@ -53,23 +60,44 @@ buildGoModule rec {
> [...]
> +  versionCheckProgramArg = "--version";
> +  versionCheckKeepEnvironment = [ "HOME" ];
>    installCheckPhase = ''
>      runHook preInstallCheck
>      $out/bin/nerdctl --help
> -    $out/bin/nerdctl --version | grep "nerdctl version ${version}"
>      runHook postInstallCheck
>    '';

https://github.com/NixOS/nixpkgs/blob/1af9d0d88739a3e0b0e64add12adce320ba1163f/pkgs/by-name/ve/versionCheckHook/hook.sh#L63-L70
https://github.com/NixOS/nixpkgs/blob/1af9d0d88739a3e0b0e64add12adce320ba1163f/pkgs/by-name/ve/versionCheckHook/hook.sh#L17

The `versionCheckHook` seems only checks the version number and falls back to using `--version` only when `--help` does not print matched version number.
If we need to specifically test the exit code of `--help`, removing that check might not be suitable.

I'm still not sure about the exact logic, but I agree that simplifying the installCheckPhase. :+1: https://github.com/NixOS/nixpkgs/pull/459211/commits/5e22d3d09f62f179b8c99b515eca2b4dc9116969
