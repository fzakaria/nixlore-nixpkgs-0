From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/comfyui: add declarative custom node support; comfyui-custom-nodes.comfyui-crystools: init at 1.26.0
Date: Wed, 09 Dec 2026 18:44:53 +0000
Message-ID: <550095.rc4861796095@nixpkgs.nixlore.dev>
In-Reply-To: <550095.patch.053297ca6f8f@nixpkgs.nixlore.dev>
References: <550095@nixpkgs.nixlore.dev> <550095.patch.053297ca6f8f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550095#discussion_r4861796095
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261209184453.ukCdW2ERzMAbFKq0Qz-oPkWlPPF7dUMn5Cnp-4mMn9k@z>

> diff --git a/nixos/tests/comfyui.nix b/nixos/tests/comfyui.nix
> @@ -0,0 +1,82 @@
> [...]
> +      machine.wait_for_unit("comfyui.service")
> +      machine.wait_for_open_port(8188)
> +
> +      # Nodes are linked from the store, not copied into the mutable data directory.
> +      machine.succeed("test -L /var/lib/comfyui/custom_nodes/ComfyUI-Crystools")
> +      machine.succeed("readlink -f /var/lib/comfyui/custom_nodes/ComfyUI-Crystools | grep -q '^/nix/store'")
> +      machine.succeed("test -f /var/lib/comfyui/custom_nodes/ComfyUI-Crystools/__init__.py")
> +      machine.succeed("test -L /var/lib/comfyui/custom_nodes/comfyui-test-node")

Let's not check the structure, but rather functiondality
