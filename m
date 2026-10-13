From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildPythonPackage: remove deprecated `stdenv` argument compatibility layer
Date: Tue, 13 Oct 2026 10:21:50 +0000
Message-ID: <570872.rc4257449247@nixpkgs.nixlore.dev>
In-Reply-To: <570872.rc4257050853@nixpkgs.nixlore.dev>
References: <570872@nixpkgs.nixlore.dev> <570872.rc4257050853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570872#discussion_r4257449247
X-GitHub-Login: ShamrockLee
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

I moved this diff hunk to commit 3.

Regarding the release note, we should join commit 2 and 3 into one.
