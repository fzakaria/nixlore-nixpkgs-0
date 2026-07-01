From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] tree-sitter: make tree-sitter-grammars an overridable scope
Date: Wed, 01 Jul 2026 14:14:03 +0000
Message-ID: <537058.rc3506629623@nixpkgs.nixlore.dev>
In-Reply-To: <537058.rc3506163952@nixpkgs.nixlore.dev>
References: <537058@nixpkgs.nixlore.dev> <537058.rc3506163952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537058#discussion_r3506629623
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/he/helix/package.nix b/pkgs/by-name/he/helix/package.nix
> @@ -82,7 +78,7 @@ let
>      lib.concatMapAttrsStringSep "\n" (_: grammar: ''
>        install -D ${grammar}/parser $out/${grammar.language}.so
>        ${lib.getExe removeReferencesTo} -t ${grammar} $out/${grammar.language}.so
> -    '') (lib.filterAttrs (_: lib.isDerivation) tree-sitter-grammars)

Yeah, turns out it wasn't needed even before this PR. The name filter above it only checks `drvName`, so anything that isn't a `tree-sitter-<locked-name>` key is already gone before `isDerivation` would matter, and everything that survives is guaranteed a derivation from `builtGrammars`.

I tried swapping it for the new `.derivations` view to make that explicit, but it breaks. `.derivations` forces every grammar in the scope, including ones helix doesn't lock, and `lockedVersionsOverlay`'s `lockedGrammars.${name}` lookup only has entries for the locked ones. So the name-only filter isn't just tidier, it's what keeps unlocked grammars from being touched at all.

Could refactor it to use `.derivations` later if the overlay work is adjusted.
