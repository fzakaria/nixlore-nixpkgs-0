From: "anund" <anund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.comfy-kitchen: add rocm build support
Date: Sun, 11 Oct 2026 15:03:01 +0000
Message-ID: <562637.rc4242038016@nixpkgs.nixlore.dev>
In-Reply-To: <562637.rc4241908279@nixpkgs.nixlore.dev>
References: <562637@nixpkgs.nixlore.dev> <562637.rc4241908279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562637#discussion_r4242038016
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/comfy-kitchen/default.nix b/pkgs/development/python-modules/comfy-kitchen/default.nix
> @@ -4,16 +4,49 @@
> [...]
> +    "gfx1103"
> +    "gfx1150"
> +    "gfx1151"
> +    "gfx1152"
> +    "gfx1153"
> +    "gfx1200"
> +    "gfx1201"
> +  ];

Do you mean build time? These toggle code gen as part of the build. Pick 1 ~card get only one set of code gen and save some build time. (normally as part of setting [rocmPackages.clr.localGpuTargets](https://lunnova.dev/articles/nixos-nixpkgs-rocm-usage/)) 

For reference code that generates the build error is [here](https://github.com/Comfy-Org/comfy-kitchen/blob/be9985bf2977133fb5a48aac4a9df8b6760194c8/setup.py#L561), the code generating the valid list is [here](https://github.com/Comfy-Org/comfy-kitchen/blob/be9985bf2977133fb5a48aac4a9df8b6760194c8/setup.py#L310-L332) and it references this [file](https://github.com/Comfy-Org/comfy-kitchen/blob/be9985bf2977133fb5a48aac4a9df8b6760194c8/comfy_kitchen/backends/hip/architectures.json).
