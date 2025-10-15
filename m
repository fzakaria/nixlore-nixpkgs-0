From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.tree-sitter: run tests by using GH source
Date: Wed, 15 Oct 2025 15:49:04 +0000
Message-ID: <450602.rc2433108713@nixpkgs.nixlore.dev>
In-Reply-To: <450602.patch.447150af5019@nixpkgs.nixlore.dev>
References: <450602@nixpkgs.nixlore.dev> <450602.patch.447150af5019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450602#discussion_r2433108713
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

I've tested this against a project where I use `keymap-drawer`: https://github.com/MattSturgeon/glove80-config/pull/25

Everything seems to be working, AFAICT.
