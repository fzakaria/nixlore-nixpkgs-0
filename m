From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3: propagate overrides of spliced pythons
Date: Tue, 10 Mar 2026 10:41:50 +0000
Message-ID: <498251.rc2910855319@nixpkgs.nixlore.dev>
In-Reply-To: <498251.patch.20a0e1b210e3@nixpkgs.nixlore.dev>
References: <498251@nixpkgs.nixlore.dev> <498251.patch.20a0e1b210e3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498251#discussion_r2910855319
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

If I understand correctly, this would still have the surprising override-dropping behaviour if inputs to the python package are overridden, e.g. `python.override { sqlite = sqlite-interactive; }`?
