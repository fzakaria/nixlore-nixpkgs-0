From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] treewide: fix cargoTestFlags/cargoBuildFlags for structuredAttrs
Date: Sat, 31 Jan 2026 10:00:26 +0000
Message-ID: <484699.rc2749304632@nixpkgs.nixlore.dev>
In-Reply-To: <484699.rc2749284466@nixpkgs.nixlore.dev>
References: <484699@nixpkgs.nixlore.dev> <484699.rc2749284466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484699#discussion_r2749304632
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nickel/package.nix b/pkgs/by-name/ni/nickel/package.nix
> @@ -26,8 +26,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
> [...]
>  
>    cargoBuildFlags = [
> -    "-p nickel-lang-cli"
> -    "-p nickel-lang-lsp"
> +    "--package"
> +    "nickel-lang-cli"
> +    "--package"
> +    "nickel-lang-lsp"

There doesn't seem to be a standard across packages yet, but if anything I'd prefer the version without `=`, because it doesn't work in the case where `useNextest = true;`.
