From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [Backport release-26.05] {ungoogled-,}chromium,chromedriver: 154.0.8037.97 -> 155.0.8059.39
Date: Thu, 08 Oct 2026 22:45:45 +0000
Message-ID: <571753.c6070555305@nixpkgs.nixlore.dev>
In-Reply-To: <571753@nixpkgs.nixlore.dev>
References: <571753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571753#issuecomment-6070555305
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The following build failure exclusive to `chromium` on `aarch64-linux` is blocking this PR from getting merged:

~~~
[48126/57357] LINK ./code_cache_generator
FAILED: [code=1] code_cache_generator
"python3" "../../build/toolchain/gcc_link_wrapper.py" --output="./code_cache_generator" -- clang++ [...]
ld.lld: error: undefined symbol: __arm_get_current_vg
>>> referenced by scale_sme.cc
>>>               obj/third_party/libyuv/code_cache_generator.lto.libyuv_sme.a(scale_sme.o at 260).o:(ScaleRowDown2_SME)
>>> referenced by scale_sme.cc
>>>               obj/third_party/libyuv/code_cache_generator.lto.libyuv_sme.a(scale_sme.o at 260).o:(ScaleRowDown2_16_SME)
>>> referenced by scale_sme.cc
>>>               obj/third_party/libyuv/code_cache_generator.lto.libyuv_sme.a(scale_sme.o at 260).o:(ScaleRowDown2Linear_SME)
>>> referenced 43 more times
clang++: error: linker command failed with exit code 1 (use -v to see invocation)
~~~
