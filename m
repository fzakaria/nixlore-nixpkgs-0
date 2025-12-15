From: "joostn" <joostn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] rocmPackages: 6.4.3 -> 7.0.2
Date: Mon, 15 Dec 2025 08:27:28 +0000
Message-ID: <469378.rc2618448869@nixpkgs.nixlore.dev>
In-Reply-To: <469378@nixpkgs.nixlore.dev>
References: <469378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469378#discussion_r2618448869
X-GitHub-Login: joostn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torch/source/default.nix b/pkgs/development/python-modules/torch/source/default.nix
> @@ -307,6 +309,16 @@ buildPythonPackage.override { inherit stdenv; } rec {
>      ./fix-cmake-cuda-toolkit.patch
>      ./nvtx3-hpp-path-fix.patch
>    ]
> +  ++ lib.optionals (rocmSupport && (lib.versionAtLeast rocmPackages.clr.version "7.0")) [

```
  ++ lib.optionals (rocmSupport && (lib.versionAtLeast rocmPackages.clr.version "7.0") && (lib.versionOlder version "2.9")) [
    (fetchpatch {
      # [ROCm] Remove use of warpsize on host-side compilation
      # Required for ROCm 7.x compat
      name = "pytorch-rocm-remove-host-warpsize.patch";
      url = "https://github.com/pytorch/pytorch/commit/04bd7e6850e8efec77994963ffee87549555b9c3.patch";
      hash = "sha256-riBj5kongM9bWvStl8tzifuqX/jlsGmiaKTno14IgJE=";
    })
  ]
```
