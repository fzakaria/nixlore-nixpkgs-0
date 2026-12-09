From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/comfyui: add declarative custom node support; comfyui-custom-nodes.comfyui-crystools: init at 1.26.0
Date: Wed, 09 Dec 2026 18:45:03 +0000
Message-ID: <550095.rc4861798201@nixpkgs.nixlore.dev>
In-Reply-To: <550095.patch.053297ca6f8f@nixpkgs.nixlore.dev>
References: <550095@nixpkgs.nixlore.dev> <550095.patch.053297ca6f8f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550095#discussion_r4861798201
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261209184503.FltjDvZ0pyoENsBByUlo2l5Na_ahmROKF88ZwZ5gPPM@z>

> diff --git a/nixos/tests/comfyui.nix b/nixos/tests/comfyui.nix
> @@ -0,0 +1,82 @@
> [...]
> +      machine.succeed("readlink -f /var/lib/comfyui/custom_nodes/ComfyUI-Crystools | grep -q '^/nix/store'")
> +      machine.succeed("test -f /var/lib/comfyui/custom_nodes/ComfyUI-Crystools/__init__.py")
> +      machine.succeed("test -L /var/lib/comfyui/custom_nodes/comfyui-test-node")
> +
> +      # pythonDeps from real and synthetic custom node packages are merged into
> +      # ComfyUI's Python env.
> +      machine.succeed("${pythonEnv}/bin/python -c 'import deepdiff, piexif, cpuinfo'")
> +      machine.succeed("${pythonEnv}/bin/python -c 'import toml'")

same as above
