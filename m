From: "bew" <bew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rofi: move to by-name, cleanup
Date: Sun, 14 Sep 2025 07:48:21 +0000
Message-ID: <442832.rc2347174501@nixpkgs.nixlore.dev>
In-Reply-To: <442832.patch.d0453647d4f2@nixpkgs.nixlore.dev>
References: <442832@nixpkgs.nixlore.dev> <442832.patch.d0453647d4f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442832#discussion_r2347174501
X-GitHub-Login: bew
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

It looks like you also need to set `doInstallCheck = true;` for this to run (they are skipped by default)

ref: https://nixos.org/manual/nixpkgs/stable/#variables-controlling-the-installcheck-phase
