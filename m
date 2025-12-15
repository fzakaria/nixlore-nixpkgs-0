From: "ethernet8023" <ethernet8023@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pythonPackages.torch: cudnn runtime compilation fails - libnvrtc not in runpath
Date: Mon, 15 Dec 2025 20:16:32 +0000
Message-ID: <461334.c3657416223@nixpkgs.nixlore.dev>
In-Reply-To: <461334@nixpkgs.nixlore.dev>
References: <461334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/461334#issuecomment-3657416223
X-GitHub-Login: ethernet8023
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

my understanding is that dlopen does not use the runpath of the caller library. so, when `libcudnn.so` calls `dlopen("libnvrtc.so.12")`, 
it does not look at the runpath of `libtorch_cuda.so` nor `libcudnn.so` - so adding nvrtc to torch's runpath is a no-op and it only would work accidentally.

doing a shell with
`    export LD_LIBRARY_PATH=${pkgs.lib.getLib pkgs.cudaPackages.cuda_nvrtc}/lib:$LD_LIBRARY_PATH` would work because dlopen always checks `LD_LIBRARY_PATH`. 

so, when python imports torch,
```
python
  └── load libtorch_cuda.so
        └── load libcudnn.so
              └── dlopen("libnvrtc.so.12")
```

what we'd have to do somehow is modify *python*'s runpath, not torch's.
i'm not sure if there's a nixpkgs mechanism to patch runpaths for dlopens like this - such that if we build a `python.withPackages` that depends on a `torch` we'd automatically propagate the runpath *to the python binary*? it seems.. very sketchy.
