From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] helix: fix build with extra tree-sitter grammars overrides
Date: Wed, 25 Feb 2026 14:02:04 +0000
Message-ID: <493346.rc2853230261@nixpkgs.nixlore.dev>
In-Reply-To: <493346.rc2849627316@nixpkgs.nixlore.dev>
References: <493346@nixpkgs.nixlore.dev> <493346.rc2849627316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493346#discussion_r2853230261
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/he/helix/package.nix b/pkgs/by-name/he/helix/package.nix
> @@ -13,12 +13,30 @@
> [...]
> +      tree-sitter-beancount = prev.tree-sitter-beancount.override {
> +        excludeBrokenTreeSitterJson = false;
> +      };
> +      tree-sitter-dart = prev.tree-sitter-dart.overrideAttrs {
> +        patches = [ ];
> +      };
> +      tree-sitter-glimmer = prev.tree-sitter-glimmer.override {
> +        excludeBrokenTreeSitterJson = false;

so maybe a better fix would be to remove `rm` into `rm -f` to silence the warning ?
