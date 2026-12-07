From: "randomizedcoder" <randomizedcoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vllm: fix build on aarch64-linux
Date: Mon, 07 Dec 2026 17:55:54 +0000
Message-ID: <598815.c7491139445@nixpkgs.nixlore.dev>
In-Reply-To: <598815@nixpkgs.nixlore.dev>
References: <598815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598815#issuecomment-7491139445
X-GitHub-Login: randomizedcoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested on Apple M5 and there is an issue. Crash is on CPUs without bf16, when running a build made on the M5.  I haven't tried on older ARMs like Pi4, but this generally should be tested on a wider range of ARM devices.

```
       # Ignore the python version check because it hard-codes minor versions and
       # lags behind `ray`'s python interpreter support
       + ''
  +      substituteInPlace cmake/cpu_extension.cmake \
  +        --replace-fail 'find_isa(''${CPUINFO} "bf16" ARM_BF16_FOUND)' "" \
  +        --replace-fail 'find_isa(''${CPUINFO} "i8mm" ARM_I8MM_FOUND)' ""
         substituteInPlace CMakeLists.txt \
           --replace-fail \
             'set(PYTHON_SUPPORTED_VERSIONS' \
```
