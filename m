From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/comfyui: add declarative custom node support; comfyui-custom-nodes.comfyui-crystools: init at 1.26.0
Date: Sat, 08 Aug 2026 18:03:38 +0000
Message-ID: <550095.rc3741266427@nixpkgs.nixlore.dev>
In-Reply-To: <550095.patch.053297ca6f8f@nixpkgs.nixlore.dev>
References: <550095@nixpkgs.nixlore.dev> <550095.patch.053297ca6f8f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550095#discussion_r3741266427
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260808180338.QgH0x4drFYIvnNERxIuZVakUmcOX0aMiwP42XL4pGhU@z>

> diff --git a/nixos/tests/comfyui.nix b/nixos/tests/comfyui.nix
> @@ -0,0 +1,134 @@
> [...]
> +      machine.succeed("${pythonEnv}/bin/python -c 'import flask'")
> +
> +      # Model symlink points into /nix/store
> +      machine.succeed("readlink -f /var/lib/comfyui/models/checkpoints/fake-checkpoint.safetensors | grep -q '^/nix/store'")
> +      # Node symlink points into /nix/store (name from passthru.comfyui.installName)
> +      machine.succeed("readlink -f /var/lib/comfyui/custom_nodes/Fake-Custom-Node | grep -q '^/nix/store'")
> +      # Frontend js is served (evidences symlinked static serving)
> +      machine.succeed("curl -s http://127.0.0.1:8188/extensions/Fake-Custom-Node/fake.js | grep -q 'console.log'")

```suggestion
      # Test that custom nodes are symlnked correctly
      machine.succeed("readlink -f /var/lib/comfyui/models/checkpoints/fake-checkpoint.safetensors | grep -q '^/nix/store'")
      machine.succeed("readlink -f /var/lib/comfyui/custom_nodes/Fake-Custom-Node | grep -q '^/nix/store'")
      machine.succeed("curl -s http://127.0.0.1:8188/extensions/Fake-Custom-Node/fake.js | grep -q 'console.log'")
```
