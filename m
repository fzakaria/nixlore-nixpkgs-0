From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] buildPythonPackage: move assertions to `meta.problems` to optimise and expand coverage
Date: Tue, 20 Oct 2026 13:25:06 +0000
Message-ID: <576379.rc4325458041@nixpkgs.nixlore.dev>
In-Reply-To: <576379.patch.d11b0ac1c4c2@nixpkgs.nixlore.dev>
References: <576379@nixpkgs.nixlore.dev> <576379.patch.d11b0ac1c4c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576379#discussion_r4325458041
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/mk-python-derivation.nix b/pkgs/development/interpreters/python/mk-python-derivation.nix
> @@ -435,6 +436,11 @@ lib.extendMkDerivation {
> [...]
>          problems =
>            let
> +            # enabledTest* empty check results
> +            # Hot paths, so unrolled manually.
> +            enabledTestMarkIsEmpty = finalAttrs.enabledTestMark or null == [ ];
> +            enabledTestPathIsEmpty = finalAttrs.enabledTestPath or null == [ ];
> +            enabledTestsIsEmpty = finalAttrs.enabledTests or null == [ ];
>            in

`enabledTestMarkIsEmpty`, `enabledTestPathIsEmpty`, & `enabledTestsIsEmpty`  are each only used once, so we can avoid the "reformat with `let in`" diff _and_ we can avoid allocating thunk bindings on the hot-path by inlining these expressions.
