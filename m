From: "hoh" <hoh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.unsloth: add CUDA tests using GPU
Date: Mon, 15 Sep 2025 15:31:38 +0000
Message-ID: <441728.rc2349389454@nixpkgs.nixlore.dev>
In-Reply-To: <441728.rc2338118745@nixpkgs.nixlore.dev>
References: <441728@nixpkgs.nixlore.dev> <441728.rc2338118745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441728#discussion_r2349389454
X-GitHub-Login: hoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/unsloth/default.nix b/pkgs/development/python-modules/unsloth/default.nix
> @@ -112,19 +127,22 @@ buildPythonPackage rec {
>        cudaPackages312 = cudaPackages.overrideScope (final: prev: {
>          python3Packages = python.pkgs;

Should I simply remove this limitation and use the default Python? Users may see the following errors when using Python 3.13:

```
       error: tensorflow-bin: unsupported configuration: x86_64-linux_313_gpu
```
