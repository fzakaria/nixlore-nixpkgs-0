From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cuda-oxide: init at 0.2.1
Date: Wed, 09 Sep 2026 16:25:41 +0000
Message-ID: <561636.rc3970715839@nixpkgs.nixlore.dev>
In-Reply-To: <561636.patch.6c39e19c7f56@nixpkgs.nixlore.dev>
References: <561636@nixpkgs.nixlore.dev> <561636.patch.6c39e19c7f56@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561636#discussion_r3970715839
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cu/cuda-oxide/package.nix b/pkgs/by-name/cu/cuda-oxide/package.nix
> @@ -0,0 +1,64 @@
> [...]
> +    # requires nightly features
> +    RUSTC_BOOTSTRAP = true;
> +    CUDA_HOME = cudaHome;
> +    NIX_LDFLAGS = "-L${lib.getOutput "stubs" cudaPackages.cuda_cudart}/lib/stubs"; # fixes -lcuda not found
> +  };
> +
> +  nativeInstallCheckInputs = [ versionCheckHook ];
> +  doInstallCheck = true;

```suggestion
  doInstallCheck = true;
  
  passthru.updateScript = nix-update-script { };
```
