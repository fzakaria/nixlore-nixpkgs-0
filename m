From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.text-icu: disable homebrew flag
Date: Sun, 16 Nov 2025 18:49:11 +0000
Message-ID: <462106.rc2532154960@nixpkgs.nixlore.dev>
In-Reply-To: <462106.patch.9d8a1fff7dc2@nixpkgs.nixlore.dev>
References: <462106@nixpkgs.nixlore.dev> <462106.patch.9d8a1fff7dc2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462106#discussion_r2532154960
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-darwin.nix b/pkgs/development/haskell-modules/configuration-darwin.nix
> @@ -391,6 +391,10 @@ self: super:
>        '';
>      }) super.rio;
>  
> +    # Don't use homebrew icu on macOS
> +    # https://github.com/NixOS/nixpkgs/issues/462046
> +    text-icu = appendConfigureFlags [ "-f-homebrew" ] super.text-icu;

Sorry, forgot to say, this is a little more robust.

```suggestion
    text-icu = disableCabalFlag "homebrew" super.text-icu;
```
