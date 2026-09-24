From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] emacs/wrapper: add support for fonts in Linux
Date: Thu, 24 Sep 2026 19:25:46 +0000
Message-ID: <563175.rc4097589855@nixpkgs.nixlore.dev>
In-Reply-To: <563175.r5308965946@nixpkgs.nixlore.dev>
References: <563175@nixpkgs.nixlore.dev> <563175.r5308965946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563175#discussion_r4097589855
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/build-support/wrapper-test/default.nix b/pkgs/applications/editors/emacs/build-support/wrapper-test/default.nix
> @@ -14,21 +16,41 @@ let
> [...]
> +    }) epkgs.melpaBuild)
> +    (mkEpkg "early-default" ./early-default.el epkgs.melpaBuild)
> +    (mkEpkg "default" ./default.el epkgs.melpaBuild)
> +    cowsay
> +    (epkgs.treesit-grammars.with-grammars (ps: [ ps.tree-sitter-nix ]))
> +  ]);
> +
> +  runTest = writeShellApplication {

Could use a separate refactor commit for `runTest` (and friends such as `emacsWithPackages`) before introducing font-related things.
