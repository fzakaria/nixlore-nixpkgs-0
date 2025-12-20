From: "CHN-beta" <CHN-beta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3Minimal: have reference to bootstrap-tools (which should not) when store path containing dot `.`
Date: Sat, 20 Dec 2025 06:57:37 +0000
Message-ID: <454199.c3677489128@nixpkgs.nixlore.dev>
In-Reply-To: <454199@nixpkgs.nixlore.dev>
References: <454199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/454199#issuecomment-3677489128
X-GitHub-Login: CHN-beta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I further investigated the issue.

`git bisect` give the first bad commit is https://github.com/NixOS/nixpkgs/commit/b634edb1a4223649e85da5cdad3176cc9e379e0c , which added `allowedReferences` to python3Minimal and then build failed.

To reproduce the issue, running the following command is enough. The build does not take long time (maybe just 10 minutes) since the failure occurred in the early part of the bootstrap process.

```bash
# good
sudo nix --store 'local?store=/data/gpfs01/wlin/nix/store&state=/data/gpfs01/wlin/nix/state&log=/data/gpfs01/wlin/nix/log' build github:NixOS/nixpkgs/b634edb1a4223649e85da5cdad3176cc9e379e0c#stdenv.__bootPackages.stdenv.__bootPackages.stdenv.__bootPackages.stdenv.__bootPackages.python3Minimal
# bad, only because the nix store containing dot
sudo nix --store 'local?store=/data/gpfs01/wlin/.nix/store&state=/data/gpfs01/wlin/.nix/state&log=/data/gpfs01/wlin/.nix/log' build github:NixOS/nixpkgs/b634edb1a4223649e85da5cdad3176cc9e379e0c#stdenv.__bootPackages.stdenv.__bootPackages.stdenv.__bootPackages.stdenv.__bootPackages.python3Minimal
```

Comparing the build result between the store path with and without dot, it turns out `python3.12` binaries were linked to wrong libraries:
```bash
# bad case, linked to bootstrap-tools
$ ldd /data/gpfs01/wlin/.nix/store/an0w70iyrb4nhspdzxsa10rskd47gw27-python3-minimal-3.12.10/bin/python3.12
        linux-vdso.so.1 (0x000015334bb4c000)
        libpython3.12.so.1.0 => /data/gpfs01/wlin/.nix/store/an0w70iyrb4nhspdzxsa10rskd47gw27-python3-minimal-3.12.10/lib/libpython3.12.so.1.0 (0x000015334b400000)
        libdl.so.2 => /data/gpfs01/wlin/.nix/store/4wqc1b8yjpycdn12ly3vbkak1l4w1jw1-bootstrap-tools/lib/libdl.so.2 (0x000015334bb3f000)
        libm.so.6 => /data/gpfs01/wlin/.nix/store/4wqc1b8yjpycdn12ly3vbkak1l4w1jw1-bootstrap-tools/lib/libm.so.6 (0x000015334b31e000)
        libgcc_s.so.1 => /data/gpfs01/wlin/.nix/store/4wqc1b8yjpycdn12ly3vbkak1l4w1jw1-bootstrap-tools/lib/libgcc_s.so.1 (0x000015334bb18000)
        libc.so.6 => /data/gpfs01/wlin/.nix/store/4wqc1b8yjpycdn12ly3vbkak1l4w1jw1-bootstrap-tools/lib/libc.so.6 (0x000015334b135000)
        /data/gpfs01/wlin/.nix/store/qv4xp5xrq0daj92rf9ncsxlw50r4i5cs-bootstrap-stage0-glibc-bootstrapFiles/lib/ld-linux-x86-64.so.2 => /nix/store/74gx82g5ydlzgnyn3qpm1liirkyqvn43-glibc-2.40-66/lib64/ld-linux-x86-64.so.2 (0x000015334bb4e000)
# good case, linked to bootstrap-stage0-glibc-bootstrapFiles
$ ldd /data/gpfs01/wlin/nix/store/z2pbvnigfh0h95966m6dlj1cv2dmm60p-python3-minimal-3.12.10/bin/python3.12
        linux-vdso.so.1 (0x000014898bd40000)
        libpython3.12.so.1.0 => /data/gpfs01/wlin/nix/store/z2pbvnigfh0h95966m6dlj1cv2dmm60p-python3-minimal-3.12.10/lib/libpython3.12.so.1.0 (0x000014898b600000)
        libdl.so.2 => /data/gpfs01/wlin/nix/store/645pw8l80v4yji9vdv58k59s67q5bjpi-bootstrap-stage0-glibc-bootstrapFiles/lib/libdl.so.2 (0x000014898bd33000)
        libm.so.6 => /data/gpfs01/wlin/nix/store/645pw8l80v4yji9vdv58k59s67q5bjpi-bootstrap-stage0-glibc-bootstrapFiles/lib/libm.so.6 (0x000014898b51e000)
        libgcc_s.so.1 => /data/gpfs01/wlin/nix/store/645pw8l80v4yji9vdv58k59s67q5bjpi-bootstrap-stage0-glibc-bootstrapFiles/lib/libgcc_s.so.1 (0x000014898b4f7000)
        libc.so.6 => /data/gpfs01/wlin/nix/store/645pw8l80v4yji9vdv58k59s67q5bjpi-bootstrap-stage0-glibc-bootstrapFiles/lib/libc.so.6 (0x000014898b30e000)
        /data/gpfs01/wlin/nix/store/645pw8l80v4yji9vdv58k59s67q5bjpi-bootstrap-stage0-glibc-bootstrapFiles/lib/ld-linux-x86-64.so.2 => /nix/store/74gx82g5ydlzgnyn3qpm1liirkyqvn43-glibc-2.40-66/lib64/ld-linux-x86-64.so.2 (0x000014898bd42000)
```

I further investigated the derivation but have no idea why them linked to different libraries.
