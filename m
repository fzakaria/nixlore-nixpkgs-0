From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages.mighttpd2: unbreak and adopt
Date: Tue, 12 Aug 2025 08:48:21 +0000
Message-ID: <432949.rc2269153426@nixpkgs.nixlore.dev>
In-Reply-To: <432949.patch.03892f8a9c35@nixpkgs.nixlore.dev>
References: <432949@nixpkgs.nixlore.dev> <432949.patch.03892f8a9c35@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432949#discussion_r2269153426
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
> @@ -1746,6 +1746,31 @@ builtins.intersectAttrs super {
> [...]
> +      chmod +x test/cgi-bin/*
> +      patchShebangs test/cgi-bin
> +    '';
> +  }) super.wai-app-file-cgi;
> +
> +  # All flags are off by default
> +  mighttpd2 = lib.pipe super.mighttpd2 [
> +    # Library shouldn't increase closure size of resulting demon and utility executables

```suggestion
    # Library shouldn't increase closure size of resulting daemon and utility executables
```
