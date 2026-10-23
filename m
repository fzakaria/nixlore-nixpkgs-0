From: "svistoi" <svistoi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openvino: fixed pybind11 dependency
Date: Fri, 23 Oct 2026 17:51:18 +0000
Message-ID: <576186.rc4362602930@nixpkgs.nixlore.dev>
In-Reply-To: <576186.rc4361712914@nixpkgs.nixlore.dev>
References: <576186@nixpkgs.nixlore.dev> <576186.rc4361712914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576186#discussion_r4362602930
X-GitHub-Login: svistoi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openvino/package.nix b/pkgs/by-name/op/openvino/package.nix
> @@ -36,11 +36,14 @@ let
> [...]
> +  # pybind11 3.0.2 submodule submodule.  nixpkgs' newer pybind11 3.1.0 change
> +  # overload resolution for ov.Tensor(type, shape), breaking
> +  # conditional_keep_alive .
>    python = python3Packages.python.withPackages (
>      ps: with ps; [
>        cython
>        distutils
> -      pybind11

updated in [d5d7999](https://github.com/NixOS/nixpkgs/pull/576186/commits/d5d7999415e88198e1d446394b04cf386c2f0618).  

I'll post an update when I tested the changes (building takes a while)
