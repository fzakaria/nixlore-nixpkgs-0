From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pythonPackages.torch: cudnn runtime compilation fails - libnvrtc not in runpath
Date: Wed, 10 Dec 2025 23:40:37 +0000
Message-ID: <461334.c3639388571@nixpkgs.nixlore.dev>
In-Reply-To: <461334@nixpkgs.nixlore.dev>
References: <461334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/461334#issuecomment-3639388571
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```
> 3043400:	find library=libnvrtc.so [0]; searching
> ...
> 3043400:	 search path=/nix/store/rdj62gf4zjpwj5ffxdq5ql0gk3piq09w-zlib-1.3.1/lib:/nix/store/fly29nz0gwiww48y76myy0mimv12wz5w-gcc-14.3.0-lib/lib:/nix/store/l1q4cdis5blgij8ac1cwwmxgm4kl62ab-gcc-14.3.0-libgcc/lib:/nix/store/sqdpvh996bxbpg93pjp4zbaw3a8j6lza-cuda12.8-cudnn-9.13.0.50-lib/lib		(RUNPATH from file /nix/store/40cy5bxldrc86hr493j1na3vpg5qyj44-python3-3.13.9-env/lib/python3.13/site-packages/torch/lib/libtorch_global_deps.so)
> ```


The bit I was looking for is `RUNPATH from file /nix/store/.../lib/python3.13/site-packages/torch/lib/libtorch_global_deps.so`. This should have contained the nvrtc directory and it doesn't
