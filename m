From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages: name the cross compiler by path
Date: Mon, 02 Nov 2026 12:00:02 +0000
Message-ID: <565246.rc4442108941@nixpkgs.nixlore.dev>
In-Reply-To: <565246.patch.144846fbf893@nixpkgs.nixlore.dev>
References: <565246@nixpkgs.nixlore.dev> <565246.patch.144846fbf893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565246#discussion_r4442108941
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
> @@ -341,8 +341,8 @@ let
>    '';
>  
>    crossCabalFlags = [
> -    "--with-ghc=${ghcCommand}"
> -    "--with-ghc-pkg=${ghc.targetPrefix}ghc-pkg"
> +    "--with-ghc=${ghc}/bin/${ghcCommand}"
> +    "--with-ghc-pkg=${ghc}/bin/${ghc.targetPrefix}ghc-pkg"

```suggestion
    "--with-ghc-pkg=${lib.getExe' ghc "${ghc.targetPrefix}ghc-pkg"}"
```
