From: "danielfullmer" <danielfullmer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ctranslate2: don't set default nvcc arch flags
Date: Mon, 29 Jun 2026 17:03:47 +0000
Message-ID: <536525.c4835085030@nixpkgs.nixlore.dev>
In-Reply-To: <536525@nixpkgs.nixlore.dev>
References: <536525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536525#issuecomment-4835085030
X-GitHub-Login: danielfullmer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

They use the deprecated FindCuda cmake module, specifically the cuda_select_nvcc_arch_flags() described here: https://cmake.org/cmake/help/latest/module/FindCUDA.html

https://github.com/OpenNMT/CTranslate2/blob/e23a925508612a754e46242cb07a6c84bef56521/CMakeLists.txt#L541

As far as I can see, the format cuda_select_nvcc_arch_flags() accepts doesn't match any currently available thing under `flags.*`.   `cmakeCudaArchitecturesString` is for `CMAKE_CUDA_ARCHITECTURES`, which is slightly different than `cuda_select_nvcc_arch_flags`.  I could try to come up with some logic to set cuda_select_nvcc_arch_flags correctly, but since it's deprecated, I didn't want to put too much unnecessary effort into it if it's going away.

By the way, is there a standard for when/if we should set the CUDA architectures in build systems? Is it just if it's convenient and someone remembers to? Or are you trying to be more complete?
