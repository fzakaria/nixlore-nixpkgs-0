From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] helix: fix build with extra tree-sitter grammars overrides
Date: Wed, 25 Feb 2026 16:40:59 +0000
Message-ID: <493346.rc2854132005@nixpkgs.nixlore.dev>
In-Reply-To: <493346.rc2849627316@nixpkgs.nixlore.dev>
References: <493346@nixpkgs.nixlore.dev> <493346.rc2849627316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493346#discussion_r2854132005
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

Either seems fine to me. Academically, what @aciceri has done here feels like more correct, but it'll probably be hard to remember to remove it once helix is using versions of grammars that do have the json file.
