From: "auctumnus" <auctumnus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: nvidia-x11
Date: Fri, 17 Apr 2026 16:40:58 +0000
Message-ID: <510962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/510962
X-GitHub-Login: auctumnus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

1. Attempt to build `nvidia-x11` as part of `nvidia-open`.
2. Receive this failure.

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output

```console
nvidia/nv-mmap.c: In function 'nv_vma_enter_locked':
nvidia/nv-mmap.c:867:24: error: 'VMA_LOCK_OFFSET' undeclared (first use in this function); did you mean 'VGA_CRTC_OFFSET'?
  867 |     NvU32 tgt_refcnt = VMA_LOCK_OFFSET;
      |                        ^~~~~~~~~~~~~~~
      |                        VGA_CRTC_OFFSET
nvidia/nv-mmap.c:867:24: note: each undeclared identifier is reported only once for each function it appears in
nvidia/nv-mmap.c: In function 'nv_vma_start_write':
nvidia/nv-mmap.c:919:9: error: too many arguments to function '__is_vma_write_locked'; expected 1, have 2
  919 |     if (__is_vma_write_locked(vma, &mm_lock_seq))
      |         ^~~~~~~~~~~~~~~~~~~~~      ~~~~~~~~~~~~
In file included from /nix/store/ka67fpq075asbabcs5mih1m7aw8swa61-linux-7.0-dev/lib/modules/7.0.0/source/arch/x86/include/asm/uaccess.h:12,
                 from /nix/store/ka67fpq075asbabcs5mih1m7aw8swa61-linux-7.0-dev/lib/modules/7.0.0/source/include/linux/uaccess.h:13,
                 from /nix/store/ka67fpq075asbabcs5mih1m7aw8swa61-linux-7.0-dev/lib/modules/7.0.0/source/include/linux/sched/task.h:13,
                 from /nix/store/ka67fpq075asbabcs5mih1m7aw8swa61-linux-7.0-dev/lib/modules/7.0.0/source/include/linux/sched/signal.h:9,
                 from ././common/inc/nv-lock.h:33,
                 from ././common/inc/nv-linux.h:32,
                 from nvidia/nv-mmap.c:27:
/nix/store/ka67fpq075asbabcs5mih1m7aw8swa61-linux-7.0-dev/lib/modules/7.0.0/source/include/linux/mmap_lock.h:282:20: note: declared here
  282 | static inline bool __is_vma_write_locked(struct vm_area_struct *vma)
      |                    ^~~~~~~~~~~~~~~~~~~~~
nvidia/nv-mmap.c:928:42: error: 'VMA_LOCK_OFFSET' undeclared (first use in this function); did you mean 'VGA_CRTC_OFFSET'?
  928 |         detached = refcount_sub_and_test(VMA_LOCK_OFFSET, &vma->vm_refcnt);
      |                                          ^~~~~~~~~~~~~~~
      |                                          VGA_CRTC_OFFSET
make[4]: *** [/nix/store/ka67fpq075asbabcs5mih1m7aw8swa61-linux-7.0-dev/lib/modules/7.0.0/source/scripts/Makefile.build:289: nvidia/nv-mmap.o] Error 1
make[4]: *** Waiting for unfinished jobs....
nvidia/nv-vm.c:412:11: warning: no previous prototype for 'nv_init_page_pools' [-Wmissing-prototypes]
  412 | NV_STATUS nv_init_page_pools(void) { return NV_OK; }
      |           ^~~~~~~~~~~~~~~~~~
nvidia/nv-vm.c:413:6: warning: no previous prototype for 'nv_destroy_page_pools' [-Wmissing-prototypes]
  413 | void nv_destroy_page_pools(void) {}
      |      ^~~~~~~~~~~~~~~~~~~~~
nvidia/nv-vm.c:414:14: warning: no previous prototype for 'nv_mem_pool_alloc_pages' [-Wmissing-prototypes]
  414 | unsigned int nv_mem_pool_alloc_pages(nv_page_pool_t *mem_pool, nv_alloc_t *at) { return 0; }
      |              ^~~~~~~~~~~~~~~~~~~~~~~
nvidia/nv-vm.c:415:11: warning: no previous prototype for 'nv_mem_pool_free_pages' [-Wmissing-prototypes]
  415 | NV_STATUS nv_mem_pool_free_pages(nv_page_pool_t *mem_pool, nv_alloc_t *at) { return NV_OK; }
      |           ^~~~~~~~~~~~~~~~~~~~~~
make[3]: *** [/nix/store/ka67fpq075asbabcs5mih1m7aw8swa61-linux-7.0-dev/lib/modules/7.0.0/source/Makefile:2105: .] Error 2
make[2]: *** [/nix/store/ka67fpq075asbabcs5mih1m7aw8swa61-linux-7.0-dev/lib/modules/7.0.0/source/Makefile:248: __sub-make] Error 2
make[2]: Leaving directory '/build/NVIDIA-Linux-x86_64-590.48.01/kernel'
make[1]: *** [Makefile:248: __sub-make] Error 2
make[1]: Leaving directory '/nix/store/ka67fpq075asbabcs5mih1m7aw8swa61-linux-7.0-dev/lib/modules/7.0.0/source'
make: *** [Makefile:138: modules] Error 2
```

### Additional context

(I'm actually unsure if Hydra builds this; at the moment I'm getting a 500. To my knowledge, Hydra doesn't try to build this package, because it's unfree?)

Looks at least to be different than the last nvidia-x11 failure I can find in the search (in #489947), so I'm relatively sure this is not a duplicate.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.19.8, NixOS, 26.05 (Yarara), 26.05.20260318.b40629e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.3`
 - nixpkgs: `/nix/store/ap9dpkyzikzzh04259wlsvha2mw455x4-source`

### Notify maintainers

@Kiskae @edwtjo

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
GitHub: https://github.com/NixOS/nixpkgs/issues/510962
