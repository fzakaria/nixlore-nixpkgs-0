From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages.iserv-proxy: fix on GHC 9.6
Date: Sun, 08 Feb 2026 11:24:14 +0000
Message-ID: <488080.rc2779156869@nixpkgs.nixlore.dev>
In-Reply-To: <488080.patch.3750bf46f315@nixpkgs.nixlore.dev>
References: <488080@nixpkgs.nixlore.dev> <488080.patch.3750bf46f315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488080#discussion_r2779156869
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.6.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.6.x.nix
> @@ -60,6 +59,10 @@ in
>    xhtml = null;
>    Win32 = null;
>  
> +  libiserv = doJailbreak super.libiserv; # ghci ==9.6.6

```suggestion
  libiserv = doJailbreak (markUnbroken (doDistribute super.libiserv)); # ghci ==9.6.6
```
