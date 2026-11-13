From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.panel: 1.9.4 -> 1.10.0; adopt
Date: Fri, 13 Nov 2026 15:29:44 +0000
Message-ID: <587368.rc4565248342@nixpkgs.nixlore.dev>
In-Reply-To: <587368.patch.ef49e500099b@nixpkgs.nixlore.dev>
References: <587368@nixpkgs.nixlore.dev> <587368.patch.ef49e500099b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587368#discussion_r4565248342
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/panel-material-ui/default.nix b/pkgs/development/python-modules/panel-material-ui/default.nix
> @@ -0,0 +1,61 @@
> [...]
> +  src = fetchPypi {
> +    pname = "panel_material_ui";
> +    inherit (finalAttrs) version;
> +    hash = "sha256-LrP7If6+EXP3K9fbU32IiikUBvpZ558zUZNy7EFdqZU=";
> +  };
> +
> +  # The sdist already ships the compiled JS bundle; compiling it would
> +  # require node and panel, which depends on this package

Regarding the circular dependency, have you tried making `panel-material-ui` depend on a `panel` variant called `panelMinimal`, which has its `panel-material-ui` dependency excluded with `pythonRemoveDeps` and its Imports check disabled?

If the source build is convoluted, I'm also fine with the vendored binary as a workaround.
Still, a `TODO` comment would be great.
