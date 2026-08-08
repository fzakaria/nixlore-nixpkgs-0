From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/comfyui: add declarative custom node support; comfyui-custom-nodes.comfyui-crystools: init at 1.26.0
Date: Sat, 08 Aug 2026 18:15:19 +0000
Message-ID: <550095.rc3741287404@nixpkgs.nixlore.dev>
In-Reply-To: <550095.patch.49cee1da8364@nixpkgs.nixlore.dev>
References: <550095@nixpkgs.nixlore.dev> <550095.patch.49cee1da8364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550095#discussion_r3741287404
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260808181519.H-V8zrKleOUQBnAjQe-T19aNldaRjt-DPt30Kisv2ro@z>

> diff --git a/nixos/modules/services/misc/comfyui.nix b/nixos/modules/services/misc/comfyui.nix
> @@ -6,13 +6,77 @@
> [...]
> +  }) cfg.models;
> +
> +  # One link per model per entry in `installPaths`.
> +  modelSymlinks = lib.concatMapStringsSep "\n" (
> +    x:
> +    lib.concatMapStringsSep "\n" (p: ''
> +      mkdir -p /var/lib/comfyui/models/${lib.escapeShellArg p}
> +      ln -sfn ${x.drv} /var/lib/comfyui/models/${lib.escapeShellArg p}/${lib.escapeShellArg x.m.name}

```suggestion
  modelSymlinks = lib.concatMapStringsSep "\n" (
    x:
    lib.concatMapStringsSep "\n" (p: ''
      mkdir -p /var/lib/comfyui/models/${lib.escapeShellArg p}
      ln -sn ${x.drv} /var/lib/comfyui/models/${lib.escapeShellArg p}/${lib.escapeShellArg x.m.name}
```
