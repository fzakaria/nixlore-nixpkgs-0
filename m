From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.skl2onnx: 1.19.1 -> 1.20.0
Date: Thu, 02 Apr 2026 09:35:18 +0000
Message-ID: <505944.rc3026973720@nixpkgs.nixlore.dev>
In-Reply-To: <505944.patch.9f39b8ec3865@nixpkgs.nixlore.dev>
References: <505944@nixpkgs.nixlore.dev> <505944.patch.9f39b8ec3865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505944#discussion_r3026973720
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/skl2onnx/default.nix b/pkgs/development/python-modules/skl2onnx/default.nix
> @@ -7,21 +7,34 @@
> [...]
>    onnxruntime,
>    pandas,
>    unittestCheckHook,
>  }:
>  
> -buildPythonPackage rec {
> +let
> +  onnx-ml = onnx.override {

cant override packages for python modules as they get propagated and it will introduce a clash

```
 Found duplicated packages in closure for dependency 'onnx':
       >   onnx 1.20.1 (/nix/store/9x9zbnn1gfjfban2q8agrafc3z8p0ig9-python3.13-onnx-1.20.1)
       >     dependency chain:
       >       this derivation: /nix/store/v84006gy9qzgdpq0f6lzil9im1ygpr2v-python3.13-onnxmltools-1.16.0
       >       ...depending on: /nix/store/9x9zbnn1gfjfban2q8agrafc3z8p0ig9-python3.13-onnx-1.20.1
       >   onnx 1.20.1 (/nix/store/29hdrcr3rlg11fkgfb60j0qpqp2p2j3k-python3.13-onnx-1.20.1)
       >     dependency chain:
       >       this derivation: /nix/store/v84006gy9qzgdpq0f6lzil9im1ygpr2v-python3.13-onnxmltools-1.16.0
       >       ...depending on: /nix/store/d8qd33ii5fp0h7ndi1yrjx9rll6xf7yl-python3.13-skl2onnx-1.20.0
       >       ...depending on: /nix/store/29hdrcr3rlg11fkgfb60j0qpqp2p2j3k-python3.13-onnx-1.20.1
       >
```
