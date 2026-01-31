From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] treewide: fix cargoTestFlags/cargoBuildFlags for structuredAttrs
Date: Sat, 31 Jan 2026 09:50:36 +0000
Message-ID: <484699.rc2749284466@nixpkgs.nixlore.dev>
In-Reply-To: <484699.patch.9d581f3e5510@nixpkgs.nixlore.dev>
References: <484699@nixpkgs.nixlore.dev> <484699.patch.9d581f3e5510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484699#discussion_r2749284466
X-GitHub-Login: gepbird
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

This already creates a rebuild, personally I found the below a little more readable, what do you think?
Is it worth applied this in other places where it costs a rebuild, preferably in a new PR?
```suggestion
    "--package=nickel-lang-cli"
    "--package=nickel-lang-lsp"
```
