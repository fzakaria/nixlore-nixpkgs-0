From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.panel: 1.9.4 -> 1.10.0; adopt
Date: Sat, 14 Nov 2026 03:24:29 +0000
Message-ID: <587368.rc4571205726@nixpkgs.nixlore.dev>
In-Reply-To: <587368.patch.ef49e500099b@nixpkgs.nixlore.dev>
References: <587368@nixpkgs.nixlore.dev> <587368.patch.ef49e500099b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587368#discussion_r4571205726
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/panel-material-ui/default.nix b/pkgs/development/python-modules/panel-material-ui/default.nix
> @@ -0,0 +1,61 @@
> [...]
> +  pythonRemoveDeps = [ "panel" ];
> +
> +  dependencies = [
> +    bokeh
> +    packaging
> +  ];
> +
> +  # panel_material_ui imports panel at runtime, which would reintroduce

You can add
```nix
nativeCheckInputs = [
  (panel.override { withMaterialUi = false; })
];
```
after adding that argument to `panel`.
