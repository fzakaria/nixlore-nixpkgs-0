From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] keymap-drawer: init tests
Date: Sat, 18 Oct 2025 14:19:20 +0000
Message-ID: <452948.rc2442441461@nixpkgs.nixlore.dev>
In-Reply-To: <452948.patch.549d1e89252b@nixpkgs.nixlore.dev>
References: <452948@nixpkgs.nixlore.dev> <452948.patch.549d1e89252b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452948#discussion_r2442441461
X-GitHub-Login: GaetanLepage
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

I am not keen on accepting this.
Of course, I would like that `buildPythonPackage` to support the `finalAttrs` pattern.
As it is not the case, I don't think it makes sense to inline manual implementation of it in random package.
If I understand the PR description, you introduce this to prevent a too large diff. I don't think this is a valid enough reason.

Please, feel free to correct me if I missed something. For instance, is there any technical reason for adding `finalAttrs` support to this specific package?
