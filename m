From: "moeleak" <moeleak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ollama: use merged CUDA toolkit root
Date: Fri, 31 Jul 2026 15:51:04 +0000
Message-ID: <547689.c5144799068@nixpkgs.nixlore.dev>
In-Reply-To: <547689@nixpkgs.nixlore.dev>
References: <547689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547689#issuecomment-5144799068
X-GitHub-Login: moeleak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, you're right — I missed #545542.

I traced the failure to the nixpkgs revision used by my server (`0465e759edc1`). That revision contains the CMake 4.3.4 update (`61f11947c9c7`), but not `7990e968cb8d`, so its old `setupCudaHook` constructs `CUDAToolkit_ROOT` without the native `nvcc` path. With CMake 4.3.4, toolkit discovery then stops instead of falling back to `PATH`. Setting the merged root was only a workaround for that revision.

Current master already has the general fix. I've backported `7990e968cb8d` to my `nixos-unstable` fork as `58f3ba67ec47` and updated my flake lock. Closing this as redundant. Thanks for pointing me to the hotfix.
