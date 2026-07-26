From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellModules.darcs: drop unused fgl
Date: Sun, 26 Jul 2026 08:51:03 +0000
Message-ID: <543351.rc3652130562@nixpkgs.nixlore.dev>
In-Reply-To: <543351.patch.a8a9d12bac0d@nixpkgs.nixlore.dev>
References: <543351@nixpkgs.nixlore.dev> <543351.patch.a8a9d12bac0d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543351#discussion_r3652130562
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -2042,14 +2042,26 @@ with haskellLib;
> [...]
> -    # GHC 9.10 patch plus lifted constraints for hashable
> -    # https://hub.darcs.net/darcs/darcs-reviewed/patch/32646b190e019de21a103e950c4eccdd66f7eadc
> -    ./patches/darcs-stackage-lts-23.patch
> -  ] super.darcs;
> +  darcs = lib.pipe (super.darcs.override { fgl = null; }) [
> +    (overrideCabal (drv: {
> +      # fgl isn’t used; removing it avoids Template Haskell & its
> +      # cross-compilation failures.

As I mentioned earlier, I don't think this is necessarily TH specific.

```suggestion
      # fgl isn’t used; removing it avoids cross-compilation failures.
```
