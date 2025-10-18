From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] keymap-drawer: init tests
Date: Sat, 18 Oct 2025 19:42:09 +0000
Message-ID: <452948.rc2442570059@nixpkgs.nixlore.dev>
In-Reply-To: <452948.rc2442441461@nixpkgs.nixlore.dev>
References: <452948@nixpkgs.nixlore.dev> <452948.rc2442441461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452948#discussion_r2442570059
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/keymap-drawer/default.nix b/pkgs/development/python-modules/keymap-drawer/default.nix
> @@ -18,18 +19,29 @@
> [...]
> +    let
> +      attrs = if lib.isFunction attrsOrFn then attrsOrFn finalAttrs else attrsOrFn;
> +      finalAttrs = attrs // {
> +        inherit finalPackage;
> +      };
> +      finalPackage = buildPythonPackage attrs;
> +    in
> +    finalPackage;

> That said, I’m happy to compromise:
> 
> > If this is the only blocker, I can drop the polyfill in favor of a minimal wrapper instead.

[Done](https://github.com/NixOS/nixpkgs/compare/7e4318ae5fed323419c997abd90ef0a72f9f7ffb..9179e626a304c607408e6e40736d25697423fe6b).
