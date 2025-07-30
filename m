From: "redchess64" <redchess64@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: linuxKernel.packages.linux_6_16.nvidia_x11_latest_open
Date: Wed, 30 Jul 2025 14:58:09 +0000
Message-ID: <429624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/429624
X-GitHub-Login: redchess64
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Steps to reproduce

run `nix-build -A linuxKernel.packages.linux_6_16.nvidia_x11_latest_open` in the root of nixpkgs 25.05
the (probably inefficent) way i got nixpkgs 25.05 is 
```
$ git clone https://github.com/NixOS/nixpkgs.git
$ git checkout nixos-25.05
```

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

i am unsure to the correctness of the status i put down for hydra as i get a "500 internal server error" whenever i search anything related to nvidia

### Relevant log output

```console
nvidia/nv-dmabuf.c:844:9: error: implicit declaration of function 'dma_buf_attachment_is_dynamic' [-Wimplicit-function-declaration]
  844 |         dma_buf_attachment_is_dynamic(attachment) &&
      |         ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~
  CC [M]  nvidia/os-registry.o
  CC [M]  nvidia/os-usermap.o
  CC [M]  nvidia/nv-modeset-interface.o
  CC [M]  nvidia/nv-pci-table.o
make[5]: *** [/nix/store/l837ccxwg988mx8nsgy54x35w79v5f3q-linux-6.16-dev/lib/modules/6.16.0/source/scripts/Makefile.build:287: nvidia/nv-dmabuf.o] Error 1
make[5]: *** Waiting for unfinished jobs....
make[4]: *** [/nix/store/l837ccxwg988mx8nsgy54x35w79v5f3q-linux-6.16-dev/lib/modules/6.16.0/source/Makefile:2003: .] Error 2
make[3]: *** [/nix/store/l837ccxwg988mx8nsgy54x35w79v5f3q-linux-6.16-dev/lib/modules/6.16.0/source/Makefile:248: __sub-make] Error 2
make[3]: Leaving directory '/build/source/kernel-open'
make[2]: *** [Makefile:248: __sub-make] Error 2
make[2]: Leaving directory '/nix/store/l837ccxwg988mx8nsgy54x35w79v5f3q-linux-6.16-dev/lib/modules/6.16.0/source'
make[1]: *** [Makefile:115: modules] Error 2
make[1]: Leaving directory '/build/source/kernel-open'
make: *** [Makefile:59: modules] Error 2
error: builder for '/nix/store/fk8j8f15p7k00l4nf9nn2vfkd4x96yc3-nvidia-open-6.16-570.153.02.drv' failed with exit code 2;
       last 25 log lines:
       > ././common/inc/nv-linux.h:578:37: warning: suggest braces around empty body in an 'if' statement [-Wempty-body]
       >   578 |             NV_MEMDBG_ADD(ptr, size); \
       >       |                                     ^
       > nvidia/nv.c:3881:9: note: in expansion of macro 'NV_KMALLOC_ATOMIC'
       >  3881 |         NV_KMALLOC_ATOMIC(nvet, sizeof(nvidia_event_t));
       >       |         ^~~~~~~~~~~~~~~~~
       >   CC [M]  nvidia/os-pci.o
       > nvidia/nv-dmabuf.c: In function 'nv_dma_buf_map':
       > nvidia/nv-dmabuf.c:844:9: error: implicit declaration of function 'dma_buf_attachment_is_dynamic' [-Wimplicit-function-declaration]
       >   844 |         dma_buf_attachment_is_dynamic(attachment) &&
       >       |         ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~
       >   CC [M]  nvidia/os-registry.o
       >   CC [M]  nvidia/os-usermap.o
       >   CC [M]  nvidia/nv-modeset-interface.o
       >   CC [M]  nvidia/nv-pci-table.o
       > make[5]: *** [/nix/store/l837ccxwg988mx8nsgy54x35w79v5f3q-linux-6.16-dev/lib/modules/6.16.0/source/scripts/Makefile.build:287: nvidia/nv-dmabuf.o] Error 1
       > make[5]: *** Waiting for unfinished jobs....
       > make[4]: *** [/nix/store/l837ccxwg988mx8nsgy54x35w79v5f3q-linux-6.16-dev/lib/modules/6.16.0/source/Makefile:2003: .] Error 2
       > make[3]: *** [/nix/store/l837ccxwg988mx8nsgy54x35w79v5f3q-linux-6.16-dev/lib/modules/6.16.0/source/Makefile:248: __sub-make] Error 2
       > make[3]: Leaving directory '/build/source/kernel-open'
       > make[2]: *** [Makefile:248: __sub-make] Error 2
       > make[2]: Leaving directory '/nix/store/l837ccxwg988mx8nsgy54x35w79v5f3q-linux-6.16-dev/lib/modules/6.16.0/source'
       > make[1]: *** [Makefile:115: modules] Error 2
       > make[1]: Leaving directory '/build/source/kernel-open'
       > make: *** [Makefile:59: modules] Error 2
       For full logs, run:
         nix log /nix/store/fk8j8f15p7k00l4nf9nn2vfkd4x96yc3-nvidia-open-6.16-570.153.02.drv
```

### Additional context

full logs can be found at: https://pastebin.com/bEgDHHKs

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.15.8, NixOS, 25.05 (Warbler), 25.05.20250726.13e8d35`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - channels(root): `"nixos-24.11"`
 - nixpkgs: `/nix/store/vjk8x60zj28wj5n07276s0cj7594bncn-source`



### Notify maintainers

@NickCao 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/429624
