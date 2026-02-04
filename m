From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Add millennium package
Date: Wed, 04 Feb 2026 21:18:05 +0000
Message-ID: <487045.rc2766015811@nixpkgs.nixlore.dev>
In-Reply-To: <487045.r3753353633@nixpkgs.nixlore.dev>
References: <487045@nixpkgs.nixlore.dev> <487045.r3753353633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487045#discussion_r2766015811
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/steam.nix b/nixos/modules/programs/steam.nix
> @@ -66,25 +70,74 @@ in
> [...]
>                    with config.hardware.graphics;
> -                  if pkgs.stdenv.hostPlatform.is64bit then
> +                  if libPkgs.stdenv.hostPlatform.is64bit then
>                      [ package ] ++ extraPackages
>                    else
>                      [ package32 ] ++ extraPackages32;
> +                millenniumLibs = lib.optionals cfg.millennium.enable [
> +                  pkgs.millennium

The variable is renamed from 'pkgs' to 'libPkgs' for clarity, but the millennium package reference on line 90 still uses the outer 'pkgs' scope rather than 'libPkgs'. This is inconsistent - if pkgs.millennium contains both 32-bit and 64-bit libraries (as seen in package.nix), it should work, but for clarity and consistency with the pattern used for openssl on line 91, consider whether this should be libPkgs.millennium or documenting why pkgs is used here.
```suggestion
                  libPkgs.millennium
```
