From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ghc: add loongarch64-linux support
Date: Wed, 26 Aug 2026 19:29:07 +0000
Message-ID: <556678.rc3866053399@nixpkgs.nixlore.dev>
In-Reply-To: <556678.patch.6c974ba260e5@nixpkgs.nixlore.dev>
References: <556678@nixpkgs.nixlore.dev> <556678.patch.6c974ba260e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556678#discussion_r3866053399
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/common-hadrian.nix b/pkgs/development/compilers/ghc/common-hadrian.nix
> @@ -353,6 +353,22 @@
> [...]
>            ]
>  
> +      # Enable GHCi on LoongArch64 (not in upstream's hardcoded platform list)
> +      ++ lib.optionals stdenv.targetPlatform.isLoongArch64 [
> +        (
> +          if lib.versionOlder version "9.6" then
> +            null
> +          else if lib.versionOlder version "9.10" then

No need for that branch, everything older than 9.6 will not be built with hadrian, but make.

```suggestion
          if lib.versionOlder version "9.10" then
```
