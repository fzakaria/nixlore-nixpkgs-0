From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cxxopts: fix broken pkgconfig dependency on icu-cu
Date: Tue, 07 Oct 2025 09:16:07 +0000
Message-ID: <449312.rc2409962803@nixpkgs.nixlore.dev>
In-Reply-To: <449312.patch.313196be92f7@nixpkgs.nixlore.dev>
References: <449312@nixpkgs.nixlore.dev> <449312.patch.313196be92f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449312#discussion_r2409962803
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cx/cxxopts/package.nix b/pkgs/by-name/cx/cxxopts/package.nix
> @@ -34,14 +43,30 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +      --replace-fail '$'{prefix}/@CMAKE_INSTALL_INCLUDEDIR@ @CMAKE_INSTALL_FULL_INCLUDEDIR@
>    '';
>  
> +  patches = [
> +    (fetchpatch2 {
> +      url = "https://github.com/jarro2783/cxxopts/pull/468/commits/e98c73d665915b292a0592bf34fcbe8522035bc1.patch";
> +      name = "fix 'icu-cu' -> 'icu-uc' typo in cmake files";
> +      hash = "sha256-YV5CR/BCCEa3FcBnChd8QoMtrFvaJS75ddMc+X19eok=";

The url should not include the pull request.

Could you also change the `name` to be more like a file name?


Example:

```suggestion
      url = "https://github.com/jarro2783/cxxopts/commit/e98c73d665915b292a0592bf34fcbe8522035bc1.patch?full_index=1";
      name = "fix-icu-uc-typo-in-pkgconfig.patch";
      hash = "";
```
