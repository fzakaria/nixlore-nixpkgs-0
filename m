From: "s9gf4ult" <s9gf4ult@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: linux_7_2.ddcci-driver
Date: Tue, 18 Aug 2026 19:54:51 +0000
Message-ID: <554041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/554041
X-GitHub-Login: s9gf4ult
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

nix build '.#linuxKernel.packages.linux_7_2.ddcci-driver'
at` the cacac5ac351a010599d9f9d106acfed25a8e4c77

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/342512016

### Relevant log output
```console
make[1]: Entering directory '/build/source/ddcci'
make -C "/nix/store/azf5l25z6shjav7w7d3mkdba4wzgknl2-linux-7.2-dev/lib/modules/7.2.0/build" M=/build/source/ddcci modules
make[2]: Entering directory '/nix/store/azf5l25z6shjav7w7d3mkdba4wzgknl2-linux-7.2-dev/lib/modules/7.2.0/build'
make[3]: Entering directory '/build/source/ddcci'
  CC [M]  ddcci.o
ddcci.c: In function 'ddcci_attr_prot_show':
ddcci.c:768:17: error: implicit declaration of function 'strncpy' [-Wimplicit-function-declaration]
  768 |                 strncpy(buf, device->prot, PAGE_SIZE);
      |                 ^~~~~~~
ddcci.c:29:1: note: include '<string.h>' or provide a declaration of 'strncpy'
   28 | #include <linux/ddcci.h>
  +++ |+#include <string.h>
   29 |
ddcci.c:768:17: warning: incompatible implicit declaration of built-in function 'strncpy' [-Wbuiltin-declaration-mismatch]
  768 |                 strncpy(buf, device->prot, PAGE_SIZE);
      |                 ^~~~~~~
ddcci.c:768:17: note: include '<string.h>' or provide a declaration of 'strncpy'
ddcci.c: In function 'ddcci_attr_type_show':
ddcci.c:790:17: warning: incompatible implicit declaration of built-in function 'strncpy' [-Wbuiltin-declaration-mismatch]
  790 |                 strncpy(buf, device->type, PAGE_SIZE);
      |                 ^~~~~~~
ddcci.c:790:17: note: include '<string.h>' or provide a declaration of 'strncpy'
ddcci.c: In function 'ddcci_attr_model_show':
ddcci.c:812:17: warning: incompatible implicit declaration of built-in function 'strncpy' [-Wbuiltin-declaration-mismatch]
  812 |                 strncpy(buf, device->model, PAGE_SIZE);
      |                 ^~~~~~~
ddcci.c:812:17: note: include '<string.h>' or provide a declaration of 'strncpy'
ddcci.c: In function 'ddcci_attr_vendor_show':
ddcci.c:834:17: warning: incompatible implicit declaration of built-in function 'strncpy' [-Wbuiltin-declaration-mismatch]
  834 |                 strncpy(buf, device->vendor, PAGE_SIZE);
      |                 ^~~~~~~
ddcci.c:834:17: note: include '<string.h>' or provide a declaration of 'strncpy'
ddcci.c: In function 'ddcci_attr_module_show':
ddcci.c:856:17: warning: incompatible implicit declaration of built-in function 'strncpy' [-Wbuiltin-declaration-mismatch]
  856 |                 strncpy(buf, device->module, PAGE_SIZE);
      |                 ^~~~~~~
ddcci.c:856:17: note: include '<string.h>' or provide a declaration of 'strncpy'
make[5]: *** [/nix/store/azf5l25z6shjav7w7d3mkdba4wzgknl2-linux-7.2-dev/lib/modules/7.2.0/source/scripts/Makefile.build:289: ddcci.o] Error 1
make[4]: *** [/nix/store/azf5l25z6shjav7w7d3mkdba4wzgknl2-linux-7.2-dev/lib/modules/7.2.0/source/Makefile:2187: .] Error 2
make[3]: *** [/nix/store/azf5l25z6shjav7w7d3mkdba4wzgknl2-linux-7.2-dev/lib/modules/7.2.0/source/Makefile:248: __sub-make] Error 2
make[3]: Leaving directory '/build/source/ddcci'
make[2]: *** [/nix/store/azf5l25z6shjav7w7d3mkdba4wzgknl2-linux-7.2-dev/lib/modules/7.2.0/source/Makefile:248: __sub-make] Error 2
make[2]: Leaving directory '/nix/store/azf5l25z6shjav7w7d3mkdba4wzgknl2-linux-7.2-dev/lib/modules/7.2.0/build'
make[1]: *** [Makefile:38: ddcci.ko] Error 2
```
### Additional context

Needed for `ddccontrol`

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.1.8, NixOS, 26.11 (Zokor), 26.11.20260816.e5bdc4a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - nixpkgs: `/nix/store/rd49sb5is1wap50ifnlm5amjpabwbdk1-source`

### Notify maintainers

@kiike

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
GitHub: https://github.com/NixOS/nixpkgs/issues/554041
