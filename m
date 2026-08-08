From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/comfyui: add declarative custom node support; comfyui-custom-nodes.comfyui-crystools: init at 1.26.0
Date: Sat, 08 Aug 2026 18:13:41 +0000
Message-ID: <550095.rc3741284642@nixpkgs.nixlore.dev>
In-Reply-To: <550095.patch.49cee1da8364@nixpkgs.nixlore.dev>
References: <550095@nixpkgs.nixlore.dev> <550095.patch.49cee1da8364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550095#discussion_r3741284642
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260808181341.398mz1ri5iWCMaznz2lb36RRrEE6uHZ4DvG1MNjGJ_o@z>

> diff --git a/nixos/modules/services/misc/comfyui.nix b/nixos/modules/services/misc/comfyui.nix
> @@ -6,13 +6,77 @@
> [...]
> +          Specifies the device to use for hardware acceleration.
> +
> +          - `null` (default): follow the global `nixpkgs.config.cudaSupport`
> +            and any existing `services.comfyui.package` overrides.
> +          - `"cpu"`: disable CUDA and pass `--cpu` to the server
> +            (ComfyUI aborts on CUDA detection failure without it on machines without a GPU).
> +          - `"cuda"`: enable CUDA support on the package;
> +            ComfyUI selects the CUDA device automatically, so no extra flag is added.

```suggestion
          - `"cpu"`: pass `--cpu` to the server. No recommended for production use as it is very slow.
          - `"cuda"`: enable CUDA support on the package; ComfyUI selects the CUDA device automatically.
```
