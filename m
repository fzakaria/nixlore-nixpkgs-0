From: "Redhawk18" <Redhawk18@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: cuda_compat
Date: Tue, 17 Feb 2026 19:31:35 +0000
Message-ID: <491419.c3916694821@nixpkgs.nixlore.dev>
In-Reply-To: <491419@nixpkgs.nixlore.dev>
References: <491419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/491419#issuecomment-3916694821
X-GitHub-Login: Redhawk18
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I read the docs and I still don't know what you're referring to. I know compat is a jetson only library, but its getting added to the flake by another package. It seems that any cuda package adds it and I'm using a 3090ti so I still have supported hardware.

Please see this, I haven't added any of these packages.
```
error: Cannot build '/nix/store/x6z2fh79v1l3ym3f5sqcc9s8q12bvajv-auto-add-cuda-compat-runpath-hook.drv'.
       ...
error: Cannot build '/nix/store/y90b7yg0jcdkzip8pkncbvmsdb3dn284-cuda13.0-cuda_cudart-13.0.96.drv'.
       ...
error: Cannot build '/nix/store/8dv40112nqb4dz9frbwwbzcp1inhm8zr-cuda-merged-13.0.drv'.
       ...
error: Cannot build '/nix/store/widk9zlh2mnwfyyzsw0qr1paq5pksndd-devenv-shell-env.drv'.
       ...
```

Neither cuda compat or cuda cudart are listed either here.
```nix
[
  cuda.cudatoolkit
  cuda.cuda_nvcc
  cuda.cudnn
  cuda.libcublas
  cuda.nccl

]

''
  export CUDA_PATH=${cuda.cudatoolkit}
  export CUDA_HOME=${cuda.cudatoolkit}

  export LD_LIBRARY_PATH="/run/opengl-driver/lib:${cuda.nccl}/lib:${cuda.cudatoolkit}/lib:${pkgs.ncurses5}/lib:$LD_LIBRARY_PATH"
  export CPATH="${cuda.nccl}/include:${cuda.cudatoolkit}/include:$CPATH"
  export LIBRARY_PATH="${cuda.nccl}/lib:${cuda.cudatoolkit}/lib:$LIBRARY_PATH"

''
```

It seems like the parent cuda package `cuda-merged` is requiring it.
