From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildPythonPackage: remove deprecated `stdenv` argument compatibility layer
Date: Fri, 09 Oct 2026 22:50:43 +0000
Message-ID: <570872.rc4235203329@nixpkgs.nixlore.dev>
In-Reply-To: <570872.rc4224380495@nixpkgs.nixlore.dev>
References: <570872@nixpkgs.nixlore.dev> <570872.rc4224380495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570872#discussion_r4235203329
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/mk-python-derivation.nix b/pkgs/development/interpreters/python/mk-python-derivation.nix
> @@ -449,12 +442,31 @@ lib.extendMkDerivation {
> [...]
>                  meta.problems.unsupportedPython.message
>                    or "${removePrefix namePrefix finalAttrs.name} not supported for interpreter ${python.executable}";
>              };
> +
> +            ## Implementation details, subject to changes
> +
> +            # Deprecated argument stdenv (internal)
> +            ${if attrs ? stdenv then "buildPythonPackage-attrs-stdenv" else null} = {

`tests.overriding` only covers the new behaviour, so they are still relevant.
