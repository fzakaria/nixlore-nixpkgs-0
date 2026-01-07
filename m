From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] wrapPythonPrograms: support structuredAttrs, modify gi-docgen and freecell-solver to verify
Date: Wed, 07 Jan 2026 19:39:16 +0000
Message-ID: <471986.rc2669837046@nixpkgs.nixlore.dev>
In-Reply-To: <471986.patch.4edffc2e4687@nixpkgs.nixlore.dev>
References: <471986@nixpkgs.nixlore.dev> <471986.patch.4edffc2e4687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471986#discussion_r2669837046
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/freecell-solver/package.nix b/pkgs/by-name/fr/freecell-solver/package.nix
> @@ -74,10 +75,29 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +    # This is a module and should not be wrapped, or it causes import errors
> +    # on the scripts that are actually executable
> +    chmod a-x $out/bin/fc_solve_find_index_s2ints.py
> +  '';
> +
>    postFixup = ''
> -    wrapPythonProgramsIn "$out/bin" "$out $pythonPath"
> +    wrapPythonProgramsIn "$out/bin" "$out ''${pythonPath[*]}"

We seem to have many cases that use `wrapPythonProgramsIn ... $pythonPath`. Shouldn't we just do all of them in a treewide?

Edit: Right, you wrote that in the PR description as well ;)
