From: "lalishansh" <lalishansh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: nvidia-open
Date: Sun, 23 Aug 2026 20:46:59 +0000
Message-ID: <555854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/555854
X-GitHub-Login: lalishansh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Steps to reproduce
```
hardware.nvidia = {
    # Modesetting is required.
    modesetting.enable = true;

    powerManagement.enable = true;
    powerManagement.finegrained = true;

    open = true; // <<--- HERE

    nvidiaSettings = true;

    prime = {
      offload = {
        enable = true;
        enableOffloadCmd = true;
      };
  	};
  };
```
### Can Hydra reproduce this build failure?

Please select the Hydra Status.

### Link to Hydra build job

_No response_

### Relevant log output
```console
nvidia-open>  CONFTEST: ib_peer_memory_symbols
nvidia-open>   CC [M]  nvidia/nv-platform.o
nvidia-open>   CC [M]  nvidia/nv-dsi-parse-panel-props.o
nvidia-open>   CC [M]  nvidia/nv-bpmp.o
nvidia-open>   CC [M]  nvidia/nv-gpio.o
nvidia-open>   CC [M]  nvidia/nv-backlight.o
nvidia-open>   CC [M]  nvidia/nv-imp.o
nvidia-open>   CC [M]  nvidia/nv-platform-pm.o
nvidia-open>   CC [M]  nvidia/nv-ipc-soc.o
nvidia-open>   CC [M]  nvidia/nv.o
nvidia-open>   CC [M]  nvidia/nv-pci.o
nvidia-open>   CC [M]  nvidia/nv-dmabuf.o
nvidia-open>   CC [M]  nvidia/nv-nano-timer.o
nvidia-open>   CC [M]  nvidia/nv-acpi.o
nvidia-open>   CC [M]  nvidia/nv-cray.o
nvidia-open>   CC [M]  nvidia/nv-dma.o
nvidia-open>   CC [M]  nvidia/nv-i2c.o
nvidia-open>   CC [M]  nvidia/nv-mmap.o
nvidia-open> nvidia/nv-imp.c: In function 'nv_imp_get_import_data':
nvidia-open> nvidia/nv-imp.c:133:5: warning: this use of 'defined' may not be portable [-Wexpansion-to-defined]
nvidia-open>   133 | #if IMP_SUPPORT_FUNCTIONS_PRESENT
nvidia-open>       |     ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~
nvidia-open> nvidia/nv-imp.c:133:1: warning: this use of 'defined' may not be portable [-Wexpansion-to-defined]
nvidia-open>   133 | #if IMP_SUPPORT_FUNCTIONS_PRESENT
nvidia-open>       | ^~~~~~~~~~~~~~~~~~~
nvidia-open> nvidia/nv-imp.c: In function 'nv_imp_enable_disable_rfl':
nvidia-open> nvidia/nv-imp.c:171:5: warning: this use of 'defined' may not be portable [-Wexpansion-to-defined]
nvidia-open>   171 | #if IMP_SUPPORT_FUNCTIONS_PRESENT
nvidia-open>       |     ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~
nvidia-open> nvidia/nv-imp.c:171:1: warning: this use of 'defined' may not be portable [-Wexpansion-to-defined]
nvidia-open>   171 | #if IMP_SUPPORT_FUNCTIONS_PRESENT
nvidia-open>       | ^~~~~~~~~~~~~~~~~~~
nvidia-open> nvidia/nv-imp.c: In function 'nv_imp_icc_get':
nvidia-open> nvidia/nv-imp.c:230:5: warning: this use of 'defined' may not be portable [-Wexpansion-to-defined]
nvidia-open>   230 | #if ICC_SUPPORT_FUNCTIONS_PRESENT && NV_SUPPORTS_PLATFORM_DEVICE
nvidia-open>       |     ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~
nvidia-open> nvidia/nv-imp.c: In function 'nv_imp_icc_put':
nvidia-open> nvidia/nv-imp.c:305:5: warning: this use of 'defined' may not be portable [-Wexpansion-to-defined]
nvidia-open>   305 | #if ICC_SUPPORT_FUNCTIONS_PRESENT
nvidia-open>       |     ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~
nvidia-open> nvidia/nv-imp.c: In function 'nv_imp_icc_set_bw':
nvidia-open> nvidia/nv-imp.c:364:5: warning: this use of 'defined' may not be portable [-Wexpansion-to-defined]
nvidia-open>   364 | #if ICC_SUPPORT_FUNCTIONS_PRESENT && NV_SUPPORTS_PLATFORM_DEVICE
nvidia-open>       |     ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~
nvidia-open>   CC [M]  nvidia/nv-p2p.o
nvidia-open>   CC [M]  nvidia/nv-pat.o
nvidia-open>   CC [M]  nvidia/nv-procfs.o
nvidia-open>   CC [M]  nvidia/nv-usermap.o
nvidia-open>   CC [M]  nvidia/nv-vm.o
nvidia-open>   CC [M]  nvidia/nv-vtophys.o
nvidia-open>   CC [M]  nvidia/os-interface.o
nvidia-open>   CC [M]  nvidia/os-mlock.o
nvidia-open>   CC [M]  nvidia/os-pci.o
nvidia-open>   CC [M]  nvidia/os-registry.o
nvidia-open>   CC [M]  nvidia/os-usermap.o
nvidia-open>   CC [M]  nvidia/nv-modeset-interface.o
nvidia-open>   CC [M]  nvidia/nv-pci-table.o
nvidia-open>   CC [M]  nvidia/nv-kthread-q.o
nvidia-open> nvidia/nv-vm.c:585:1: warning: no previous prototype for 'nv_mem_pool_alloc_pages' [-Wmissing-prototypes]
nvidia-open>   585 | nv_mem_pool_alloc_pages
nvidia-open>       | ^~~~~~~~~~~~~~~~~~~~~~~
nvidia-open> nvidia/nv-vm.c:691:1: warning: no previous prototype for 'nv_mem_pool_destroy' [-Wmissing-prototypes]
nvidia-open>   691 | nv_mem_pool_destroy(nv_page_pool_t *mem_pool)
nvidia-open>       | ^~~~~~~~~~~~~~~~~~~
nvidia-open> nvidia/nv-vm.c:716:17: warning: no previous prototype for 'nv_mem_pool_init' [-Wmissing-prototypes]
nvidia-open>   716 | nv_page_pool_t* nv_mem_pool_init(int node_id, unsigned int order)
nvidia-open>       |                 ^~~~~~~~~~~~~~~~
nvidia-open> nvidia/nv-vm.c:770:1: warning: no previous prototype for 'nv_mem_pool_free_pages' [-Wmissing-prototypes]
nvidia-open>   770 | nv_mem_pool_free_pages
nvidia-open>       | ^~~~~~~~~~~~~~~~~~~~~~
nvidia-open> nvidia/nv-vm.c:846:11: warning: no previous prototype for 'nv_init_page_pools' [-Wmissing-prototypes]
nvidia-open>   846 | NV_STATUS nv_init_page_pools(void)
nvidia-open>       |           ^~~~~~~~~~~~~~~~~~
nvidia-open> nvidia/nv-vm.c:872:6: warning: no previous prototype for 'nv_destroy_page_pools' [-Wmissing-prototypes]
nvidia-open>   872 | void nv_destroy_page_pools(void)
nvidia-open>       |      ^~~~~~~~~~~~~~~~~~~~~
nvidia-open> nvidia/os-interface.c: In function 'os_get_current_process_name':
nvidia-open> nvidia/os-interface.c:764:5: error: implicit declaration of function 'strncpy' [-Wimplicit-function-declaration]
nvidia-open>   764 |     strncpy(buf, current->comm, len - 1);
nvidia-open>       |     ^~~~~~~
nvidia-open> nvidia/os-interface.c:42:1: note: 'strncpy' is defined in header '<string.h>'; this is probably fixable by adding '#include <string.h>'
nvidia-open>    41 | #include <linux/pid_namespace.h>
nvidia-open>   +++ |+#include <string.h>
nvidia-open>    42 | #if defined(CONFIG_LOCKDEP)
nvidia-open>   CC [M]  nvidia/nv-memdbg.o
nvidia-open>   CC [M]  nvidia/nv-report-err.o
nvidia-open> make[5]: *** [/nix/store/XXXX-linux-7.2-dev/lib/modules/7.2.0/source/scripts/Makefile.build:289: nvidia/os-interface.o] Error 1
nvidia-open> make[5]: *** Waiting for unfinished jobs....
nvidia-open> make[4]: *** [/nix/store/XXXX-linux-7.2-dev/lib/modules/7.2.0/source/Makefile:2187: .] Error 2
nvidia-open> make[3]: *** [/nix/store/XXXX-linux-7.2-dev/lib/modules/7.2.0/source/Makefile:248: __sub-make] Error 2
nvidia-open> make[3]: Leaving directory '/build/source/kernel-open'
nvidia-open> make[2]: *** [Makefile:248: __sub-make] Error 2
nvidia-open> make[2]: Leaving directory '/nix/store/XXXX-linux-7.2-dev/lib/modules/7.2.0/source'
nvidia-open> make[1]: *** [Makefile:115: modules] Error 2
nvidia-open> make[1]: Leaving directory '/build/source/kernel-open'
nvidia-open> make: *** [Makefile:59: modules] Error 2
error: Cannot build '/nix/store/XXXX-nvidia-open-595.71.05-7.2.drv'.
       Reason: builder failed with exit code 2.
       Output paths:
         /nix/store/XXXX-nvidia-open-595.71.05-7.2
error: Cannot build '/nix/store/XXXX-linux-7.2-modules.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/XXXX-linux-7.2-modules
```
### Additional context

_No response_

### System metadata

this path will be fetched (18.7 KiB download, 59.9 KiB unpacked):
  /nix/store/XXXX-stdenv-linux
copying path '/nix/store/XXXX-stdenv-linux' from 'https://cache.nixos.org'

 - system: `"x86_64-linux"`
 - host os: `Linux 7.1.7, NixOS, 26.05 (Yarara), 26.05.20260809.fcb8fcd`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - channels(root): `"nixos-25.05"`
 - nixpkgs: `/nix/store/XXXX-source`

### Notify maintainers

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/555854
