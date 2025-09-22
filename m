From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coqPackages: add coqWithPackages/coqWithPackages' functions
Date: Mon, 22 Sep 2025 21:33:04 +0000
Message-ID: <444257.rc2370354787@nixpkgs.nixlore.dev>
In-Reply-To: <444257.rc2367237724@nixpkgs.nixlore.dev>
References: <444257@nixpkgs.nixlore.dev> <444257.rc2367237724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444257#discussion_r2370354787
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/coq/with-packages.nix b/pkgs/applications/science/logic/coq/with-packages.nix
> @@ -0,0 +1,64 @@
> [...]
> +
> +  # Include stdlib by default unless it's already in the packages list
> +  allPackages =
> +    let
> +      hasStdlib = builtins.elem stdlib packages;
> +      stdlibToAdd = if (stdlib != null && !hasStdlib) then [ stdlib ] else [ ];
> +    in
> +    packages ++ stdlibToAdd;

Thanks for the review! Adding `stdlib` by default was motivated by the command I mentioned for starting an environment with `bignums`. When I run it without `stdlib`, I get this:
```
> nix run --impure --expr "with import ./. {}; coq.withPackages (ps: [ps.bignums])"                                                                                                                                                                                                                                                                                                    2 ↵
Welcome to Rocq 9.0.0

1Rocq < Require Import Bignums.BigN.BigN.
Toplevel input, characters 0-33:
> Require Import Bignums.BigN.BigN.
> ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
Error: Cannot load Stdlib.micromega.Lia: no physical path bound to
Stdlib.micromega
```
This lead me to believe `stdlib` is necessary in general. Is there some other way to make this command work out of the box? Maybe certain packages implicitly depend on `stdlib` and need to bring it in?
