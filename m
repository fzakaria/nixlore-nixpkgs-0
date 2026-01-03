From: "al3xtjames" <al3xtjames@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: zfp with cuda, a dependency of freecad
Date: Sat, 03 Jan 2026 23:06:37 +0000
Message-ID: <475536.c3707432061@nixpkgs.nixlore.dev>
In-Reply-To: <475536@nixpkgs.nixlore.dev>
References: <475536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/475536#issuecomment-3707432061
X-GitHub-Login: al3xtjames
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It is incorrect to manually specify CUDA capabilities. You should use one of the attributes available through cudaPackages.flags for that.

There's a commit in the staging branch which updates CMakeLists.txt to use `CMAKE_CUDA_ARCHITECTURES` (instead of hardcoding `CUDA_NVCC_FLAGS`): https://github.com/llnl/zfp/commit/644eb73d1d59965d6ff5c68cafdd762e75693872

I think we should be able to drop `CMAKE_CUDA_FLAGS` if we backport this.
