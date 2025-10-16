From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.bitsandbytes: 0.47.0 -> 0.48.1, support rocm
Date: Thu, 16 Oct 2025 21:26:51 +0000
Message-ID: <443210.rc2437505626@nixpkgs.nixlore.dev>
In-Reply-To: <443210.patch.480f7a5408df@nixpkgs.nixlore.dev>
References: <443210@nixpkgs.nixlore.dev> <443210.patch.480f7a5408df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443210#discussion_r2437505626
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/bitsandbytes/default.nix b/pkgs/development/python-modules/bitsandbytes/default.nix
> @@ -1,27 +1,43 @@
> [...]
>  let
>    pname = "bitsandbytes";
> -  version = "0.47.0";
> +  version = "0.48.1";
> +
> +  brokenConditions = lib.attrsets.filterAttrs (_: cond: cond) {
> +    "CUDA and ROCm are mutually exclusive" = cudaSupport && rocmSupport;
> +    "CUDA is not targeting Linux" = cudaSupport && !stdenv.hostPlatform.isLinux;

```suggestion
    "CUDA is only available for Linux" = cudaSupport && !stdenv.hostPlatform.isLinux;
```
