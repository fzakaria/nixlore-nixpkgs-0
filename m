From: "sebschmi" <sebschmi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3Packages.numpy: SIGILL without SSE4.2
Date: Mon, 09 Mar 2026 09:45:03 +0000
Message-ID: <496822.c4022473799@nixpkgs.nixlore.dev>
In-Reply-To: <496822@nixpkgs.nixlore.dev>
References: <496822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/496822#issuecomment-4022473799
X-GitHub-Login: sebschmi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Numpy explicitly does not recognise old CPUs at runtime. The [docs I linked above](https://numpy.org/devdocs//building/cpu_simd.html) explicitly state:

>By default, NumPy targets a baseline with the minimum required SIMD instruction sets that are needed (e.g., SSE4.2 on x86-64 CPUs) and uses dynamic dispatch to use newer instruction sets (e.g., AVX2 and AVX512 on x86-64) when those are detected at runtime.
>
> To use a lower baseline without any SIMD optimizations, useful for very old CPUs:
> `$ python -m pip install . -Csetup-args=-Dcpu-baseline="none"`

Hence, anything that is below SSE4.2 is not supported by the default build. It requires a special build as indicated in the pip install command. Well, I'll ask them if it is possible to build numpy with dynamic dispatch that supports also older CPUs.

------

Thanks for providing the override command for numpy. I'll see if I can get `cpu-baseline="none"` into that.
