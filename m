From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/comfyui: add declarative custom node support; comfyui-custom-nodes.comfyui-crystools: init at 1.26.0
Date: Sat, 08 Aug 2026 18:02:45 +0000
Message-ID: <550095.rc3741264880@nixpkgs.nixlore.dev>
In-Reply-To: <550095.patch.053297ca6f8f@nixpkgs.nixlore.dev>
References: <550095@nixpkgs.nixlore.dev> <550095.patch.053297ca6f8f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550095#discussion_r3741264880
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260808180245.9pJXOeLlV6rqrEATAVi3qy2K3hJubBPgEgmqoVzkZJI@z>

> diff --git a/nixos/tests/comfyui.nix b/nixos/tests/comfyui.nix
> @@ -0,0 +1,134 @@
> [...]
> +          extraPackages = nodes.machine.config.services.comfyui.extraPackages;
> +        }).pythonEnv;
> +    in
> +    ''
> +      start_all()
> +      machine.wait_for_unit("comfyui.service")
> +      # acceleration = "cpu" injects --cpu into the server args
> +      machine.succeed("systemctl cat comfyui | grep -q -- '--cpu'")

```suggestion
```
It would crash without that, right?
