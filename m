From: "knightfemale" <knightfemale@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/comfyui: add declarative custom node support; comfyui-custom-nodes.comfyui-crystools: init at 1.26.0
Date: Sun, 09 Aug 2026 06:59:58 +0000
Message-ID: <550095.rc3742960115@nixpkgs.nixlore.dev>
In-Reply-To: <550095.rc3741263895@nixpkgs.nixlore.dev>
References: <550095@nixpkgs.nixlore.dev> <550095.rc3741263895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550095#discussion_r3742960115
X-GitHub-Login: knightfemale
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/comfyui.nix b/nixos/tests/comfyui.nix
> @@ -0,0 +1,134 @@
> [...]
> +  nodes.machine = { ... }: {
> +    services.comfyui = {
> +      enable = true;
> +      # VM has no GPU: CPU mode (ComfyUI aborts on CUDA detection failure without --cpu).
> +      # The module injects `--cpu` for acceleration = "cpu".
> +      acceleration = "cpu";
> +      # flask is not in ComfyUI's appDependencies: proves the extraPackages injection.
> +      extraPackages = ps: [ ps.flask ];

Thanks for the suggestion. I deliberately kept flask (which is not in ComfyUI's appDependencies) as the validation target for the extraPackages injection mechanism rather than comfyui-manager, for the following reason:

comfyui_manager/__init__.py imports comfy.cli_args at module-load time (line 6, outside any try/except), and that module only resolves inside a running ComfyUI process — this is exactly why the nixpkgs comfyui-manager package sets doCheck = false. I verified this against the PyPI sdist comfyui_manager-4.2.2.tar.gz (the source the package is built from): the top-level import from comfy.cli_args import args is unconditional and crashes with ModuleNotFoundError when run standalone. Therefore, python -c 'import comfyui_manager' cannot serve as a direct import assertion in the test environment.

In contrast, flask imports cleanly in an isolated environment and is not in ComfyUI's appDependencies — so import flask succeeding in the module's Python environment precisely proves that the extraPackages injection actually took effect.

If we do want to change the test to extraPackages = ps: [ ps.comfyui-manager ], we can only assert its presence in site-packages (rather than a direct import).
