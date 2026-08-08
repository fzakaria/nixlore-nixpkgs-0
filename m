From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/comfyui: add declarative custom node support; comfyui-custom-nodes.comfyui-crystools: init at 1.26.0
Date: Sat, 08 Aug 2026 17:59:01 +0000
Message-ID: <550095.rc3741258398@nixpkgs.nixlore.dev>
In-Reply-To: <550095.r4889326639@nixpkgs.nixlore.dev>
References: <550095@nixpkgs.nixlore.dev> <550095.r4889326639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550095#discussion_r3741258398
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/comfyui/custom-nodes/comfyui-manager/package.nix b/pkgs/servers/comfyui/custom-nodes/comfyui-manager/package.nix
> @@ -0,0 +1,79 @@
> [...]
> +  # (injected via the module's `services.comfyui.customNodes` `passthru.comfyui.pythonDeps` merge),
> +  # so the node's `prestartup_script.py` `ensure_dependencies()`
> +  # never falls back to a runtime `pip install` into the read-only store.
> +  #
> +  # The first four (`gitpython`, `toml`, `rich`, `chardet`) are what `ensure_dependencies()` imports at startup
> +  # — covering them suppresses the pip branch entirely.
> +  # The rest align with the top-level imports of `glob/*.py` / `__init__.py`
> +  # and with the nixpkgs `comfyui-manager` 4.2.2 python package dependencies.

We should add the package to the packageOverrides in comfyui and merge the dependencies throught that and build a proper python package.
