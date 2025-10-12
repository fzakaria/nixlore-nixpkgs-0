From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python313Packages.safetensors on CPUs without AVX2
Date: Sun, 12 Oct 2025 01:50:54 +0000
Message-ID: <451191.c3393824412@nixpkgs.nixlore.dev>
In-Reply-To: <451191@nixpkgs.nixlore.dev>
References: <451191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/451191#issuecomment-3393824412
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, #450941 is almost certainly caused by this. There are AVX2 instructions being emitted

```
❯ elfx86exts /nix/store/4mj7kpbbh25gg9a44nd3dhy5xca8wvf2-python3.13-safetensors-0.6.2/lib/python3.13/site-packages/safetensors/_safetensors_rust.abi3.so
File format and CPU architecture: Elf, X86_64
MODE64 (call)
CMOV (cmovb)
SSE2 (movdqa)
BMI (tzcnt)
SSE1 (movups)
AVX (vmovdqa)
AVX2 (vpcmpeqb)
NOVLX (vpcmpeqb)
Instruction set extensions used: AVX, AVX2, BMI, CMOV, MODE64, NOVLX, SSE1, SSE2
CPU Generation: Unknown
```

Time to figure out why that is. My understanding is that nixpkgs targets `x86_64-v2`, not `x86_64-v3`.
