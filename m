From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.tree-sitter: run tests by using GH source
Date: Tue, 14 Oct 2025 17:12:07 +0000
Message-ID: <450602.rc2429899938@nixpkgs.nixlore.dev>
In-Reply-To: <450602.rc2421308024@nixpkgs.nixlore.dev>
References: <450602@nixpkgs.nixlore.dev> <450602.rc2421308024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450602#discussion_r2429899938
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

> `doCheck` controls the checkPhase (where we run pytest) while `doInstallCheck` controls the installCheckPhase, which is for testing the finished package (e.g. versionCheckHook runs in installCheckPhase).

@MattSturgeon this is a bit inaccurate to my understanding. See:

https://github.com/NixOS/nixpkgs/blob/e657b896620d59da27648042cbe13a29e688ef8a/pkgs/development/interpreters/python/mk-python-derivation.nix#L392-L396

That's why `overrideAttrs` needs to modify `doInstallCheck` and not `doCheck`. I'm not sure this is documented, but I'm pretty sure the Python ecosystem maintainers are aware of this issue.
