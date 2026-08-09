From: "knightfemale" <knightfemale@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/comfyui: add declarative custom node support; comfyui-custom-nodes.comfyui-crystools: init at 1.26.0
Date: Sun, 09 Aug 2026 06:03:31 +0000
Message-ID: <550095.rc3742835869@nixpkgs.nixlore.dev>
In-Reply-To: <550095.rc3741282527@nixpkgs.nixlore.dev>
References: <550095@nixpkgs.nixlore.dev> <550095.rc3741282527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550095#discussion_r3742835869
X-GitHub-Login: knightfemale
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/comfyui.nix b/nixos/modules/services/misc/comfyui.nix
> @@ -6,13 +6,77 @@
> [...]
> +      acceleration = lib.mkOption {
> +        type = lib.types.nullOr (
> +          lib.types.enum [
> +            "cpu"
> +            "cuda"
> +          ]
> +        );
> +        default = null;

Thanks for the suggestion. I've updated the default to follow nixpkgs.config.cudaSupport, in the form:
default = if config.nixpkgs.config.cudaSupport then "cuda" else "cpu";
Because the acceleration option is an enum rather than a bool, I translate the boolean into the matching enum value. This keeps the intent (default follows the global CUDA setting) while satisfying the enum type.
