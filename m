From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] wrapPythonPrograms: support structuredAttrs, modify gi-docgen and freecell-solver to verify
Date: Wed, 28 Jan 2026 10:55:08 +0000
Message-ID: <471986.rc2736082355@nixpkgs.nixlore.dev>
In-Reply-To: <471986.rc2735495654@nixpkgs.nixlore.dev>
References: <471986@nixpkgs.nixlore.dev> <471986.rc2735495654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471986#discussion_r2736082355
X-GitHub-Login: SFrijters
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

To avoid shellcheck complaints like `SC2145 (error): Argument mixes string and array. Use * or separate argument.`

The current implementation of `wrapPythonProgramsIn` uses

```
local dir="$1"
local pythonPath="$2"
[...]
buildPythonPath "$pythonPath"
```

(and `buildPythonPath` uses `local pythonPath="$1"`), so it expects exactly one path argument and using `"$out" "''${pythonPath[@]}"` wouldn't work as-is. Not all call sites have something like `$out` already present, but for consistency I used the `*` variant everywhere.

A more involved change would be to change `wrapPythonProgramsIn` and `buildPythonPath` (maybe others?) to accept multiple path arguments, which is then more future-proof but is not necessary to fix the `__structuredAttrs` builds with the paths we have right now (which is why I didn't go in that direction - there were enough moving parts as-is).

The change looks fairly trivial to implement but I don't know if I'm missing something obvious.
