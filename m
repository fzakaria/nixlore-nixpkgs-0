From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] treewide: move NIX_LDFLAGS into env for structuredAttrs (t-z)
Date: Sat, 07 Feb 2026 01:03:43 +0000
Message-ID: <486082.rc2776602928@nixpkgs.nixlore.dev>
In-Reply-To: <486082.patch.bec1542e49e8@nixpkgs.nixlore.dev>
References: <486082@nixpkgs.nixlore.dev> <486082.patch.bec1542e49e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486082#discussion_r2776602928
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/watchexec/package.nix b/pkgs/by-name/wa/watchexec/package.nix
> @@ -22,7 +22,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
>  
>    nativeBuildInputs = [ installShellFiles ];
>  
> -  NIX_LDFLAGS = lib.optionalString stdenv.hostPlatform.isDarwin "-framework AppKit";
> +  env = lib.optionalAttrs stdenv.hostPlatform.isDarwin {
> +    NIX_LDFLAGS = "-framework AppKit";

Nit:
```suggestion
    NIX_LDFLAGS = toString [
      "-framework"
      "AppKit"
    ];
```
