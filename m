From: "daniel-fahey" <daniel-fahey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.vllm: disable Blackwell GPU support to fix CUDA build
Date: Mon, 06 Oct 2025 15:56:07 +0000
Message-ID: <448965.c3372453602@nixpkgs.nixlore.dev>
In-Reply-To: <448965@nixpkgs.nixlore.dev>
References: <448965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448965#issuecomment-3372453602
X-GitHub-Login: daniel-fahey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

b1cef6ca8d5dc66099a5f17f26724a1175a0ed72

```bash
nix-build --pure https://github.com/NixOS/nixpkgs/archive/b1cef6ca8d5dc66099a5f17f26724a1175a0ed72.tar.gz --arg config '{ allowUnfree = true; cudaSupport = true; }' --attr python313Packages.vllm
```
```console
unpacking 'https://github.com/NixOS/nixpkgs/archive/b1cef6ca8d5dc66099a5f17f26724a1175a0ed72.tar.gz' into the Git cache...
this derivation will be built:
  /nix/store/1hqrs2hflnpppacgmwgghndqsk6f55mb-python3.13-vllm-0.11.0.drv
building '/nix/store/1hqrs2hflnpppacgmwgghndqsk6f55mb-python3.13-vllm-0.11.0.drv' on 'ssh://eu.nixbuild.net'...
copying 2 paths...
copying path '/nix/store/02mndfh9j65g9g3dg3y76yvfwik0539s-vllm-flash-attn-2.7.2.post1' to 'ssh://eu.nixbuild.net'...
copying path '/nix/store/a1vglvbl2lg951y0izm6bmzp8ggggxfq-flashmla-1.0.0' to 'ssh://eu.nixbuild.net'...
[nixbuild.net] Build 4590363 queued at 25-10-06 15:54:26Z. Allocated 15 CPUs, 128.5 GB memory.
```
Successfully built:
```console
[nixbuild.net] Build 4590363 finished in an hour with status 'built'. Max memory usage was 84.8 of 128.5 GB. Average CPU utilization was 93% of 15 CPUs.[....]
copying 2 paths...
copying path '/nix/store/bnc6a9ds9hbcsaxdkrh1mwdnjrf24fb5-python3.13-vllm-0.11.0' from 'ssh://eu.nixbuild.net'...
copying path '/nix/store/djhlaai2s38dax2i85zasxffffjjgbn7-python3.13-vllm-0.11.0-dist' from 'ssh://eu.nixbuild.net'...
/nix/store/bnc6a9ds9hbcsaxdkrh1mwdnjrf24fb5-python3.13-vllm-0.11.0
```
[See this link for more details and logs.](https://nixbuild.net/builds/4590363?t=EtkBCm8KBWJ1aWxkCgpidWlsZDpyZWFkGAMiCQoHCAcSAxD5BSINCgsIBBIHOgUKAxiBCDImCiQKAggbEgYIBRICCAUaFgoECgIIBQoICgYgrYC-0wYKBBoCCAAyFgoUCgIIGxIOCAISAxiACBIFEJuWmAISJAgAEiAf22hbNtDIKb8jo8BkrwmmOlUKv-1ZgOxSLPXMo0dK5xpAK7TJndY_1mvmlHI9rm36fE52KRCWF-9EKNknXg8-o7B_HYqgCIj_a3oqaGsScEphlyPRuueEdVjX8pW3Ld_EByIiCiA0UEI__tEaad1kGJJJiQR0hr5ZVGUE7yfRBr5oggTW7A==)
