From: "rekyuu" <rekyuu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: blender 5.1.0: segfault on startup due to LLVM version mismatch (LLVM 19 via OSL + LLVM 21)
Date: Mon, 27 Apr 2026 16:13:15 +0000
Message-ID: <508671.c4328581386@nixpkgs.nixlore.dev>
In-Reply-To: <508671@nixpkgs.nixlore.dev>
References: <508671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/508671#issuecomment-4328581386
X-GitHub-Login: rekyuu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Segfaults on startup for me. Stable `blender-hip 5.0.1` works fine.

```nix
(pkgs.unstable.blender.withPackages (python-pkgs: [
    python-pkgs.flatbuffers
])
```

```sh
$ blender-wrapped --verbose
Writing: /tmp/blender.crash.txt
Writing: /tmp/blender.crash.txt
Writing: /tmp/blender.crash.txt
Writing: /tmp/blender.crash.txt
Writing: /tmp/blender.crash.txt
Writing: /tmp/blender.crash.txt
Writing: /tmp/blender.crash.txt
Writing: /tmp/blender.crash.txt
Writing: /tmp/blender.crash.txt
Writing: /tmp/blender.crash.txt
Writing: /tmp/blender.crash.txt
Writing: /tmp/blender.crash.txt
Writing: /tmp/blender.crash.txt
Writing: /tmp/blender.crash.txt
zsh: segmentation fault (core dumped)  blender-wrapped --verbose
```

```
# Blender 5.1.1, Unknown revision

# backtrace
/nix/store/3n2235pzhc8fpv0f384d9gvjznzdlf72-blender-5.1.1/bin/blender(+0x113cce3) [0x63ce3b4bbce3]
/nix/store/3n2235pzhc8fpv0f384d9gvjznzdlf72-blender-5.1.1/bin/blender(+0x70dcfb) [0x63ce3aa8ccfb]
/nix/store/fjkx1l5cnskzrqacf08z7i8z17256w0j-glibc-2.42-61/lib/libc.so.6(+0x42790) [0x706fd4042790]
/nix/store/iij7cdc6az55kzdlflyn9p09giic32z4-llvm-21.1.7-lib/lib/libLLVM.so.21.1(_ZN4llvm10BasicBlock4phisEv+0x4) [0x706e76db3b84]
/nix/store/iij7cdc6az55kzdlflyn9p09giic32z4-llvm-21.1.7-lib/lib/libLLVM.so.21.1(_ZN4llvm29GenericUniformityAnalysisImplINS_17GenericSSAContextINS_8FunctionEEEE24analyzeControlDivergenceERKNS_11InstructionE+0x676) [0x706e79239a76]
/nix/store/iij7cdc6az55kzdlflyn9p09giic32z4-llvm-21.1.7-lib/lib/libLLVM.so.21.1(_ZN4llvm29GenericUniformityAnalysisImplINS_17GenericSSAContextINS_8FunctionEEEE7computeEv+0x77) [0x706e79239fd7]
/nix/store/iij7cdc6az55kzdlflyn9p09giic32z4-llvm-21.1.7-lib/lib/libLLVM.so.21.1(_ZN4llvm25UniformityInfoWrapperPass13runOnFunctionERNS_8FunctionE+0x322) [0x706e7923a4d2]
/nix/store/iij7cdc6az55kzdlflyn9p09giic32z4-llvm-21.1.7-lib/lib/libLLVM.so.21.1(_ZN4llvm13FPPassManager13runOnFunctionERNS_8FunctionE+0x713) [0x706e76f3aae3]
/nix/store/iij7cdc6az55kzdlflyn9p09giic32z4-llvm-21.1.7-lib/lib/libLLVM.so.21.1(_ZN4llvm13FPPassManager11runOnModuleERNS_6ModuleE+0x2c) [0x706e76f3acac]
/nix/store/iij7cdc6az55kzdlflyn9p09giic32z4-llvm-21.1.7-lib/lib/libLLVM.so.21.1(_ZN4llvm6legacy15PassManagerImpl3runERNS_6ModuleE+0x47b) [0x706e76f39d7b]
/nix/store/i7my973ka8kddq8rg62znr6ckz1xa7wl-mesa-25.2.6/lib/libgallium-25.2.6.so(+0xbf1ae4) [0x706e80df1ae4]
/nix/store/i7my973ka8kddq8rg62znr6ckz1xa7wl-mesa-25.2.6/lib/libgallium-25.2.6.so(+0xb0d0e0) [0x706e80d0d0e0]
/nix/store/i7my973ka8kddq8rg62znr6ckz1xa7wl-mesa-25.2.6/lib/libgallium-25.2.6.so(+0xb0e50b) [0x706e80d0e50b]
/nix/store/i7my973ka8kddq8rg62znr6ckz1xa7wl-mesa-25.2.6/lib/libgallium-25.2.6.so(+0xa93f17) [0x706e80c93f17]
/nix/store/i7my973ka8kddq8rg62znr6ckz1xa7wl-mesa-25.2.6/lib/libgallium-25.2.6.so(+0xac90ad) [0x706e80cc90ad]
/nix/store/i7my973ka8kddq8rg62znr6ckz1xa7wl-mesa-25.2.6/lib/libgallium-25.2.6.so(+0x609fe1) [0x706e80809fe1]
/nix/store/i7my973ka8kddq8rg62znr6ckz1xa7wl-mesa-25.2.6/lib/libgallium-25.2.6.so(+0x641cf8) [0x706e80841cf8]
/nix/store/fjkx1l5cnskzrqacf08z7i8z17256w0j-glibc-2.42-61/lib/libc.so.6(+0x9dd53) [0x706fd409dd53]
/nix/store/fjkx1l5cnskzrqacf08z7i8z17256w0j-glibc-2.42-61/lib/libc.so.6(+0x12563c) [0x706fd412563c]
```

- System: `Linux 6.19.9-zen1 #1-NixOS ZEN SMP PREEMPT_DYNAMIC Tue Jan  1 00:00:00 UTC 1980 x86_64 GNU/Linux`
- GPU: `AMD ATI SPEEDSTER MERC 310 RX 7900 XTX`
- nixpkgs: `github:nixos/nixpkgs/a4bf06618f0b5ee50f14ed8f0da77d34ecc19160?narHash=sha256-AIiMJiqvGrN4HyLEbKAoCSRRYn0rnlW5VbKNIMIYqm4%3D (2026-04-25 00:37:29)`
- nixpkgs-unstable: `github:nixos/nixpkgs/01fbdeef22b76df85ea168fbfe1bfd9e63681b30?narHash=sha256-GMSVw35Q%2B294GlrTUKlx087E31z7KurReQ1YHSKp5iw%3D (2026-04-23 13:07:47)`
- Config: https://github.com/rekyuu/nix-configs/blob/main/hosts/ikuyo/configuration.nix
