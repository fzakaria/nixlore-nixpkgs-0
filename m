From: "kilyanni" <kilyanni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] intel-llvm: put SYCL headers on the clang++ command line
Date: Wed, 11 Nov 2026 11:21:23 +0000
Message-ID: <583926.c6794460934@nixpkgs.nixlore.dev>
In-Reply-To: <583926@nixpkgs.nixlore.dev>
References: <583926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583926#issuecomment-6794460934
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's a failure case for `stl_wrapper`. Compiled with `clang++ -fsycl` this gives `error: SYCL kernel cannot call an undefined function without SYCL_EXTERNAL attribute` as the `stl_wrapper` isn't being pulled in to shadow the standard non-SYCL C++ functions
```c++
#include <sycl/sycl.hpp>
#include <complex>
#include <cstdlib>

int main() {
    sycl::queue{}.single_task([] { (void)std::div(7, 3); });
    sycl::queue{}.parallel_for(sycl::nd_range<1>{1, 1}, [](sycl::nd_item<1> it) {
    (void)sycl::reduce_over_group(it.get_group(), std::complex<float>{}, sycl::plus<>());
    });
}
```
