From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages: fix regression, propagating too much
Date: Sat, 01 Nov 2025 03:25:14 +0000
Message-ID: <457424.c3475636394@nixpkgs.nixlore.dev>
In-Reply-To: <457424@nixpkgs.nixlore.dev>
References: <457424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457424#issuecomment-3475636394
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Janrupf for the hash part:)
```console
$ onnxruntime=$(nix build --no-link -f "<nixpkgs>" -I nixpkgs=flake:github:SomeoneSerge/nixpkgs/fix/cuda13/firefox --arg config '{ cudaSupport = true; cudaCapabilities = [ "8.9" ]; allowUnfree = true; }' onnxruntime --print-out-paths)
$ nix-store --query --references "$onnxruntime" | grep nvcc
$ nix-store --query --requisites "$onnxruntime" | grep nvcc
/nix/store/a9d5nqjvd81kq3rxpch647xxasvfvvpi-cuda12.8-cuda_nvcc-12.8.93
```
