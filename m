From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.tree-sitter: run tests by using GH source
Date: Sat, 11 Oct 2025 16:47:44 +0000
Message-ID: <450602.rc2423043196@nixpkgs.nixlore.dev>
In-Reply-To: <450602.rc2421308024@nixpkgs.nixlore.dev>
References: <450602@nixpkgs.nixlore.dev> <450602.rc2421308024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450602#discussion_r2423043196
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/keymap-drawer/default.nix b/pkgs/development/python-modules/keymap-drawer/default.nix
> @@ -49,13 +49,15 @@ buildPythonPackage {
>      pyyaml
>      # keymap-drawer currently requires tree-sitter 0.24.0
>      # See https://github.com/caksoylar/keymap-drawer/issues/183
> -    (tree-sitter.overrideAttrs rec {
> +    (tree-sitter.overridePythonAttrs rec {

> (IIUC we plan to phase out `overridePythonAttrs` and `doCheck` comes from mkDerivation anyway)

Nice to know, thanks!

> Is this change necessary?

I can use `overrideAttrs` and `doInstallCheck = false;`. I tried to enable the tests, but encountered the mysterious test failures [reported above](https://github.com/NixOS/nixpkgs/pull/450602#discussion_r2423042666).
