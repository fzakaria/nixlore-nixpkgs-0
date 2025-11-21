From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] happy: fix for justStaticExecutables
Date: Fri, 21 Nov 2025 09:11:26 +0000
Message-ID: <463608.rc2549044812@nixpkgs.nixlore.dev>
In-Reply-To: <463608.patch.9eff836f3254@nixpkgs.nixlore.dev>
References: <463608@nixpkgs.nixlore.dev> <463608.patch.9eff836f3254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463608#discussion_r2549044812
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-darwin.nix b/pkgs/development/haskell-modules/configuration-darwin.nix
> @@ -377,6 +377,13 @@ self: super:
>          ${old.postInstall or ""}
>        '';
>      }) super.cabal2nix-unstable;
> +    happy = overrideCabal (old: {
> +      postInstall = ''
> +        remove-references-to -t ${self.happy-lib} "''${!outputBin}/bin/happy"

This makes it more explicit that the reference to the data output needs to be retained and is robust against any bin output added at a later date.

```suggestion
        remove-references-to -t ${lib.getLib self.happy-lib} "''${!outputBin}/bin/happy"
```
