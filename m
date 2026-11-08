From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brlcad: fix cuda build
Date: Sun, 08 Nov 2026 22:30:12 +0000
Message-ID: <585028.rc4508066799@nixpkgs.nixlore.dev>
In-Reply-To: <585028.patch.e686890b0ff9@nixpkgs.nixlore.dev>
References: <585028@nixpkgs.nixlore.dev> <585028.patch.e686890b0ff9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585028#discussion_r4508066799
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/br/brlcad/package.nix b/pkgs/by-name/br/brlcad/package.nix
> @@ -39,7 +39,10 @@
> [...]
>  
>    # build options
> +  config,
>    enableQt ? false,
> +  cudaSupport ? config.cudaSupport,
> +  cudaPackages,
>  }:
>  let

```suggestion
let
  effectiveStdenv = if cudaSupport then cudaPackages.backendStdenv else stdenv;
  
```
