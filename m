From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/34] treewide: move NIX_LDFLAGS into env for structuredAttrs (a-k)
Date: Tue, 03 Feb 2026 00:10:40 +0000
Message-ID: <485489.rc2756539613@nixpkgs.nixlore.dev>
In-Reply-To: <485489.patch.6d05fc33db1f@nixpkgs.nixlore.dev>
References: <485489@nixpkgs.nixlore.dev> <485489.patch.6d05fc33db1f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485489#discussion_r2756539613
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ec/ecwolf/package.nix b/pkgs/by-name/ec/ecwolf/package.nix
> @@ -44,7 +44,9 @@ stdenv.mkDerivation (finalAttrs: {
>      gtk3
>    ];
>  
> -  NIX_LDFLAGS = lib.optionalString stdenv.hostPlatform.isDarwin "-framework AppKit";
> +  env = lib.optionalAttrs stdenv.hostPlatform.isDarwin {
> +    NIX_LDFLAGS = "-framework AppKit";

```suggestion
    NIX_LDFLAGS = toString [
      "-framework"
      "AppKit"
    ];
```
