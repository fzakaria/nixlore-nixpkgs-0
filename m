From: "trueNAHO" <trueNAHO@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: remove optional builtins prefixes from prelude functions
Date: Sat, 20 Sep 2025 17:31:19 +0000
Message-ID: <444432.rc2365733963@nixpkgs.nixlore.dev>
In-Reply-To: <444432.rc2364902933@nixpkgs.nixlore.dev>
References: <444432@nixpkgs.nixlore.dev> <444432.rc2364902933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444432#discussion_r2365733963
X-GitHub-Login: trueNAHO
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/src-only/default.nix b/pkgs/build-support/src-only/default.nix
> @@ -60,9 +60,9 @@ in
> [...]
>  # what arguments were effectively passed *to* mkDerivation as opposed to
> -# builtins.derivation (by mkDerivation). For example, stdenv.mkDerivation
> +# derivation (by mkDerivation). For example, stdenv.mkDerivation
>  # accepts an `env` attribute set which is postprocessed before being passed to
> -# builtins.derivation. This can lead to evaluation failures, if we assume
> +# derivation. This can lead to evaluation failures, if we assume
>  # that drvAttrs is equivalent to the arguments passed to mkDerivation.
>  # See https://github.com/NixOS/nixpkgs/issues/269539.

Would it not be better to code format instead of reverting them:

```diff
-# derivation (by mkDerivation). For example, stdenv.mkDerivation
+# `derivation` (by mkDerivation). For example, stdenv.mkDerivation
 # accepts an `env` attribute set which is postprocessed before being passed to
-# derivation. This can lead to evaluation failures, if we assume
+# `derivation`. This can lead to evaluation failures, if we assume
```

The comment already code formats `env`.
