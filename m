From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coqPackages: add coqWithPackages/coqWithPackages' functions
Date: Wed, 24 Sep 2025 23:20:04 +0000
Message-ID: <444257.rc2377277596@nixpkgs.nixlore.dev>
In-Reply-To: <444257.rc2365699970@nixpkgs.nixlore.dev>
References: <444257@nixpkgs.nixlore.dev> <444257.rc2365699970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444257#discussion_r2377277596
X-GitHub-Login: thomasjm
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

Okay, on reflection I think I'd favor just landing this as-is rather than getting into a larger refactor. I think the  method of sticking `withPackages` on in `coq-packages.nix` fits best with the existing design. What do you think @RossSmyth ?
