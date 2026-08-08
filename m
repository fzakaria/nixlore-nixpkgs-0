From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/comfyui: add declarative custom node support; comfyui-custom-nodes.comfyui-crystools: init at 1.26.0
Date: Sat, 08 Aug 2026 18:06:02 +0000
Message-ID: <550095.rc3741270646@nixpkgs.nixlore.dev>
In-Reply-To: <550095.patch.49cee1da8364@nixpkgs.nixlore.dev>
References: <550095@nixpkgs.nixlore.dev> <550095.patch.49cee1da8364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550095#discussion_r3741270646
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260808180602.dH5UOOqVEhqBYAJYEJ2jYAE7lY2nTffbUFeMbnNw2tQ@z>

> diff --git a/nixos/modules/services/misc/comfyui.nix b/nixos/modules/services/misc/comfyui.nix
> @@ -57,6 +212,31 @@ in
> [...]
> +          m:
> +          m.installPaths != [ ]
> +          && lib.all (
> +            p:
> +            p != "" && p != "." && p != ".." && !lib.hasInfix "/" p && builtins.match "[A-Za-z0-9_-]+" p != null
> +          ) m.installPaths
> +        ) cfg.models;
> +        message = "services.comfyui.models.*.installPaths must be a non-empty list of single-level directory names without `/`, `.`, `..`, or whitespace, e.g. \"upscale_models\".";

Can't we express that via a module type?
