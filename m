From: "daniel-fahey" <daniel-fahey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: vllm
Date: Wed, 22 Oct 2025 15:43:00 +0000
Message-ID: <450190.c3433077169@nixpkgs.nixlore.dev>
In-Reply-To: <450190@nixpkgs.nixlore.dev>
References: <450190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/450190#issuecomment-3433077169
X-GitHub-Login: daniel-fahey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for spotting the `vllm` attribute path doesn't use the same caches:

```console
[daniel@laptop:~/Source/nixpkgs]$ nix-build --pure https://github.com/NixOS/nixpkgs/archive/0b4defa2584313f3b781240b29d61f6f9f7e0df3.tar.gz --arg config '{ allowUnfree = true; cudaSupport = true; }' --attr python313Packages.vllm
/nix/store/6h5zgjxkpyykvvr32gizyny82bl3irww-python3.13-vllm-0.11.0
```

Whereas
```console
[daniel@laptop:~/Source/nixpkgs]$ nix-build --pure https://github.com/NixOS/nixpkgs/archive/0b4defa2584313f3b781240b29d61f6f9f7e0df3.tar.gz --arg config '{ allowUnfree = true; cudaSupport = true; }' --attr vllm
these 28 derivations will be built:
  /nix/store/3l0s0yckw96k0pi6rg7ijmp7pprcq7n1-python3.12-triton-3.4.0.drv
  /nix/store/071m2lzkgx741nzjzl2ay44rfbzzvr7p-python3.12-torch-2.8.0.drv
  /nix/store/3s8cbcyssad558yc4rb7pqvx4pvrpz5a-python3.12-torchvision-0.23.0.drv
  /nix/store/8haw0fz4pl6kvsp5vpc85nbvzvhbr685-python3.12-bitsandbytes-0.47.0.drv
  /nix/store/rkavfgwwbv1yw2p9x4kjj737kq0z9cdg-opencv-4.12.0.drv
  /nix/store/8vyd597sp0sfcfwgghqyms0n2zv3kkjw-python3.12-opencv-python-headless-4.12.0.drv
  /nix/store/axg69xx32cc1dyzf0ckhlvr86wsyrqpw-python3.12-llama-cpp-python-0.3.16.drv
  /nix/store/cjh93grl23c5iad3fz1lsgsvr9caqwvv-python3.12-numba-0.62.0.drv
  /nix/store/zggih7i27iblg6cjbya3xgrjd9xnw1b1-cuda-merged-12.8.drv
  /nix/store/hs213s2nbb5pxy60wbrzwfk9sbjy7smj-python3.12-tensorflow-gpu-2.20.0.drv
  /nix/store/jj5j6x7wpv671ny7r3pnk6dnd9fgwjxr-python3.12-einops-0.8.1.drv
  /nix/store/iqcz5iqw7w4hckqabarsx9pkzy5p6j8w-python3.12-flashinfer-0.3.1.drv
  /nix/store/qzb1734lkh8dlcih4mfx9wzcx8snng3x-python3.12-jax-cuda12-pjrt-0.7.2.drv
  /nix/store/l09r0l421afzr15d6w77mcfwywq2qzw3-python3.12-jax-cuda12-plugin-0.7.2.drv
  /nix/store/j9jxvmsp8wadmx0bwiasd2srvhsdmvw5-python3.12-jax-0.7.2.drv
  /nix/store/r2s5zp00ry60cmgylid8zmv7wpnkaml6-python3.12-safetensors-0.6.2.drv
  /nix/store/n4p730pigq3jhq5c9g3c7zfsbz1iw215-python3.12-transformers-4.57.0.drv
  /nix/store/w1zblx7krkxgvacr158qn89rb7g8mjgc-python3.12-outlines-core-0.2.11.drv
  /nix/store/jfh6nnzfhk49ck8ap0kwasr37livim85-python3.12-outlines-1.2.3.drv
  /nix/store/jzisfq1gyx6x44zng41ly795hrqy2m8a-python3.12-xformers-0.0.30.drv
  /nix/store/mkbgaza0xcj0gdrgkzvyjd5fkqhafvbj-python3.12-torchaudio-2.8.0.drv
  /nix/store/ny90g18im6drgdynahnyjykhnws02s7b-python3.12-compressed-tensors-0.11.0.drv
  /nix/store/p9gav9i5rqyh0ybn91kxka86xnkbqws7-python3.12-llguidance-1.2.0.drv
  /nix/store/vrjqlns2x0jnc2h6fjfi8n19f3wpvxwj-python3.12-cupy-13.6.0.drv
  /nix/store/w629r43chdqrxx0l1kfb1w91056205sk-python3.12-depyf-0.19.0.drv
  /nix/store/zmgzgiw2l0m96iw9zp24py2ncx1rprd2-python3.12-mistral-common-1.8.4.drv
  /nix/store/znpjp374cqghxhnsff5gf162zyxjy1zn-python3.12-xgrammar-0.1.24.drv
  /nix/store/x1fl3404mir2hx94mzisjw64v59kcpsm-python3.12-vllm-0.11.0.drv
these 234 paths will be fetched (2169.55 MiB download, 9927.22 MiB unpacked):
# etc.
```

Ah, I think it's because `vllm` actually points to `python312Packages.vllm` (on your system, and mine too, apparently)!
