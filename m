From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coqPackages: add coqWithPackages/coqWithPackages' functions
Date: Sat, 20 Sep 2025 16:15:04 +0000
Message-ID: <444257.rc2365699970@nixpkgs.nixlore.dev>
In-Reply-To: <444257.patch.a776193f6bc7@nixpkgs.nixlore.dev>
References: <444257@nixpkgs.nixlore.dev> <444257.patch.a776193f6bc7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444257#discussion_r2365699970
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/coq-packages.nix b/pkgs/top-level/coq-packages.nix
> @@ -42,6 +47,13 @@ let
> [...]
>        mkCoqDerivation = lib.makeOverridable (callPackage ../build-support/coq { });
>  
> +      coq = coq.overrideAttrs (oldAttrs: {
> +        passthru = (oldAttrs.passthru or { }) // {
> +          pkgs = coqPackages;
> +          inherit withPackages withPackages';
> +        };
> +      });

Is there a reason why you can't put it in the coq default.nix?
