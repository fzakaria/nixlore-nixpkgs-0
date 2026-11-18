From: "knightfemale" <knightfemale@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/comfyui: add declarative custom node support; comfyui-custom-nodes.comfyui-crystools: init at 1.26.0
Date: Wed, 18 Nov 2026 07:13:20 +0000
Message-ID: <550095.c6971783164@nixpkgs.nixlore.dev>
In-Reply-To: <550095@nixpkgs.nixlore.dev>
References: <550095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550095#issuecomment-6971783164
X-GitHub-Login: knightfemale
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 thanks for the review and for pushing to split this up. The earlier parts are now handled separately:

- #570398 covers `extraPackages` and dropping `withManager`
- #559742 covers the `models` option

This PR is now only about declarative custom nodes. I followed the package-based direction from your earlier review:

- Added a `buildComfyUICustomNode` helper. A node keeps its source tree at `$out` and exposes:

  ```nix
  passthru.comfyui = {
    isCustomNode = true;
    installName = "ComfyUI-Crystools";
    pythonDeps = ps: [ ... ];
  };
  ```
- Added pkgs.comfyui-custom-nodes, following the same collection pattern as home-assistant-custom-components.
- services.comfyui.customNodes takes a list of packages, validates passthru.comfyui.isCustomNode, merges each node's pythonDeps into ComfyUI's final Python environment, and links nodes with ln -sn.
- Name collisions now abort the service instead of overwriting an existing node. Only top-level store symlinks are cleaned up; manually installed nodes are left alone.
- Added comfyui-crystools as a real example and test node. The NixOS test checks that ComfyUI discovers it and that its Python dependencies are available, without using IFD.

The node output intentionally remains a source tree rather than a site-packages install, because ComfyUI imports custom_nodes/\<name\>/__init__.py directly. Dependencies are still declared next to the package and resolved against the final ComfyUI Python set, so they reuse the exact torch/CUDA stack instead of pulling in a second one.

The nh diff:
```nix
ADDED (5)
[A.] comfyui-crystools      1.26.0, +5.19 MiB
[A.] python3.14-deepdiff    8.6.2, +1.19 MiB
[A.] python3.14-orderly-set 5.5.0, +196 KiB
[A.] python3.14-piexif      1.1.3, +266 KiB
[A.] python3.14-pynvml      13.0.1, +445 KiB
```
Could you take another look when you have time?
