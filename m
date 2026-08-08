From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/comfyui: add declarative custom node support; comfyui-custom-nodes.comfyui-crystools: init at 1.26.0
Date: Sat, 08 Aug 2026 18:02:28 +0000
Message-ID: <550095.rc3741264449@nixpkgs.nixlore.dev>
In-Reply-To: <550095.patch.053297ca6f8f@nixpkgs.nixlore.dev>
References: <550095@nixpkgs.nixlore.dev> <550095.patch.053297ca6f8f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550095#discussion_r3741264449
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260808180228.7dQK03SxKf28utQvkNoReiczMNOEfLzsgRaHYelHfvw@z>

> diff --git a/nixos/tests/comfyui.nix b/nixos/tests/comfyui.nix
> @@ -0,0 +1,134 @@
> [...]
> +    let
> +      # Reconstruct the module's package override to inspect the resulting pythonEnv
> +      # (the module itself does not expose the overridden package via config).
> +      pythonEnv =
> +        (nodes.machine.config.services.comfyui.package.override {
> +          extraPackages = nodes.machine.config.services.comfyui.extraPackages;
> +        }).pythonEnv;
> +    in

Than we should expose that instead.
