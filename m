From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure and help needed: `nvidia-x11` and `cudatoolkit` due to network issue with nvidia domains from China Mainland
Date: Wed, 30 Sep 2026 23:12:29 +0000
Message-ID: <568747.c5921319543@nixpkgs.nixlore.dev>
In-Reply-To: <568747@nixpkgs.nixlore.dev>
References: <568747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/568747#issuecomment-5921319543
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @levihuayuzhang,

Thank you for your issue.  While I can't answer all of your questions, I think I can help with Q1

For Question 1:
I think you can use `nixpkgs.config.rewriteURL` (https://nixos.org/manual/nixpkgs/stable/#opt-rewriteURL) to do this for you.

basically try something like:

```nix
{
  nixpkgs.config.rewriteURL = url: builtins.replaceStrings [ "nvidia.com" ] [ "nvidia.cn" ] url;
}
```
Or something similar.

And this will turn `https://developer.download.nvidia.com/compute/cuda/redist/cuda_nvcc/linux-x86_64/cuda_nvcc-linux-x86_64-12.9.86-archive.tar.xz` -> `https://developer.download.nvidia.cn/compute/cuda/redist/cuda_nvcc/linux-x86_64/cuda_nvcc-linux-x86_64-12.9.86-archive.tar.xz`

I tested with:
```
nix-repl> package = let pkgs = import ./. { config = { rewriteURL = url: builtins.replaceStrings [ "nvidia.com" ] [ "nvidia.cn" ] url; }; }; in pkgs.pkgsCuda.cudaPackages.cuda_nvcc
nix-repl> :b package
```


I'm not sure if we've discussed using `fetchurl`'s `mirrors://` feature or not. I think this might also work, but I'm not sure if the `fetchurl`  interfaces exposes the ability to set a preferred mirror or more complex logic. I'm assuming most Nixpkgs CUDA consumers are US based and therefore prefer the US mirrors.
