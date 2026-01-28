From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] intel-llvm: init at unstable-2025-11-14
Date: Wed, 28 Jan 2026 17:37:59 +0000
Message-ID: <470035.rc2737766637@nixpkgs.nixlore.dev>
In-Reply-To: <470035.rc2737765231@nixpkgs.nixlore.dev>
References: <470035@nixpkgs.nixlore.dev> <470035.rc2737765231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470035#discussion_r2737766637
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/intel-llvm/unified-runtime.nix b/pkgs/by-name/in/intel-llvm/unified-runtime.nix
> @@ -0,0 +1,188 @@
> [...]
> +    cudatoolkit_joined
> +  ]
> +  ++ lib.optionals levelZeroSupport [
> +    level-zero
> +    intel-compute-runtime
> +  ];
> +
> +  nativeCheckInputs = lib.optionals finalAttrs.doCheck [

Yes, `nativeCheckInputs` only gets included when `doCheck` is enabled.
