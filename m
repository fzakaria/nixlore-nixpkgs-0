From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/comfyui: add declarative custom node support; comfyui-custom-nodes.comfyui-crystools: init at 1.26.0
Date: Sat, 08 Aug 2026 18:03:03 +0000
Message-ID: <550095.rc3741265360@nixpkgs.nixlore.dev>
In-Reply-To: <550095.patch.053297ca6f8f@nixpkgs.nixlore.dev>
References: <550095@nixpkgs.nixlore.dev> <550095.patch.053297ca6f8f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550095#discussion_r3741265360
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260808180303.k39Z6Gul3V7g1atiWzoeJAuYPgX3ZJIF7e4Hbhm4gBE@z>

> diff --git a/nixos/tests/comfyui.nix b/nixos/tests/comfyui.nix
> @@ -0,0 +1,134 @@
> [...]
> +      machine.wait_for_unit("comfyui.service")
> +      # acceleration = "cpu" injects --cpu into the server args
> +      machine.succeed("systemctl cat comfyui | grep -q -- '--cpu'")
> +      machine.wait_for_open_port(8188)
> +
> +      # extraPackages injects flask into ComfyUI's Python environment
> +      machine.succeed("${pythonEnv}/bin/python -c 'import flask'")
> +

We rather test this indirectly via loading a proper custom node package.
