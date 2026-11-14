From: "locnide" <locnide@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.panel: 1.9.4 -> 1.10.0; adopt
Date: Sat, 14 Nov 2026 18:12:33 +0000
Message-ID: <587368.rc4575017833@nixpkgs.nixlore.dev>
In-Reply-To: <587368.rc4571205726@nixpkgs.nixlore.dev>
References: <587368@nixpkgs.nixlore.dev> <587368.rc4571205726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587368#discussion_r4575017833
X-GitHub-Login: locnide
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

Hello @dotlambda . Could you review the #582341 PR made by @charmoniumQ  ? (this one is a duplicate) 
It solves the circular dependency issue [by making the `panel-material-ui` optional in  `panel`](https://github.com/NixOS/nixpkgs/pull/582341/changes#diff-3c6915d544288c1974ea0bd3cc7a9b2349c0febc53e72d81e5a347b4f0f585b5R50).
