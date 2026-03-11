From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3: propagate overrides of spliced pythons
Date: Wed, 11 Mar 2026 08:05:37 +0000
Message-ID: <498251.rc2916606218@nixpkgs.nixlore.dev>
In-Reply-To: <498251.rc2910855319@nixpkgs.nixlore.dev>
References: <498251@nixpkgs.nixlore.dev> <498251.rc2910855319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498251#discussion_r2916606218
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/cpython/default.nix b/pkgs/development/interpreters/python/cpython/default.nix
> @@ -165,21 +165,41 @@ let
>          );
>        }
>        // __splices;
> +      # When we override the interpreter we also need to override the spliced versions of the interpreter
> +      inputs' = lib.filterAttrs (

Given that this PR doesn't introduce any new breakage, and at least partially fixes the existing breakage, I think it's good.

Maybe opening a new issue would be better than a note, but I'm also not sure if anyone really has the problem I'm describing (I do struggle to think of a real use case for overriding python inputs where an overlay replacing the package for all of nixpkgs wouldn't be the more sensible approach).
