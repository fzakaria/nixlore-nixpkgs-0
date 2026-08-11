From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.cupy: 14.0.1 -> 14.1.1
Date: Tue, 11 Aug 2026 15:23:47 +0000
Message-ID: <551032.rc3759289813@nixpkgs.nixlore.dev>
In-Reply-To: <551032.patch.8b1d9199ece3@nixpkgs.nixlore.dev>
References: <551032@nixpkgs.nixlore.dev> <551032.patch.8b1d9199ece3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551032#discussion_r3759289813
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/deepspeed/default.nix b/pkgs/development/python-modules/deepspeed/default.nix
> @@ -2,60 +2,106 @@
> [...]
> +    torch
>    ];
>  
> +  # `deepspeed.ops.transformer.inference.triton` creates its autotune cache directory
> +  # (`$TRITON_HOME`, defaulting to `$HOME/.triton`) at import time.
> +  preBuild = ''
> +    export TRITON_HOME=$(mktemp -d)
> +  '';

`writableTmpDirAsHomeHook`?
