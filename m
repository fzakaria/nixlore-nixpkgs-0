From: "daniel-fahey" <daniel-fahey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.vllm: disable Blackwell GPU support to fix CUDA build
Date: Mon, 06 Oct 2025 10:40:53 +0000
Message-ID: <448965.c3370979611@nixpkgs.nixlore.dev>
In-Reply-To: <448965@nixpkgs.nixlore.dev>
References: <448965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448965#issuecomment-3370979611
X-GitHub-Login: daniel-fahey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Attempt 0da1974**

```bash
nix-build -I nixpkgs=https://github.com/NixOS/nixpkgs/archive/0da19742a9d0b7041c791cb043ffaaccffb6090d.tar.gz --arg config '{ allowUnfree = true; cudaSupport = true; }' -A python313Packages.vllm
```
```console
this derivation will be built:
  /nix/store/f2bxd9hgy6gdhyqf3a6wyrii4kpy5zc1-python3.13-vllm-0.11.0.drv
building '/nix/store/f2bxd9hgy6gdhyqf3a6wyrii4kpy5zc1-python3.13-vllm-0.11.0.drv' on 'ssh://eu.nixbuild.net'...
```
failing 
```console
[nixbuild.net] Build 4586852 finished in 27 minutes with status 'build_failed'. Max memory usage was 73.0 of 128.5 GB. Average CPU utilization was 84% of 15 CPUs.
```
[See this link for more details and logs](https://nixbuild.net/builds/4586852?t=EtkBCm8KBWJ1aWxkCgpidWlsZDpyZWFkGAMiCQoHCAcSAxD5BSINCgsIBBIHOgUKAxiBCDImCiQKAggbEgYIBRICCAUaFgoECgIIBQoICgYgrLu80wYKBBoCCAAyFgoUCgIIGxIOCAISAxiACBIFEOT6lwISJAgAEiBiVTrcM8boE4msfiMtY6r30zhRtQdwII-OPjOd5Hj84RpABJIwJr4GBl4iqi7XyjMQXgxC3LT_PlNyef1rOG-dk1AKRtRDLAjSBMl7wSwm-gX7B4ofXTrtq7hWsy0ZkWe7CSIiCiAtp0eM-2aX23SEokwGeOE59QJ2kIT2DHvVXbRr2azZ_A==).
