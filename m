From: "samiser" <samiser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages.setupCudaHook: include nvcc in CUDAToolkit_ROOT
Date: Sat, 25 Jul 2026 14:10:28 +0000
Message-ID: <545542.c5078792482@nixpkgs.nixlore.dev>
In-Reply-To: <545542@nixpkgs.nixlore.dev>
References: <545542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545542#issuecomment-5078792482
X-GitHub-Login: samiser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see your point, but I would say a few things:
1. the cmake change requires that `CUDAToolkit_ROOT` contains `bin/nvcc` so as long as `CUDAToolkit_ROOT` is being set something like this will have to be done i think. Alternatively the hook could not set the variable or a cmake patch could be used to change the behaviour, maybe those seem better? Again I don't have much context on these packages
2. it's a fairly bounded change, the nvcc root is appended after the host entries and the list is searched in order, so host packages still win for anything they provide
3. I think this is acceptable at the very least as a temporary fix to get everything building again while a more correct solution is worked on, which given how many broken packages there are it seems worth doing
