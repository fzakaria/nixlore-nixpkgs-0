From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.tree-sitter: run tests by using GH source
Date: Sat, 11 Oct 2025 17:46:51 +0000
Message-ID: <450602.rc2423066824@nixpkgs.nixlore.dev>
In-Reply-To: <450602.rc2421303699@nixpkgs.nixlore.dev>
References: <450602@nixpkgs.nixlore.dev> <450602.rc2421303699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450602#discussion_r2423066824
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/keymap-drawer/default.nix b/pkgs/development/python-modules/keymap-drawer/default.nix
> @@ -49,13 +49,15 @@ buildPythonPackage {
> [...]
>        version = "0.24.0";
>        src = fetchPypi {
>          inherit version;
>          inherit (tree-sitter) pname;
>          hash = "sha256-q9la9lyi9Pfso1Y0M5HtZp52Tzd0i1NSlG8A9/x45zQ=";
>        };
> +      # No tests in the pypi source
> +      doCheck = false;

Previously a patch was required to avoid segmentation fault (removed in https://github.com/NixOS/nixpkgs/commit/44da303307c6d1b57cdd0d0ea20c435cb8a3f062), but it only affected aarch64-linux, and most likely got obsolete after a gcc bump (https://github.com/NixOS/nixpkgs/pull/437833#discussion_r2371118166).
Applying that patch doesn't fix this segfault, I don't have other ideas why it happens.
