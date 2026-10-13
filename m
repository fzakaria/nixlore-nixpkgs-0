From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildPythonPackage: remove deprecated `stdenv` argument compatibility layer
Date: Tue, 13 Oct 2026 09:39:49 +0000
Message-ID: <570872.rc4257050853@nixpkgs.nixlore.dev>
In-Reply-To: <570872.patch.888ebaf05705@nixpkgs.nixlore.dev>
References: <570872@nixpkgs.nixlore.dev> <570872.patch.888ebaf05705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570872#discussion_r4257050853
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/mk-python-derivation.nix b/pkgs/development/interpreters/python/mk-python-derivation.nix
> @@ -449,12 +449,17 @@ lib.extendMkDerivation {
> [...]
>              ${if disabled' then "unsupportedPython" else null} = meta.problems.unsupportedPython or { } // {
>                kind = "broken";
>                message =
>                  meta.problems.unsupportedPython.message
>                    or "${removePrefix namePrefix finalAttrs.name} not supported for interpreter ${python.executable}";
>              };
> +
> +            ## Implementation details, subject to changes

Nit: this _"Implementation details, subject to changes"_ comment is added in commit 1 (with the other comment), but that is before the code it is commenting on was added.

Commit 3 amends the wording, but _that_ commit should probably be the one that adds the comment in the first place.
