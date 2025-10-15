From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.tree-sitter: run tests by using GH source
Date: Wed, 15 Oct 2025 16:52:18 +0000
Message-ID: <450602.rc2433330266@nixpkgs.nixlore.dev>
In-Reply-To: <450602.rc2433099430@nixpkgs.nixlore.dev>
References: <450602@nixpkgs.nixlore.dev> <450602.rc2433099430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450602#discussion_r2433330266
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/keymap-drawer/default.nix b/pkgs/development/python-modules/keymap-drawer/default.nix
> @@ -18,11 +17,9 @@
> [...]
>  }:
> -let
> +
> +buildPythonPackage rec {
>    version = "0.22.1";
> -in
> -buildPythonPackage {
> -  inherit version;

This change is somewhat related, because the `version` attribute is not used inside an inner `rec` attribute set (of the `tree-sitter` override), and hence we can go back to the common pattern of putting the `version` inside the `buildPythonPackage rec` attribute set argument.

You might argue that putting a `version` inside a `let in` and inheriting it right afterwards is somewhat more correct (see [this article](https://nix.dev/guides/best-practices#recursive-attribute-set-rec)), but I'd disagree if we are talking only about the `version` key, and the `src` arguments. I believe that in the near future we'll see `buildPython{Package,Application}` gaining the ability to process a `(finalAttrs: { /*...*/ })` function argument - like `stdenv.mkDerivation`, and others. When that feature will be available, to discard the `rec` near `buildPythonPackage` will be much easier if the `version` is not defined outside in a `let in`.
