From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3: propagate overrides of spliced pythons
Date: Fri, 13 Mar 2026 10:50:40 +0000
Message-ID: <498251.rc2930441990@nixpkgs.nixlore.dev>
In-Reply-To: <498251.rc2910855319@nixpkgs.nixlore.dev>
References: <498251@nixpkgs.nixlore.dev> <498251.rc2910855319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498251#discussion_r2930441990
X-GitHub-Login: doronbehar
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

@lheckemann I just realized that `packageOverrides` - an important `@inputs` argument should also be propagated to all of these Pythons, so I added it, along with a comment striving to thoroughly explain the situation. If you could give it one more round of review it'd be great.
