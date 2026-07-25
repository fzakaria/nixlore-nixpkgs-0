From: "samiser" <samiser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: openimagedenoise
Date: Sat, 25 Jul 2026 00:03:50 +0000
Message-ID: <545409.c5075709959@nixpkgs.nixlore.dev>
In-Reply-To: <545409@nixpkgs.nixlore.dev>
References: <545409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/545409#issuecomment-5075709959
X-GitHub-Login: samiser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can fix this with a local overlay (adding nvcc to CUDAToolkit_ROOT so cmake can find it):
```
pkgs.openimagedenoise.overrideAttrs (old: {
  preConfigure = (old.preConfigure or "") + ''
    export CUDAToolkit_ROOT="${pkgs.lib.getBin pkgs.cudaPackages.cuda_nvcc}"
  '';
})
```
@typedrat correctly identified and explained the issue so I wont do that again but there's a bit more context on why this override works here https://github.com/NixOS/nixpkgs/issues/544701#issuecomment-5075512403
