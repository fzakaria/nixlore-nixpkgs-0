From: "jfietz" <jfietz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: ucx-1.19.0
Date: Wed, 12 Nov 2025 02:26:46 +0000
Message-ID: <459635.c3519595392@nixpkgs.nixlore.dev>
In-Reply-To: <459635@nixpkgs.nixlore.dev>
References: <459635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/459635#issuecomment-3519595392
X-GitHub-Login: jfietz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Missed detail in my original 
I believe I found the reason. A missed edit in https://github.com/NixOS/nixpkgs/commit/1fceb96ffabc6477d86989160c9bd80e60386402 broke the package 

The main error is: `configure: error: CUDA support is requested but cuda packages cannot be found. `

The TODO from the packages.nix in the above commit says: 
```
# When strictDeps is enabled, cuda_nvcc is required as the argument to --with-cuda in configureFlags [...]   
# This is odd, especially given `cuda_runtime.h` is provided by `cuda_cudart.dev`, which is already in `buildInputs`.
```

`strictDeps` was enabled, but the  `--with-cuda` wasn't changed and still refers [to cudart, not nvcc](https://github.com/NixOS/nixpkgs/blob/b6a8526db03f735b89dd5ff348f53f752e7ddc8e/pkgs/by-name/uc/ucx/package.nix#L104).


Proposed fix in https://github.com/NixOS/nixpkgs/pull/460835
