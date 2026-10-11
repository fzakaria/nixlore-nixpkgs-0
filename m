From: "anund" <anund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.comfy-kitchen: add rocm build support
Date: Sun, 11 Oct 2026 15:16:33 +0000
Message-ID: <562637.rc4242079178@nixpkgs.nixlore.dev>
In-Reply-To: <562637.rc4241908279@nixpkgs.nixlore.dev>
References: <562637@nixpkgs.nixlore.dev> <562637.rc4241908279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562637#discussion_r4242079178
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

Normally nixpkgs defines the valid list of rocm gpuTargets through `rocmPackages.clr.gpuTargets`. That list is [partial](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/rocm-modules/clr/default.nix#L242-L271) but larger than comfy-kitchens supported list and what the rest of rocm code gens from. 

An alternative to this list would be to:
- accept a new parameter: `gpuTargets ?  torch.rocmPackages.clr.localGpuTargets or [ ]`
- not set `COMFY_HIP_ARCHS` rather than warn when empty
- rely on `comfy-kitchen` to build all arches when nothing is specified (which it does atm)
- let the build fail for the user that sets and invalid value
