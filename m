From: "aciceri" <aciceri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] tree-sitter: make tree-sitter-grammars an overridable scope
Date: Wed, 01 Jul 2026 13:11:00 +0000
Message-ID: <537058.rc3506163952@nixpkgs.nixlore.dev>
In-Reply-To: <537058.patch.a8fad7e641f1@nixpkgs.nixlore.dev>
References: <537058@nixpkgs.nixlore.dev> <537058.patch.a8fad7e641f1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537058#discussion_r3506163952
X-GitHub-Login: aciceri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/he/helix/package.nix b/pkgs/by-name/he/helix/package.nix
> @@ -82,7 +78,7 @@ let
>      lib.concatMapAttrsStringSep "\n" (_: grammar: ''
>        install -D ${grammar}/parser $out/${grammar.language}.so
>        ${lib.getExe removeReferencesTo} -t ${grammar} $out/${grammar.language}.so
> -    '') (lib.filterAttrs (_: lib.isDerivation) tree-sitter-grammars)

It's not entirely clear to me why this isn't necessary anymore considering that we are no using the new `.derivation` attrset. Or perhaps it wasn't needed even before this PR?
