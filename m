From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.tree-sitter: run tests by using GH source
Date: Wed, 15 Oct 2025 18:32:32 +0000
Message-ID: <450602.rc2433579399@nixpkgs.nixlore.dev>
In-Reply-To: <450602.rc2433099430@nixpkgs.nixlore.dev>
References: <450602@nixpkgs.nixlore.dev> <450602.rc2433099430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450602#discussion_r2433579399
X-GitHub-Login: MattSturgeon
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

Ah, from the perspective of the `version` being moved out of a `rec` attrset when adding the tree-sitter override, that argument makes sense. However, this package has actually used a `let` instead of a `rec` since it was initially added.

Personally, I see using `rec` in large attrsets as an anti-pattern, similar to excessive use of `with`. The fact it is so common in the python-modules set is tech debt IMO.

Solving it in the bigger picture will require a `finalAttrs` fixpoint, as you point out, but I wanted this package to serve as an example of avoiding `rec` sets in _individual_ packages.
