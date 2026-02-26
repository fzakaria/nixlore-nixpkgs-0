From: "ooJaan" <ooJaan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: tinycc
Date: Thu, 26 Feb 2026 07:23:31 +0000
Message-ID: <494264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/494264
X-GitHub-Login: ooJaan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

```
nix flake update
nixos-rebuild switch
```
Nixos fails to build a basic system (nothing but network configuration and some other basic stuff).


### Can Hydra reproduce this build failure?

The last build job was manually cancelled.

### Link to Hydra build job

_No response_

### Relevant log output

```console
[root@nixos-llm:/etc/nixos]# nixos-rebuild switch
building the system configuration...
error: Cannot build '/nix/store/nhly78yfmvbgywy8vp3wf0xxaly88jf2-ldexpl.c.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/4f4f96dvz5w2lcn0czbc2sh76bvs4291-ldexpl.c
       Last 4 log lines:
       > error:
       >        … writing file '/nix/store/4f4f96dvz5w2lcn0czbc2sh76bvs4291-ldexpl.c'
       >
       >        error: unable to download 'https://gitlab.com/janneke/mes/-/raw/c837abed8edb341d4e56913729fbe9803b4de47c/lib/math/ldexpl.c': HTTP error 404
       For full logs, run:
         nix log /nix/store/nhly78yfmvbgywy8vp3wf0xxaly88jf2-ldexpl.c.drv
error: Cannot build '/nix/store/vpwxhdhb94lqznz0jimq4dplbp24gy1z-mes-libc-0.27.1-builder.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/v8mrfqbzd54616m03qznblgmsv06h0pk-mes-libc-0.27.1-builder
error: Cannot build '/nix/store/bpih3d5pb7j3y0kfnlli9sskqsdr4k52-mes-libc-0.27.1.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/ldv4sfjh498s4n8aqpgjh0cjkipffl3g-mes-libc-0.27.1
error: Cannot build '/nix/store/6jmwi2ljh99lc2r3hkp262jfs83ck2g6-crt-builder.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/f1gcys8px3jhnblmbxcw0a8wxabmzyz1-crt-builder
error: Cannot build '/nix/store/mg7p69q46y5s0r00572r2fmbs4sb9ldz-crt-builder.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/dq0abbc9ldqg40l1cplmv6j93542jr4a-crt-builder
error: Cannot build '/nix/store/7yj3vvqris00v6362gc1p655fk2wxym4-libc.a-builder.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/av6is625p2s8hymp0bj9gbcjwxjnzpsa-libc.a-builder
error: Cannot build '/nix/store/xvhgjkgvjnhz7sdmj3vvyfs76cvrc0y1-libc.a-builder.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/crxp150jyq140z3bgwpnyza5hw09frwl-libc.a-builder
error: Cannot build '/nix/store/rqb3vv14dnig2c307dwxmsfccvhkns3g-libgetopt.a-builder.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/vl6r3fqb9ykb4fdfqdbx4gqidpzhhfn2-libgetopt.a-builder
error: Cannot build '/nix/store/zf074yryp0bqrdgphqpib0y9hlgq6fhp-libgetopt.a-builder.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/9kpzcm1ixjq31fpjy4pj1727ckxc957y-libgetopt.a-builder
error: Cannot build '/nix/store/jchclid0pjminyygyzqg6v0cqywwhq0y-stdenv-linux.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/kq3fzbl0kl9x92q9rb9x91pmivn0bjjw-stdenv-linux
error: Cannot build '/nix/store/mgsrszj2gqjfg6xx1rvsnb6q3zm5zm7v-stdenv-linux.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/1xlzyad7z5yzqg3nriy06qg8cjyx9s68-stdenv-linux
error: Cannot build '/nix/store/m9sfd1bdq1b3jdr718any0p2v9bapjsk-tinycc-bootstrappable-unstable-2024-07-07-builder.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/57pf9lpijxsqglkvzkfgzgw1c0d2y5an-tinycc-bootstrappable-unstable-2024-07-07-builder
error: Cannot build '/nix/store/pki0g7p2if778vw7iakq6ccqkvgnfxmw-tinycc-bootstrappable-unstable-2024-07-07-source-builder.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/mn70kimy89vysr0lpv33jrxwki2v5d62-tinycc-bootstrappable-unstable-2024-07-07-source-builder
error: Cannot build '/nix/store/lcifcsd55rk38jyygsc4blm78d1f6y9x-tinycc-mes-unstable-2025-12-03-builder.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/0nirvzzh6blx14hc1116fimb0scydh99-tinycc-mes-unstable-2025-12-03-builder
error: Cannot build '/nix/store/31a17q5k43c29jgk0jlbrp5jqjr5d61z-security-wrapper-chsh-x86_64-unknown-linux-musl.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/68pjj6m4yyn8m9m6f5nk0yw13lc9vsyi-security-wrapper-chsh-x86_64-unknown-linux-musl
error: Cannot build '/nix/store/gm45vbknpq90jmx101472brvx4qkq27x-stub-ld-x86_64-unknown-linux-musl.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/bq9325i6v50czz5s0jxvyl2z1zkgs98n-stub-ld-x86_64-unknown-linux-musl
error: Cannot build '/nix/store/xa0qaxrrzh41r8814b6sgb4snl3p8ws7-nixos-tmpfiles.d.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/va8rmivg2yyr18xl3n3jxriy3aafvsw3-nixos-tmpfiles.d
error: Cannot build '/nix/store/2lc5zzyx5c4wficzq6mfr7f63xpc46rl-unit-script-suid-sgid-wrappers-start.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/k3gzfhba269qfijnnya8w9xn9r2cr5dl-unit-script-suid-sgid-wrappers-start
error: Cannot build '/nix/store/33vxvvqpxy71qnjzlfqc1bm2sbdp6qwp-tmpfiles.d.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/z9j9qwrlfn2nna5gpchhqpqyrh4jwi2b-tmpfiles.d
error: Cannot build '/nix/store/0g63hsfjqq94iva4l9577y77gm92c5pj-unit-suid-sgid-wrappers.service.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/a51qs6x1cz2jn8k19brag0n0k6j1bh2m-unit-suid-sgid-wrappers.service
error: Cannot build '/nix/store/rag5kfciw840v88qlv84s8rjpjdlfp9g-etc.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/cw0v3f5d41c69aqkhdnla0bbvmr55hcv-etc
error: Cannot build '/nix/store/wwyi6sjf8zynspg14mfg0zqzmav5gla2-nixos-system-nixos-llm-26.05.20260223.2fc6539.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/i8v2jash1x57w4gd7daq9nlp9km8q9ql-nixos-system-nixos-llm-26.05.20260223.2fc6539
Command 'nix --extra-experimental-features 'nix-command flakes' build --print-out-paths '/etc/nixos#nixosConfigurations."nixos-llm".config.system.build.toplevel' --no-link' returned non-zero exit status 1.
```

### Additional context

I am using using cache.nixos-cuda.org but that shouldnt matter here, right?

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.65, NixOS, 26.05 (Yarara), 26.05.20260116.e4bae1b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2+2`
 - nixpkgs: `/nix/store/kfcxqcxb9hcq6x33sg4cmwakbb1ifwg9-source`

### Notify maintainers

@onemoresuza 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/494264
