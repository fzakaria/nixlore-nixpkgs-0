From: "abkein" <abkein@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rocmPackages.aotriton: fix build with Triton 3.9
Date: Wed, 18 Nov 2026 01:48:28 +0000
Message-ID: <589629.rc4608215688@nixpkgs.nixlore.dev>
In-Reply-To: <589629.patch.ce71e9daad3f@nixpkgs.nixlore.dev>
References: <589629@nixpkgs.nixlore.dev> <589629.patch.ce71e9daad3f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589629#discussion_r4608215688
X-GitHub-Login: abkein
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/rocm-modules/aotriton/default.nix b/pkgs/development/rocm-modules/aotriton/default.nix
> @@ -67,6 +67,7 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    patches = [
>      ./aiter-no-git-checkout.patch
> +    ./triton-3.9-composed-tensors.patch

It's preferable to fetch already merged upstream patches ([README#Fetching patches](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#fetching-patches)):
```suggestion
    (fetchpatch2 {
      name = "triton-3.9-composed-tensors.patch";
      url = "https://github.com/ROCm/aotriton/commit/ab24ced82e999dfaf05dfee46f6da50ca2c0561f.patch?full_index=1";
      hash = "sha256-Pj+OD1v3MrLqRm7j4pKboSqTvJUCcUF2+UU7gpOk2Bg=";
    })
```
