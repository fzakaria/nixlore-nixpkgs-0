From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.proto3-suite: fix build
Date: Tue, 04 Nov 2025 09:37:28 +0000
Message-ID: <458271.rc2489531433@nixpkgs.nixlore.dev>
In-Reply-To: <458271.patch.02b355acd2a8@nixpkgs.nixlore.dev>
References: <458271@nixpkgs.nixlore.dev> <458271.patch.02b355acd2a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458271#discussion_r2489531433
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -2979,9 +2979,18 @@ with haskellLib;
> [...]
>    # 2024-07-27: building test component requires non-trivial custom build steps
>    # https://github.com/awakesecurity/proto3-suite/blob/bec9d40e2767143deed5b2d451197191f1d8c7d5/nix/overlays/haskell-packages.nix#L311
> +  # Hackage release trails a good deal behind master
>    proto3-suite = lib.pipe super.proto3-suite [
> -    dontCheck # Hackage release trails a good deal behind master
> +    dontCheck
>      doJailbreak
> +    (overrideSrc {

```suggestion
    (overrideSrc {
      version = "0.9.0-unstable-2025-04-10";
```

?
