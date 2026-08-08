From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/comfyui: add declarative custom node support; comfyui-custom-nodes.comfyui-crystools: init at 1.26.0
Date: Sat, 08 Aug 2026 18:15:05 +0000
Message-ID: <550095.rc3741287040@nixpkgs.nixlore.dev>
In-Reply-To: <550095.patch.49cee1da8364@nixpkgs.nixlore.dev>
References: <550095@nixpkgs.nixlore.dev> <550095.patch.49cee1da8364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550095#discussion_r3741287040
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260808181505.TNUpWLVQHwNC_cGVAJh2ctU9SNsAcofBRc7tTYwzPLE@z>

> diff --git a/nixos/modules/services/misc/comfyui.nix b/nixos/modules/services/misc/comfyui.nix
> @@ -6,13 +6,77 @@
> [...]
> +      ln -sfn ${x.drv} /var/lib/comfyui/models/${lib.escapeShellArg p}/${lib.escapeShellArg x.m.name}
> +    '') x.m.installPaths
> +  ) modelDrvs;
> +
> +  # customNodes: only mkdir the parent directory, so `<name>` itself becomes the symlink.
> +  nodeSymlinks = lib.concatMapStringsSep "\n" (p: ''
> +    mkdir -p /var/lib/comfyui/custom_nodes
> +    ln -sfn ${p} /var/lib/comfyui/custom_nodes/${lib.escapeShellArg (p.comfyui.installName or p.pname)}

```suggestion
    ln -sn ${p} /var/lib/comfyui/custom_nodes/${lib.escapeShellArg (p.comfyui.installName or p.pname)}
```
We want to abort on colissions
