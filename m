From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] patchutils: enable structuredAttrs, use finalAttrs
Date: Fri, 14 Aug 2026 21:00:38 +0000
Message-ID: <552678.rc3787133495@nixpkgs.nixlore.dev>
In-Reply-To: <552678.rc3786920973@nixpkgs.nixlore.dev>
References: <552678@nixpkgs.nixlore.dev> <552678.rc3786920973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552678#discussion_r3787133495
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/patchutils/generic.nix b/pkgs/tools/text/patchutils/generic.nix
> @@ -10,12 +10,12 @@
> [...]
> +stdenv.mkDerivation (finalAttrs: {
>    pname = "patchutils";
>    inherit version patches;
>  
>    src = fetchurl {
> -    url = "https://cyberelk.net/tim/data/patchutils/stable/${pname}-${version}.tar.xz";
> +    url = "https://cyberelk.net/tim/data/patchutils/stable/patchutils-${finalAttrs.version}.tar.xz";
>      inherit sha256;

Since `sha256` is inherited directly from the package arguments I'd rather not change that in this case.
