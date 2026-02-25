From: "aciceri" <aciceri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] helix: fix build with extra tree-sitter grammars overrides
Date: Wed, 25 Feb 2026 10:54:10 +0000
Message-ID: <493346.rc2852304442@nixpkgs.nixlore.dev>
In-Reply-To: <493346.rc2849627316@nixpkgs.nixlore.dev>
References: <493346@nixpkgs.nixlore.dev> <493346.rc2849627316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493346#discussion_r2852304442
X-GitHub-Login: aciceri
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

Trying to build `helix.tree-sitter-grammars.tree-sitter-glimmer` without `excludeBrokenTreeSitterJson = false;` it fails with 
```
building '/nix/store/9llg1lvv3bd8zcm9fyk0g28ycrz8cb45-tree-sitter-glimmer-5dc6d10.drv'...
Running phase: unpackPhase
unpacking source archive /nix/store/ij7dfn0gc0l3x17gbc3f7rn49rb0psmy-source
source root is source
Running phase: patchPhase
rm: cannot remove 'tree-sitter.json': No such file or directory
```

The helix derivation in nixpkgs takes the tree-sitter-grammars pacakge set and apply an overlay which overrides all the grammars using the exact rev specified in the upstream helix lockfile. E.g. for `tree-sitter-glimmer` we override it to use the commit `5dc6d1040e8ff8978ff3680e818d85447bbc10aa` which didn't have that `tree-sitter-.json` file.

Perhaps I should override these grammars differently? The `tree-sitter.json` isn't really broken, it's just missing.
