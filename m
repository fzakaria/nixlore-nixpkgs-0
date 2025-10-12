From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.tree-sitter: run tests by using GH source
Date: Sun, 12 Oct 2025 05:58:18 +0000
Message-ID: <450602.rc2423350799@nixpkgs.nixlore.dev>
In-Reply-To: <450602.rc2421308024@nixpkgs.nixlore.dev>
References: <450602@nixpkgs.nixlore.dev> <450602.rc2421308024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450602#discussion_r2423350799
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

> I can use `overrideAttrs` and `doInstallCheck = false;`

I'd suggest `overrideAttrs` as switching to `overridePythonAttrs` is an unnecessary diff, but we still want `doCheck = false`.

`doCheck` controls the checkPhase (where we run pytest) while `doInstallCheck` controls the installCheckPhase, which is for testing the finished package (e.g. versionCheckHook runs in installCheckPhase).
