From: "dwoffinden" <dwoffinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.iso4217parse: fix updateScript and changelog URL
Date: Sun, 08 Nov 2026 20:17:32 +0000
Message-ID: <584729.rc4507648982@nixpkgs.nixlore.dev>
In-Reply-To: <584729.rc4506967074@nixpkgs.nixlore.dev>
References: <584729@nixpkgs.nixlore.dev> <584729.rc4506967074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584729#discussion_r4507648982
X-GitHub-Login: dwoffinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/iso4217parse/default.nix b/pkgs/development/python-modules/iso4217parse/default.nix
> @@ -37,12 +36,14 @@ buildPythonPackage (finalAttrs: {
> [...]
> +    extraArgs = [ "--version=branch" ];
> +  };
>  
>    meta = {
>      description = "Parse currencies (symbols and codes) from and to ISO4217";
>      homepage = "https://github.com/tammoippen/iso4217parse";
> -    changelog = "https://github.com/tammoippen/iso4217parse/releases/tag/${finalAttrs.version}";
> +    changelog = "https://github.com/tammoippen/iso4217parse/releases/tag/v${lib.head (lib.splitString "-" finalAttrs.version)}";

Yeah, not my favourite, but there is precedent: https://github.com/search?q=repo%3ANixOS%2Fnixpkgs+splitString+changelog&type=code

I mostly just wanted it to not break when this package gets auto-updated
