From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] tree-sitter: make tree-sitter-grammars an overridable scope
Date: Tue, 30 Jun 2026 16:12:32 +0000
Message-ID: <537058.rc3500219829@nixpkgs.nixlore.dev>
In-Reply-To: <537058.patch.f88c48642903@nixpkgs.nixlore.dev>
References: <537058@nixpkgs.nixlore.dev> <537058.patch.f88c48642903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537058#discussion_r3500219829
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tr/tree-sitter/package.nix b/pkgs/by-name/tr/tree-sitter/package.nix
> @@ -112,7 +98,46 @@ let
> [...]
> +    #   `.allGrammars`  list of non-broken grammar derivations
> +    #   `.withPlugins`  build a grammar link farm
> +  */
> +  grammarsScope = lib.makeScope newScope (
> +    self:
> +    builtGrammars
> +    // {
> +      recurseForDerivations = true;

It seems customary to use `lib.recurseIntoAttrs` at the point of assignment. So in `all-package` essentially.
