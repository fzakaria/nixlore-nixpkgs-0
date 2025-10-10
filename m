From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.tree-sitter: run tests by using GH source
Date: Fri, 10 Oct 2025 17:14:33 +0000
Message-ID: <450602.rc2421308024@nixpkgs.nixlore.dev>
In-Reply-To: <450602.patch.447150af5019@nixpkgs.nixlore.dev>
References: <450602@nixpkgs.nixlore.dev> <450602.patch.447150af5019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450602#discussion_r2421308024
X-GitHub-Login: MattSturgeon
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

Is this change necessary? (IIUC we plan to phase out `overridePythonAttrs` and `doCheck` comes from mkDerivation anyway)
