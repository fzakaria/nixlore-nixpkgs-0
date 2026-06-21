From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gopher64: 1.0.17 -> 1.1.20
Date: Sun, 21 Jun 2026 13:29:18 +0000
Message-ID: <533592.rc3448489022@nixpkgs.nixlore.dev>
In-Reply-To: <533592.rc3448476155@nixpkgs.nixlore.dev>
References: <533592@nixpkgs.nixlore.dev> <533592.rc3448476155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533592#discussion_r3448489022
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/gopher64/package.nix b/pkgs/by-name/go/gopher64/package.nix
> @@ -1,100 +1,116 @@
> [...]
> +  sdl3-ttf,
> +
> +  # nativeInstallCheckInputs
> +  versionCheckHook,
>  }:
>  
> -rustPlatform.buildRustPackage (finalAttrs: {
> +rustPlatform.buildRustPackage.override { stdenv = clangStdenv; } (finalAttrs: {

Alright. We can leave it as clangStdenv, but still, use the stdenv = clangStdenv alias if possible.
