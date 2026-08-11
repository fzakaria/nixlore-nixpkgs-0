From: "mr-kitten25565" <mr-kitten25565@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/llama-swap: add declarative backends.llama-cpp option
Date: Tue, 11 Aug 2026 23:45:23 +0000
Message-ID: <549947.rc3762552812@nixpkgs.nixlore.dev>
In-Reply-To: <549947.rc3752132708@nixpkgs.nixlore.dev>
References: <549947@nixpkgs.nixlore.dev> <549947.rc3752132708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549947#discussion_r3762552812
X-GitHub-Login: mr-kitten25565
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/llama-swap.nix b/nixos/modules/services/networking/llama-swap.nix
> @@ -7,7 +7,110 @@
> [...]
> +        Number of layers to offload to the GPU (`-ngl`).
> +        Set to 0 for CPU-only inference.
> +      '';
> +    };
> +
> +    threads = lib.mkOption {
> +      type = lib.types.ints.positive;
> +      defaultText = lib.literalExpression "4";

True. Llama-cpp does hardware detection.
