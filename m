From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/comfyui: add declarative custom node support; comfyui-custom-nodes.comfyui-crystools: init at 1.26.0
Date: Wed, 09 Dec 2026 18:31:18 +0000
Message-ID: <550095.rc4861612456@nixpkgs.nixlore.dev>
In-Reply-To: <550095.patch.49cee1da8364@nixpkgs.nixlore.dev>
References: <550095@nixpkgs.nixlore.dev> <550095.patch.49cee1da8364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550095#discussion_r4861612456
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261209183118.r5DfJyK0voVy8jqnOxNBBv4U7ODo6iB17KryXGYY0Dc@z>

> diff --git a/nixos/modules/services/misc/comfyui.nix b/nixos/modules/services/misc/comfyui.nix
> @@ -161,14 +220,28 @@ in
> [...]
> +        assertion = lib.all (
> +          name:
> +          lib.isString name && builtins.match "[A-Za-z0-9._-]+" name != null && name != "." && name != ".."
> +        ) customNodeNames;
> +        message = "services.comfyui.customNodes: installName must be a single path component (letters, digits, '.', '_' or '-').";
> +      }
> +      {
> +        assertion = lib.length customNodeNames == lib.length (lib.unique customNodeNames);

Lets use lib.allUnique here
