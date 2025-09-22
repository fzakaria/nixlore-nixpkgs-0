From: "S0AndS0" <S0AndS0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs.formats.vimAtoms: init
Date: Mon, 22 Sep 2025 23:24:11 +0000
Message-ID: <442722.rc2370613725@nixpkgs.nixlore.dev>
In-Reply-To: <442722.rc2370396989@nixpkgs.nixlore.dev>
References: <442722@nixpkgs.nixlore.dev> <442722.rc2370396989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442722#discussion_r2370613725
X-GitHub-Login: S0AndS0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/pkgs-lib/tests/formats.nix b/pkgs/pkgs-lib/tests/formats.nix
> @@ -921,6 +921,46 @@ runBuildTests {
> [...]
>    };
>  
> +  vimAtoms = shouldPass rec {
> +    format = formats.vim { };
> +    input = {
> +      attrs.foo = "woot";
> +      false = false;
> +      float = 3.141001; # # TODO: retest on smaller floats, ex `3.14`

Can, will, (and has) do!

For some reason, likely due to a flake update on my end, tests don't seem to run anymore via `nix build --impure --reference-lock-file flake.lock ./pkgs/pkgs-lib/tests#formats.vim` maybe I gotta rebase _soon_

Regardless, I seem to remember `builtins.toJSON` padding zeros on the end of floats, but now cannot replicate it :shrug: ...  so maybe this'll come back to haunt future me x-)
