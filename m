From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.lsp-tree-sitter: 0.0.18 -> 0.1.1
Date: Sun, 09 Nov 2025 16:02:19 +0000
Message-ID: <459340.rc2508140299@nixpkgs.nixlore.dev>
In-Reply-To: <459340.patch.26bc2dc444fb@nixpkgs.nixlore.dev>
References: <459340@nixpkgs.nixlore.dev> <459340.patch.26bc2dc444fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459340#discussion_r2508140299
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jedi-language-server/default.nix b/pkgs/development/python-modules/jedi-language-server/default.nix
> @@ -42,9 +42,9 @@ buildPythonPackage rec {
>    dependencies = [
>      docstring-to-markdown
>      jedi
> -    lsprotocol
> +    lsprotocol_2025

This is redundant because `pygls_2` propagates `lsprotocol_2025`, but I think it makes sense to keep it because `jedi-language-server` explicitly lists it as a dependency: https://github.com/pappasam/jedi-language-server/blob/main/pyproject.toml#L40.

Oh also, I noticed that `cattrs` should be used instead of `pydantic` since https://github.com/pappasam/jedi-language-server/commit/87143b035733c63a311ee303757b058ab4461a05
