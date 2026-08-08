From: "thefossguy" <thefossguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.nccl4py: init at 0.3.0
Date: Sat, 08 Aug 2026 09:53:51 +0000
Message-ID: <550442.rc3740454263@nixpkgs.nixlore.dev>
In-Reply-To: <550442.rc3740451865@nixpkgs.nixlore.dev>
References: <550442@nixpkgs.nixlore.dev> <550442.rc3740451865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550442#discussion_r3740454263
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nccl4py/default.nix b/pkgs/development/python-modules/nccl4py/default.nix
> @@ -0,0 +1,97 @@
> [...]
> +
> +  env = {
> +    CUDA_HOME = symlinkJoin {
> +      # `${sourceRoot}/setup.py` insists on reading only from
> +      # $CUDA_HOME/include
> +      name = "cuda-redist";
> +      paths = [ (lib.getInclude cudaPackages.cuda_cudart) ];
> +    };

Huh, I didn't know about this.
