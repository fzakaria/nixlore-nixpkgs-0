From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Delete duplicated code and make mkCoqDerivation a wrapper on top of mkRocqDerivation
Date: Mon, 06 Jul 2026 11:01:17 +0000
Message-ID: <537856.rc3528318654@nixpkgs.nixlore.dev>
In-Reply-To: <537856.rc3518712965@nixpkgs.nixlore.dev>
References: <537856@nixpkgs.nixlore.dev> <537856.rc3518712965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537856#discussion_r3528318654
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

Yes, you are right, although sometimes it is hard to be sure that there isn't any magic in Nixpkgs which acts at a distance on what you do. Anyway, now I know why this `nix build` command succeeds. It is because the line you quoted above does not exist on `master`. Instead, the `mkCoqDerivation` is first applied to arguments, and then `overrrideAttrs` is called on its result.

Given that the problem caused by this change does not seem to exist in practice in the current nixpkgs codebase, and given that there is anyway an easy solution to it which is to use `mkRocqDerivation` instead, I don't think that this inconvenience should discourage us from merging this important cleanup.
