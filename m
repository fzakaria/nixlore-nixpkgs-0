From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.tree-sitter: run tests by using GH source
Date: Wed, 15 Oct 2025 16:01:07 +0000
Message-ID: <450602.rc2433161218@nixpkgs.nixlore.dev>
In-Reply-To: <450602.patch.447150af5019@nixpkgs.nixlore.dev>
References: <450602@nixpkgs.nixlore.dev> <450602.patch.447150af5019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450602#discussion_r2433161218
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ke/keymap-drawer/package.nix b/pkgs/by-name/ke/keymap-drawer/package.nix
> @@ -1,4 +1,28 @@
> [...]
> +          fetchSubmodules = true;
> +        };
> +        # keymap-drawer only requires tree-sitter-devicetree grammer, and
> +        # the tests fail with numereous TREE_SITTER_LANGUAGE_VERSION
> +        # related failures related to other grammers. Hence we disable the
> +        # tests altogether, hoping that in the future this python3.override
> +        # won't be needed at all.
> +        doInstallCheck = false;

What are your thoughts on:
```suggestion
        nativeInstallCheckInputs = [ ];
```
?

In my mind this may be better, because it still runs the pythonImportsCheck. It'd also run other checks like versionCheckHook, if they were ever configured.[^1]

(I've tested locally that this still builds.)

[^1]: well, I guess that's only half-true. If additional hooks or inputs are needed they'd need to be added back by the override. But this is irrelevant for the current package.
