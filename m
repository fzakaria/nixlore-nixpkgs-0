From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/comfyui: add declarative custom node support; comfyui-custom-nodes.comfyui-crystools: init at 1.26.0
Date: Wed, 09 Dec 2026 18:36:39 +0000
Message-ID: <550095.rc4861683353@nixpkgs.nixlore.dev>
In-Reply-To: <550095.patch.49cee1da8364@nixpkgs.nixlore.dev>
References: <550095@nixpkgs.nixlore.dev> <550095.patch.49cee1da8364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550095#discussion_r4861683353
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261209183639.VdL_5wBxJzA5lZLFkHgsr0qQFus0cFIJ_9JAymAg3mY@z>

> diff --git a/pkgs/by-name/co/comfyui/build-custom-node.nix b/pkgs/by-name/co/comfyui/build-custom-node.nix
> @@ -0,0 +1,59 @@
> [...]
> +# `sys.path` and importing its `__init__.py`.  Keep the source tree intact at
> +# `$out` instead of installing it into `site-packages`; the NixOS module links
> +# `$out` into the data directory.
> +#
> +# `pythonDeps` is deliberately a function instead of `propagatedBuildInputs`:
> +# it is resolved against the final ComfyUI Python set, so a node can reuse the
> +# server's exact torch/CUDA stack instead of pinning a second one from a
> +# separate `python3Packages` instance.

```suggestion
# `pythonDeps` is a function to allow resolving all pakcages using the final ComfyUI Python package set.
```
