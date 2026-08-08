From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/comfyui: add declarative custom node support; comfyui-custom-nodes.comfyui-crystools: init at 1.26.0
Date: Sat, 08 Aug 2026 17:57:17 +0000
Message-ID: <550095.rc3741255022@nixpkgs.nixlore.dev>
In-Reply-To: <550095.r4889326639@nixpkgs.nixlore.dev>
References: <550095@nixpkgs.nixlore.dev> <550095.r4889326639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550095#discussion_r3741255022
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/comfyui/custom-nodes/comfyui-manager/package.nix b/pkgs/servers/comfyui/custom-nodes/comfyui-manager/package.nix
> @@ -0,0 +1,79 @@
> [...]
> +  # — covering them suppresses the pip branch entirely.
> +  # The rest align with the top-level imports of `glob/*.py` / `__init__.py`
> +  # and with the nixpkgs `comfyui-manager` 4.2.2 python package dependencies.
> +  passthru = {
> +    isComfyUICustomNode = true;
> +    # Dependencies are resolved lazily by the module against ComfyUI's own Python package set
> +    # (`services.comfyui.customNodes` merge), not at this package's build time,
> +    # so they always match ComfyUI's overridden `python3Packages` (same store paths, no buildEnv conflicts).

Isn't this basically https://github.com/Comfy-Org/ComfyUI-Manager/blob/main/requirements.txt or https://github.com/Comfy-Org/ComfyUI-Manager/blob/main/pyproject.toml#L7 ?
