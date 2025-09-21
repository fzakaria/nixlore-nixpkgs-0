From: "adrian-gierakowski" <adrian-gierakowski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/99] cudaPackages: build redists from manifests and add CUDA 13
Date: Sun, 21 Sep 2025 07:31:28 +0000
Message-ID: <437723.rc2366035407@nixpkgs.nixlore.dev>
In-Reply-To: <437723.rc2361011957@nixpkgs.nixlore.dev>
References: <437723@nixpkgs.nixlore.dev> <437723.rc2361011957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437723#discussion_r2366035407
X-GitHub-Login: adrian-gierakowski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/config.nix b/pkgs/top-level/config.nix
> @@ -311,6 +357,8 @@ in
>      warnings = optionals config.warnUndeclaredOptions (
>        mapAttrsToList (k: v: "undeclared Nixpkgs option set: config.${k}") config._undeclared or { }
>      );
> +
> +    allowlistedLicenses = lib.mkIf config.cudaSupport cudaLicenses;

> It would be explicit given the licenses accepted are documented in the description of the cudaSupport option.

Maybe option should be named unfreeCudaSupport to make it obvious without having to read the docs
