From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rofi: move to by-name, cleanup
Date: Sun, 14 Sep 2025 09:04:57 +0000
Message-ID: <442832.rc2347205538@nixpkgs.nixlore.dev>
In-Reply-To: <442832.rc2347174501@nixpkgs.nixlore.dev>
References: <442832@nixpkgs.nixlore.dev> <442832.rc2347174501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442832#discussion_r2347205538
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ro/rofi-unwrapped/package.nix b/pkgs/by-name/ro/rofi-unwrapped/package.nix
> @@ -91,22 +94,29 @@ stdenv.mkDerivation rec {
> [...]
>  
>    doCheck = false;
>  
> -  meta = with lib; {
> +  nativeInstallCheckInputs = [
> +    versionCheckHook
> +  ];
> +  versionCheckProgramArg = "--version";

True, and I know it! Completely forgot this time... good catch!
