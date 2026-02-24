From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] helix: fix build with extra tree-sitter grammars overrides
Date: Tue, 24 Feb 2026 21:25:13 +0000
Message-ID: <493346.rc2849627316@nixpkgs.nixlore.dev>
In-Reply-To: <493346.patch.2aece72a59c8@nixpkgs.nixlore.dev>
References: <493346@nixpkgs.nixlore.dev> <493346.patch.2aece72a59c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493346#discussion_r2849627316
X-GitHub-Login: jfly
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

I'm confused: are the json files not broken on these versions of the grammars? My PRs fixing them haven't landed yet:

- https://github.com/ember-tooling/tree-sitter-glimmer/pull/189
- https://github.com/sogaiu/tree-sitter-janet-simple/pull/7
