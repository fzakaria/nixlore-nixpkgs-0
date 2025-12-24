From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.torchao, python3Packages.torchtune: disable tests that fail on darwin, adopt
Date: Wed, 24 Dec 2025 09:17:58 +0000
Message-ID: <471546.rc2645226051@nixpkgs.nixlore.dev>
In-Reply-To: <471546.patch.5f095d936ef8@nixpkgs.nixlore.dev>
References: <471546@nixpkgs.nixlore.dev> <471546.patch.5f095d936ef8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471546#discussion_r2645226051
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torchao/default.nix b/pkgs/development/python-modules/torchao/default.nix
> @@ -176,24 +176,39 @@ buildPythonPackage rec {
> [...]
>      "test_int8_weight_only_quant_with_freeze_2_cpu"
> +
> +    # Illegal instruction in subclass_4bit.py::dequantize
> +    "test_subclass_slice"
>    ];
>  
> -  disabledTestPaths = lib.optionals (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64) [
> +  disabledTestPaths = lib.optionals (stdenv.hostPlatform.isDarwin) [

```suggestion
  disabledTestPaths = lib.optionals stdenv.hostPlatform.isDarwin [
```
nit.
