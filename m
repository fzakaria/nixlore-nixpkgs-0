From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.deep-ep: init at 1.2.1
Date: Mon, 30 Mar 2026 22:29:43 +0000
Message-ID: <505029.rc3012505093@nixpkgs.nixlore.dev>
In-Reply-To: <505029.rc3012476614@nixpkgs.nixlore.dev>
References: <505029@nixpkgs.nixlore.dev> <505029.rc3012476614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505029#discussion_r3012505093
X-GitHub-Login: GaetanLepage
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

In this case it doesn't work unfortunately. It looks for those libraries in `CUDA_HOME` directly.
