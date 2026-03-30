From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.deep-ep: init at 1.2.1
Date: Mon, 30 Mar 2026 22:20:20 +0000
Message-ID: <505029.rc3012476614@nixpkgs.nixlore.dev>
In-Reply-To: <505029.patch.fb9f4fc9ddbf@nixpkgs.nixlore.dev>
References: <505029@nixpkgs.nixlore.dev> <505029.patch.fb9f4fc9ddbf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505029#discussion_r3012476614
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/deep-ep/default.nix b/pkgs/development/python-modules/deep-ep/default.nix
> @@ -0,0 +1,114 @@
> [...]
> +        if disableSm90Features then
> +          lib.warn ''
> +            python3Packages.deepep: Disabling SM90 features as the provided `cudaCapabilities` list include '${minCudaCapability}'
> +          '' "1"
> +        else
> +          "0";
> +
> +      CUDA_HOME = symlinkJoin {

It seems for the majority of packages CUDA_HOME points directly to nvcc, with the rest in buildInputs? Looks cleaner that way.
