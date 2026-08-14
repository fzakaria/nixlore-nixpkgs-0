From: "SandaruKasa" <SandaruKasa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] unzip: enable strictDeps, enable structuredAttrs, modernize
Date: Fri, 14 Aug 2026 20:39:01 +0000
Message-ID: <551972.rc3787022194@nixpkgs.nixlore.dev>
In-Reply-To: <551972.patch.2c7adec0cdd9@nixpkgs.nixlore.dev>
References: <551972@nixpkgs.nixlore.dev> <551972.patch.2c7adec0cdd9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551972#discussion_r3787022194
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/un/unzip/package.nix b/pkgs/by-name/un/unzip/package.nix
> @@ -7,12 +7,14 @@
> [...]
>    version = "6.0";
>  
>    src = fetchurl {
> -    url = "mirror://sourceforge/infozip/unzip${lib.replaceStrings [ "." ] [ "" ] version}.tar.gz";
> +    url = "mirror://sourceforge/infozip/unzip${
> +      lib.replaceStrings [ "." ] [ "" ] finalAttrs.version
> +    }.tar.gz";
>      sha256 = "0dxx11knh3nk95p2gg2ak777dd11pr7jx5das2g49l262scrcv83";

```suggestion
    hash = "...";
```
