From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Delete duplicated code and make mkCoqDerivation a wrapper on top of mkRocqDerivation
Date: Fri, 03 Jul 2026 10:00:38 +0000
Message-ID: <537856.rc3519100517@nixpkgs.nixlore.dev>
In-Reply-To: <537856.rc3518712965@nixpkgs.nixlore.dev>
References: <537856@nixpkgs.nixlore.dev> <537856.rc3518712965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537856#discussion_r3519100517
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/coq-packages.nix b/pkgs/top-level/coq-packages.nix
> @@ -26,22 +26,31 @@ let
> [...]
>            fetchzip
>            fetchurl
>            ;
>        };
> -      mkCoqDerivation = lib.makeOverridable (callPackage ../build-support/coq { });
> +      mkRocqDerivation = lib.makeOverridable (callPackage ../build-support/rocq { });
> +      mkCoqDerivation =
> +        args:

This derivation seems to work, though. `coqPackages.coq-elpi` builds and I checked the derivation and it really depends on Dune 3.21.1.
