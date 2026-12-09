From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/comfyui: add declarative custom node support; comfyui-custom-nodes.comfyui-crystools: init at 1.26.0
Date: Wed, 09 Dec 2026 18:45:41 +0000
Message-ID: <550095.rc4861806653@nixpkgs.nixlore.dev>
In-Reply-To: <550095.patch.053297ca6f8f@nixpkgs.nixlore.dev>
References: <550095@nixpkgs.nixlore.dev> <550095.patch.053297ca6f8f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550095#discussion_r4861806653
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261209184541.d_yNKdDbWbMOvEH5JIKbew9QUFOab-vuf7uPksALkDw@z>

> diff --git a/nixos/tests/comfyui.nix b/nixos/tests/comfyui.nix
> @@ -0,0 +1,82 @@
> [...]
> +      # Manually installed nodes survive a restart; the declarative links are rebuilt.
> +      machine.succeed("mkdir -p /var/lib/comfyui/custom_nodes/Manual")
> +      machine.succeed("echo manual > /var/lib/comfyui/custom_nodes/Manual/manual.txt")
> +      machine.systemctl("restart", "comfyui")
> +      machine.wait_for_unit("comfyui.service")
> +      machine.wait_for_open_port(8188)
> +      machine.succeed("test -f /var/lib/comfyui/custom_nodes/Manual/manual.txt")
> +      machine.succeed("test -L /var/lib/comfyui/custom_nodes/ComfyUI-Crystools")

We should do this early on, to test if the other things work through this
