From: "anund" <anund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rocmPackages.aotriton: 0.11.1b -> 0.12b (fix rocm torch builds)
Date: Sun, 20 Sep 2026 04:01:11 +0000
Message-ID: <562330.rc4056050910@nixpkgs.nixlore.dev>
In-Reply-To: <562330.rc3991256651@nixpkgs.nixlore.dev>
References: <562330@nixpkgs.nixlore.dev> <562330.rc3991256651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562330#discussion_r4056050910
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/rocm-modules/aotriton/default.nix b/pkgs/development/rocm-modules/aotriton/default.nix
> @@ -37,13 +37,13 @@ let
> [...]
>      owner = "ROCm";
>      repo = "aotriton";
>      tag = finalAttrs.version;
> -    hash = "sha256-F7JjyS+6gMdCpOFLldTsNJdVzzVwd6lwW7+V8ZOZfig=";
> +    hash = "sha256-zH4hsUczFpaok3CXCjhgFt7kDmvfPRHUBf2kpUegeOc=";
>      leaveDotGit = true;
>      # fetch all submodules except unused triton submodule that is ~500MB
>      postFetch = ''

Possibly, which src makes the most sense?

0.1.11 - [torch/srcs src-aiter](https://github.com/NixOS/nixpkgs/blob/43da2fe0fddd5b4002873aaa7c3d3d70778ba472/pkgs/development/python-modules/torch/source/src.nix#L12) and the reference used by [upstream](https://github.com/ROCm/aotriton/blob/0.12b/third_party/aiter.txt)
0.1.11.post1 - [python3Packages.amd-aiter](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/development/python-modules/amd-aiter/default.nix#L46)
0.1.22 - [torch/srcs  src_aiter_flash-attention](https://github.com/NixOS/nixpkgs/blob/43da2fe0fddd5b4002873aaa7c3d3d70778ba472/pkgs/development/python-modules/torch/source/src.nix#L18)
