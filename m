From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] quarto: fix #256074
Date: Sun, 26 Jul 2026 16:02:02 +0000
Message-ID: <521713.rc3652876207@nixpkgs.nixlore.dev>
In-Reply-To: <521713.patch.46dfe7037635@nixpkgs.nixlore.dev>
References: <521713@nixpkgs.nixlore.dev> <521713.patch.46dfe7037635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521713#discussion_r3652876207
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qu/quarto/package.nix b/pkgs/by-name/qu/quarto/package.nix
> @@ -74,7 +74,14 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>  
> -    rm -r bin/tools
> +    rm -r bin/tools/*
> +
> +    mkdir bin/tools/aarch64
> +    mkdir bin/tools/x86_64
> +
> +    ln -s ${lib.makeBinPath [ pandoc ]}/pandoc bin/tools/x86_64/pandoc

```suggestion
    ln -s ${lib.getExe pandoc} bin/tools/x86_64/pandoc
```
This would be the better approach
