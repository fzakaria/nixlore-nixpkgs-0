From: "adrian-gierakowski" <adrian-gierakowski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixVersions.latest: setting `cudaSupport = true` causes rebuild of nix
Date: Mon, 08 Dec 2025 11:21:53 +0000
Message-ID: <468947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/468947
X-GitHub-Login: adrian-gierakowski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

setting cudaSupport in nixpkgs config causes nixVersions.latest to rebuild


### Steps to reproduce

assuming you don't have results of these commands in your local cache:

fetched from cache:

```
> nix build \
  --option substituters "https://cache.nixos.org" \
  --option extra-substituters ""  \
  --impure \
  --expr '(import (builtins.fetchTarball "https://github.com/NixOS/nixpkgs/archive/a672be65651c80d3f592a89b3945466584a22069.tar.gz") { config = { cudaSupport = false; allowUnfree = false; }; }).nixVersions.latest' \
  --dry-run
these 12 paths will be fetched (4.48 MiB download, 15.72 MiB unpacked):
  /nix/store/rj4hri5qpi22xqx6sarh4i2js52dmk7l-busybox-1.36.1
  /nix/store/xhvjnvmha1zlz2l63g1wjaayxx3cgj0b-lowdown-2.0.4-lib
  /nix/store/m6h49x41lphb186bflssgdv3mkmdygzv-nix-2.32.4
  /nix/store/xvdbjhg61cfsj9391768dr3fqspzw63y-nix-2.32.4
  /nix/store/i74dd4fl1ai2l1hakgjs90c7gbi89yz1-nix-2.32.4-man
  /nix/store/6dfyg93vfsxdf4gbypr8071f3gv3krxz-nix-cmd-2.32.4
  /nix/store/n8wbrsj7flmhgm7j29rdjffb8vq5kngq-nix-expr-2.32.4
  /nix/store/kg0im2llh9g96rcrr0l8lj74f4lbkh9x-nix-fetchers-2.32.4
  /nix/store/g0879w6aql1ni5y5kgy4bph44p1ncnas-nix-flake-2.32.4
  /nix/store/nwgl6p9k97i95azr1h007p6kpypmyzma-nix-main-2.32.4
  /nix/store/x7zqc6bygihcygn5hdrp091x6by971g1-nix-manual-2.32.4-man
  /nix/store/3ipxd2i3za2jgil2f456ni41nnzh7m4l-nix-store-2.32.4
``` 

built from source
NOTE: adding https://cuda-maintainers.cachix.org substituter reduces the amount of packages to be built below, but nix will still be built from source since it's not built by the [cuda jobset](https://hydra.nix-community.org/jobset/nixpkgs/cuda-stable)

```
> nix build \
  --option substituters "https://cache.nixos.org" \
  --option extra-substituters ""  \
  --impure \
  --expr '(import (builtins.fetchTarball "https://github.com/NixOS/nixpkgs/archive/a672be65651c80d3f592a89b3945466584a22069.tar.gz") { config = { cudaSupport = false; allowUnfree = false; }; }).nixVersions.latest' \
  --dry-run
these 40 derivations will be built:
  /nix/store/ingc1kdmzwyxr4z3lf6zzy5q6r27m9wa-cuda_cudart-linux-x86_64-12.8.90-archive.tar.xz.drv
  /nix/store/21l56m72wmzgd8havzia8gjsi55g4zal-cuda_cudart-12.8.90-source.drv
  /nix/store/a0cgdc6yssj99dg0z8zrcbvdagrnpvz4-cuda12.8-cuda_cudart-12.8.90.drv
  /nix/store/36qvxgfskvcwxsyf754x51xv77lxbi0d-cuda_nvcc-linux-x86_64-12.8.93-archive.tar.xz.drv
  /nix/store/0r5cnn7hnyy1fkr975sr6arks962xl5w-cuda_nvcc-12.8.93-source.drv
  /nix/store/f6mafdzicvqxw44k7wz6hz86harn7d4l-cuda12.8-cuda_nvcc-12.8.93.drv
  /nix/store/9ffa0aj3pj669vggmrl9l07z9n25fdqv-hwloc-2.12.2.drv
  /nix/store/alb2x3hxmis8mnx9jq2a2ri6870kdpzs-onetbb-2022.3.0.drv
  /nix/store/awjijs1rziydny69gy4lz72lvd6fijkq-libblake3-1.8.2.drv
  /nix/store/jc3z0ps8w78fjfliccmaipl4ckj0927m-nix-util-2.32.4.drv
  /nix/store/95r3jnma74xsh8a5jyicb2zkq2rkm83d-nix-store-2.32.4.drv
  /nix/store/7552j429khskmm9bdpqy973pnfqrxikc-nix-fetchers-2.32.4.drv
  /nix/store/iyfc00kwy6sg8lmdqm0k8hyji4wh55aa-nix-expr-2.32.4.drv
  /nix/store/8gy8byczdgim24g0xs0njlsbrknfrw0p-nix-flake-2.32.4.drv
  /nix/store/83dpidr13wnslw4gxrgv9ycdnpryb792-nix-util-c-2.32.4.drv
  /nix/store/3dkd8rn3sixynxb5sckmi0abdcs1rs8x-nix-store-c-2.32.4.drv
  /nix/store/a41f5grj3q3zh604jchwq91lipkgzjib-nix-expr-c-2.32.4.drv
  /nix/store/ff2myjip2mlsq2s2fs01skw4xrzj8qsv-nix-util-test-support-2.32.4.drv
  /nix/store/nblcjypyrp6zgsbfpp2iv4gy31s3jbg2-nix-store-test-support-2.32.4.drv
  /nix/store/lv6giradj0ynmmpgly5gymxw8l5jk1pd-nix-util-test-support-2.32.4.drv
  /nix/store/y5aimxnswqg7mrzizml9dh9z6jqr3ycy-nix-fetchers-c-2.32.4.drv
  /nix/store/mcrxflgcid4jrjk5am4j5w8vp4f5cs29-nix-flake-c-2.32.4.drv
  /nix/store/0dpaxfk1xjy8r54n1nqn4nwxnbs58rw5-nix-flake-tests-2.32.4.drv
  /nix/store/147kw4piic6m17fb0jlxvrx0zwa0bm9i-nix-main-2.32.4.drv
  /nix/store/adf3byk6xj7afv8w6w4hlrpwd1rg8384-nix-cmd-2.32.4.drv
  /nix/store/169brfnr574iscksi9b6ny6nhs83c523-nix-2.32.4.drv
  /nix/store/1l63iv59m7rkyw5v878f3swyz2i7vy5s-nix-flake-tests-run.drv
  /nix/store/3qamsq76grjrgnhhc3z0lipji33p88hf-nix-main-c-2.32.4.drv
  /nix/store/4hk2daqwa3zrl89vypwkbzn1pz626cfp-nix-perl-2.32.4.drv
  /nix/store/70vqs2273wfyc1mvgsdyz5pykxxxga0b-nix-util-tests-2.32.4.drv
  /nix/store/aflf45ix3h9xm1rs7s1ddmaavxclhyav-nix-fetchers-tests-2.32.4.drv
  /nix/store/kba6m2jz6spx118663rxrsgy3isgpskd-nix-expr-tests-2.32.4.drv
  /nix/store/mqfdninyncsbgrp5rnl3f347akwnpnag-nix-expr-tests-run.drv
  /nix/store/qim6v9hp0kj59z4kf7dfw4zwc48js2mv-nix-fetchers-tests-run.drv
  /nix/store/qmv9pf6nyc1bqh1pqz9z65n6dx91r1h6-nix-manual-2.32.4.drv
  /nix/store/r33fpvycbjq5fi65nds6r33xf2qfc0z0-nix-store-tests-2.32.4.drv
  /nix/store/vmni8yaax7lmfcjv1jmfg2fqxhgxdabv-nix-store-tests-run.drv
  /nix/store/xyc43hv64dyhcb92n2cdqwc31sy1byz0-nix-functional-tests-2.32.4.drv
  /nix/store/yk07073xnkcqji901fi9b0irkriarfnc-nix-util-tests-run.drv
  /nix/store/y6lhhcbmymw50a8mq1gcvd813lqh9x03-nix-2.32.4.drv
these 44 paths will be fetched (15.18 MiB download, 65.13 MiB unpacked):
  /nix/store/7bwczkwidqnknb7cx9wwfkjlg1vgfbbv-477.patch
  /nix/store/qrhfjdpb10snd6zpbijr902jfxl6m5hk-auto-patchelf-0-unstable-2024-08-14
  /nix/store/2lcaqq9rs6mn2jlrcfk885pg72scnjcv-auto-patchelf-hook
  /nix/store/5a4ilq0vh56nxd2zjcc7kr2l22vfnx4m-automake-1.18.1
  /nix/store/04zaykhvwj9ss8aadxv3k7yg4m9j24wh-autoreconf-hook
  /nix/store/l87z7vxm5gp0n21ddrlx4dmrrqg92a7w-binutils-wrapper-2.44
  /nix/store/rj4hri5qpi22xqx6sarh4i2js52dmk7l-busybox-1.36.1
  /nix/store/gljna9r3gkkv4y4d9aws7b07zphd5qmg-ctestCheckHook
  /nix/store/0h44xmkblgg5imipi7qpf9ss7cl9wfqx-curl-8.17.0
  /nix/store/9638asp8jz5lhdy5inlc6chgr78d80gp-curl-8.17.0-bin
  /nix/store/3b9b905aq3zxzm9d48kk69khka7a8gbz-curl-8.17.0-dev
  /nix/store/hqqwd0fnj1narkk4f04sa5az75zl2216-curl-8.17.0-man
  /nix/store/cvimpjsiqic3y6ag1961rm16aayvqnal-dab799623310c8f4be6575002d5c681c09a0e209.patch
  /nix/store/v6mw27776hslr98hwfsav1iv0h70agfz-expand-response-params
  /nix/store/94j5bdf27k7f95hdw1ppqwggwxjw76jk-expat-2.7.3-dev
  /nix/store/v01mnw42v9rfmh63430nrg13c9jd469v-file-5.45
  /nix/store/w2mli062kd8y7y9r0rgqi1bwwpl7fvhv-file-5.45-dev
  /nix/store/zxr1wwzn6rx1plcjmhq7q07w2v56kwha-krb5-1.22.1
  /nix/store/z377ips67w2bkx51nxj3cb5qbdfzq39c-krb5-1.22.1-dev
  /nix/store/rlzpsbmc9hnx6k87anhsjsda4w5cis1r-krb5-1.22.1-lib
  /nix/store/j4c131m5x9f6r3lhs3mrzd4mg43cjmvq-libssh2-1.11.1
  /nix/store/jcmk7nf7sq5bqg7gzxsxw1gls7sx9x3k-libssh2-1.11.1-dev
  /nix/store/yacf3wmf7ik4srbihck6b3yjyn8bs8lm-libtool-2.5.4
  /nix/store/iyfsa404as14l70rvwp5bsx8w2y9kdfv-libtool-2.5.4-lib
  /nix/store/6bnb0jadjg9fsib0avcnhhbndwqc818f-lowdown-2.0.4
  /nix/store/ybpfj6ar90a3k7i5aan9gii0s3c3r935-lowdown-2.0.4-dev
  /nix/store/xhvjnvmha1zlz2l63g1wjaayxx3cgj0b-lowdown-2.0.4-lib
  /nix/store/wiw3sngb8lfvwllv3qrz5fapw77ydyzi-mark-for-cudatoolkit-root-hook
  /nix/store/qzq0zgdll6w629vg1wca07g13923hh3m-mirrors-list
  /nix/store/p921cknvlpr9cwqwy0xdl2m9bqclq2y2-ncurses-6.5-dev
  /nix/store/2ksb8q5xj5bn0jrvq4gbgglskn4qdbiw-ncurses-6.5-man
  /nix/store/76v4qr9maz676m9wxwnmzw6y3hr0bcci-nghttp2-1.67.1
  /nix/store/csckvk1669gr7z4698738d3qz2wi0n3g-nghttp2-1.67.1-dev
  /nix/store/4maakp5y26m6v8v8cqvwwrm3cqj3q0rk-nghttp2-1.67.1-lib
  /nix/store/bbi75vnghbrrn7685160h8p6md5lzjy0-numactl-2.0.18-dev
  /nix/store/cfj0v8i7aim9ybb45raq3jiwssr43bh6-openssl-3.6.0
  /nix/store/xbxv3324s83rklvywq8pngvlbk62y3lk-openssl-3.6.0-bin
  /nix/store/ccilc0vq8a5qvmjgp6qyg1jrfgjkrff4-openssl-3.6.0-dev
  /nix/store/a980m1fxdzbgliv9jbck638mg9pjz2mk-python3-3.13.9-env
  /nix/store/9f9nx9hpmim2dvkqlw9hc24lp11w7kmn-python3.13-pyelftools-0.32
  /nix/store/6kmhxjgjqh9zz9kxpfafj3m95xqmjrsz-setup-cuda-hook
  /nix/store/aj6jixcw39zpslgc98m6fbb0nd85kxp3-source
  /nix/store/lkp5fzlssn55ys050g005ymynqz3ibpv-source
  /nix/store/wk7jwvz4acfgla23gk8gs0ja8xi5w3pi-source
```

### Expected behaviour

I would expect nix not to be affected by cudaSupport, or if there is a good reason for it, it should be built by the cuda jobset

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.44, NixOS, 25.11 (Xantusia), 25.11.20250903.c6a788f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.29.1`
```

### Notify maintainers

@NixOS/cuda-maintainers (could not find nix-maintainers)

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/468947
