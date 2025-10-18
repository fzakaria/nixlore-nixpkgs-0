From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] keymap-drawer: init tests
Date: Sat, 18 Oct 2025 21:20:58 +0000
Message-ID: <452948.rc2442605635@nixpkgs.nixlore.dev>
In-Reply-To: <452948.rc2442441461@nixpkgs.nixlore.dev>
References: <452948@nixpkgs.nixlore.dev> <452948.rc2442441461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452948#discussion_r2442605635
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

I've [dropped](https://github.com/NixOS/nixpkgs/compare/9179e626a304c607408e6e40736d25697423fe6b..e6e540e8d77218fab445e7e9a59703217dfaaeeb) it entirely in favour of getting a self-reference from callPackage args. I don't like how this is kinda less explicit, but it is more consistent with what other packages usually do.

I was surprised that the top-level package ends up resolving this input to itself, rather than the python-scoped package, which is one reason I initially avoided this approach. But it seems to work as intended, even if that is kinda unintuitive.
