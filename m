From: "eleinah" <eleinah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] bitwig-studio-beta: init at 6.2 Beta 1
Date: Thu, 10 Dec 2026 21:37:23 +0000
Message-ID: <600436.rc4879620471@nixpkgs.nixlore.dev>
In-Reply-To: <600436.patch.e1c1204047e7@nixpkgs.nixlore.dev>
References: <600436@nixpkgs.nixlore.dev> <600436.patch.e1c1204047e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600436#discussion_r4879620471
X-GitHub-Login: eleinah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261210213723.JCudYbAwAZm1iGppbRoDCFUVJML72Iw0MYPMDWt8Kd4@z>

> diff --git a/pkgs/by-name/bi/bitwig-studio-beta/package.nix b/pkgs/by-name/bi/bitwig-studio-beta/package.nix
> @@ -0,0 +1,206 @@
> [...]
> +stdenv.mkDerivation (finalAttrs: {
> +  __structuredAttrs = true;
> +  pname = "bitwig-studio-beta";
> +  version = "6.2%20Beta%201";
> +
> +  src = fetchurl {
> +    name = "bitwig-studio-${finalAttrs.version}.deb";
> +    url = "https://www.bitwig.com/dl/Bitwig%20Studio/${finalAttrs.version}/installer_linux";

```suggestion
    url = "https://www.bitwig.com/dl/Bitwig%20Studio/${builtins.replaceStrings [ "-beta" ] [ "%20Beta%20" ] finalAttrs.version}/installer_linux";
```
