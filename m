From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yafu: init at 3.0
Date: Thu, 19 Feb 2026 20:13:00 +0000
Message-ID: <463065.rc2829938576@nixpkgs.nixlore.dev>
In-Reply-To: <463065.patch.5020bee449be@nixpkgs.nixlore.dev>
References: <463065@nixpkgs.nixlore.dev> <463065.patch.5020bee449be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463065#discussion_r2829938576
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ya/yafu/package.nix b/pkgs/by-name/ya/yafu/package.nix
> @@ -0,0 +1,147 @@
> [...]
> +  ];
> +
> +  buildInputs = [
> +
> +    (gmp.override { withStatic = true; })
> +  ]
> +  ++ lib.optional enableCuda cudaPackages.cuda_cudart
> +  ++ lib.optional (!disableZlib) zlib;

```suggestion
  ++ lib.optionals enableCuda [ 
    cudaPackages.cuda_cudart
  ]
  ++ lib.optionals (!disableZlib) [
    zlib
  ];
```
