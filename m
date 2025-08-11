From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib/systems: Add IEEE longdouble format
Date: Mon, 11 Aug 2025 14:21:37 +0000
Message-ID: <432809.rc2266932648@nixpkgs.nixlore.dev>
In-Reply-To: <432809.rc2266869328@nixpkgs.nixlore.dev>
References: <432809@nixpkgs.nixlore.dev> <432809.rc2266869328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432809#discussion_r2266932648
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/parse.nix b/lib/systems/parse.nix
> @@ -926,6 +926,32 @@ rec {
>  
>    darwinArch = cpu: if cpu.name == "aarch64" then "arm64" else cpu.name;
>  
> +  IEEE_longdouble =

> Are these in a standard format or just what NumPy accepts? I think it would be better to split it out into the official name of the format (e.g. `binary64`) and perhaps an endianness field – but I also assume that the endianness always matches the endianness of the processor itself, so it can be dropped. The NumPy derivation can handle the mapping.

Thanks for the tip! I did that.
