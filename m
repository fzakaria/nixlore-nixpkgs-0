From: "Sir-DotJ" <Sir-DotJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: linuxKernel.packages.linux_6_16.nvidia_x11_latest_open
Date: Thu, 14 Aug 2025 11:10:54 +0000
Message-ID: <429624.c3188065218@nixpkgs.nixlore.dev>
In-Reply-To: <429624@nixpkgs.nixlore.dev>
References: <429624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/429624#issuecomment-3188065218
X-GitHub-Login: Sir-DotJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Having the same issue when trying to apply Nvidia:
services.xserver.videoDrivers = ["nvidia"];
hardware.nvidia.open = true;
hardware.nvidia.modesetting.enable = true;

Kernel version:
boot.kernelPackages = pkgs.linuxPackages_latest;
(6.16.0)

NixOS: 25.05

hardware.nvidia.package was not set to anything

End of the rebuild switch output:
```
In file included from nvidia/os-interface.c:27:
nvidia/os-interface.c: In function 'os_alloc_mem':
././common/inc/nv-linux.h:578:37: warning: suggest braces around empty body in an 'if' statement [-Wempty-body]
  578 |             NV_MEMDBG_ADD(ptr, size); \
      |                                     ^
nvidia/os-interface.c:638:13: note: in expansion of macro 'NV_KMALLOC_ATOMIC'
  638 |             NV_KMALLOC_ATOMIC(*address, alloc_size);
      |             ^~~~~~~~~~~~~~~~~
././common/inc/nv-linux.h:593:37: warning: suggest braces around empty body in an 'if' statement [-Wempty-body]
  593 |             NV_MEMDBG_ADD(ptr, size); \
      |                                     ^
nvidia/os-interface.c:644:13: note: in expansion of macro 'NV_KMALLOC_NO_OOM'
  644 |             NV_KMALLOC_NO_OOM(*address, alloc_size);
      |             ^~~~~~~~~~~~~~~~~
nvidia/os-interface.c: In function 'os_queue_work_item':
././common/inc/nv-linux.h:578:37: warning: suggest braces around empty body in an 'if' statement [-Wempty-body]
  578 |             NV_MEMDBG_ADD(ptr, size); \
      |                                     ^
nvidia/os-interface.c:1185:5: note: in expansion of macro 'NV_KMALLOC_ATOMIC'
 1185 |     NV_KMALLOC_ATOMIC(oqd, sizeof(os_queue_data_t));
      |     ^~~~~~~~~~~~~~~~~
nvidia/os-interface.c: In function 'os_alloc_wait_queue':
././common/inc/nv-linux.h:564:37: warning: suggest braces around empty body in an 'if' statement [-Wempty-body]
  564 |             NV_MEMDBG_ADD(ptr, size); \
      |                                     ^
nvidia/os-interface.c:2081:5: note: in expansion of macro 'NV_KMALLOC'
 2081 |     NV_KMALLOC(*wq, sizeof(os_wait_queue));
      |     ^~~~~~~~~~
In file included from ././common/inc/nv-dmabuf.h:27,
                 from nvidia/nv-dmabuf.c:24:
nvidia/nv-dmabuf.c: In function 'nv_dma_buf_alloc_file_private':
././common/inc/nv-linux.h:571:37: warning: suggest braces around empty body in an 'if' statement [-Wempty-body]
  571 |             NV_MEMDBG_ADD(ptr, size); \
      |                                     ^
nvidia/nv-dmabuf.c:139:5: note: in expansion of macro 'NV_KZALLOC'
  139 |     NV_KZALLOC(priv, sizeof(nv_dma_buf_file_private_t));
      |     ^~~~~~~~~~
nvidia/nv-dmabuf.c: In function 'nv_dma_buf_map_pages':
././common/inc/nv-linux.h:571:37: warning: suggest braces around empty body in an 'if' statement [-Wempty-body]
  571 |             NV_MEMDBG_ADD(ptr, size); \
      |                                     ^
nvidia/nv-dmabuf.c:665:5: note: in expansion of macro 'NV_KZALLOC'
  665 |     NV_KZALLOC(sgt, sizeof(struct sg_table));
      |     ^~~~~~~~~~
nvidia/nv-dmabuf.c: In function 'nv_dma_buf_map_pfns':
././common/inc/nv-linux.h:571:37: warning: suggest braces around empty body in an 'if' statement [-Wempty-body]
  571 |             NV_MEMDBG_ADD(ptr, size); \
      |                                     ^
nvidia/nv-dmabuf.c:749:5: note: in expansion of macro 'NV_KZALLOC'
  749 |     NV_KZALLOC(sgt, sizeof(struct sg_table));
      |     ^~~~~~~~~~
In file included from nvidia/nv-nano-timer.c:31:
nvidia/nv-nano-timer.c: In function 'nv_alloc_nano_timer':
././common/inc/nv-linux.h:564:37: warning: suggest braces around empty body in an 'if' statement [-Wempty-body]
  564 |             NV_MEMDBG_ADD(ptr, size); \
      |                                     ^
nvidia/nv-nano-timer.c:90:5: note: in expansion of macro 'NV_KMALLOC'
   90 |     NV_KMALLOC(nv_nstimer, sizeof(nv_nano_timer_t));
      |     ^~~~~~~~~~
  CC [M]  nvidia/os-mlock.o
{
  "file_format_version": "1.0.0",
  "ICD": {
    "library_path": "/nix/store/cqkfdricr7jx4gr6dvb23av0zm70kmm0-nvidia-x11-570.153.02-6.16/lib/libnvidia-egl-wayland.so.1"
  }
}
{
  "file_format_version": "1.0.0",
  "ICD": {
    "library_path": "/nix/store/cqkfdricr7jx4gr6dvb23av0zm70kmm0-nvidia-x11-570.153.02-6.16/lib/libEGL_nvidia.so.0"
  }
}
{
  "file_format_version": "1.0.0",
  "ICD": {
    "library_path": "/nix/store/cqkfdricr7jx4gr6dvb23av0zm70kmm0-nvidia-x11-570.153.02-6.16/lib/libnvidia-egl-xcb.so.1"
  }
}
{
  "file_format_version": "1.0.0",
  "ICD": {
    "library_path": "/nix/store/cqkfdricr7jx4gr6dvb23av0zm70kmm0-nvidia-x11-570.153.02-6.16/lib/libnvidia-egl-xlib.so.1"
  }
}
{
  "file_format_version": "1.0.0",
  "ICD": {
    "library_path": "/nix/store/cqkfdricr7jx4gr6dvb23av0zm70kmm0-nvidia-x11-570.153.02-6.16/lib/libnvidia-egl-gbm.so.1"
  }
}
In file included from nvidia/nv.c:34:
nvidia/nv.c: In function 'nvos_create_alloc':
././common/inc/nv-linux.h:571:37: warning: suggest braces around empty body in an 'if' statement [-Wempty-body]
  571 |             NV_MEMDBG_ADD(ptr, size); \
      |                                     ^
nvidia/nv.c:324:5: note: in expansion of macro 'NV_KZALLOC'
  324 |     NV_KZALLOC(at, sizeof(nv_alloc_t));
      |     ^~~~~~~~~~
nvidia/nv.c: In function 'nv_alloc_file_private':
././common/inc/nv-linux.h:571:37: warning: suggest braces around empty body in an 'if' statement [-Wempty-body]
  571 |             NV_MEMDBG_ADD(ptr, size); \
      |                                     ^
nvidia/nv.c:1003:5: note: in expansion of macro 'NV_KZALLOC'
 1003 |     NV_KZALLOC(nvlfp, sizeof(nv_linux_file_private_t));
      |     ^~~~~~~~~~
nvidia/nv.c: In function 'nvidia_ioctl':
././common/inc/nv-linux.h:564:37: warning: suggest braces around empty body in an 'if' statement [-Wempty-body]
  564 |             NV_MEMDBG_ADD(ptr, size); \
      |                                     ^
nvidia/nv.c:2398:5: note: in expansion of macro 'NV_KMALLOC'
 2398 |     NV_KMALLOC(arg_copy, arg_size);
      |     ^~~~~~~~~~
././common/inc/nv-linux.h:564:37: warning: suggest braces around empty body in an 'if' statement [-Wempty-body]
  564 |             NV_MEMDBG_ADD(ptr, size); \
      |                                     ^
nvidia/nv.c:2501:13: note: in expansion of macro 'NV_KMALLOC'
 2501 |             NV_KMALLOC(nvlfp->attached_gpus, arg_size);
      |             ^~~~~~~~~~
nvidia/nv-dmabuf.c: In function 'nv_dma_buf_map':
nvidia/nv-dmabuf.c:844:9: error: implicit declaration of function 'dma_buf_attachment_is_dynamic' [-Wimplicit-function-declaration]
  844 |         dma_buf_attachment_is_dynamic(attachment) &&
      |         ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~
nvidia/nv.c: In function 'nv_map_guest_pages':
././common/inc/nv-linux.h:564:37: warning: suggest braces around empty body in an 'if' statement [-Wempty-body]
  564 |             NV_MEMDBG_ADD(ptr, size); \
      |                                     ^
nvidia/nv.c:3131:5: note: in expansion of macro 'NV_KMALLOC'
 3131 |     NV_KMALLOC(pages, sizeof(struct page *) * page_count);
      |     ^~~~~~~~~~
nvidia/nv.c: In function 'nv_alloc_kernel_mapping':
././common/inc/nv-linux.h:564:37: warning: suggest braces around empty body in an 'if' statement [-Wempty-body]
  564 |             NV_MEMDBG_ADD(ptr, size); \
      |                                     ^
nvidia/nv.c:3626:13: note: in expansion of macro 'NV_KMALLOC'
 3626 |             NV_KMALLOC(pages, sizeof(struct page *) * page_count);
      |             ^~~~~~~~~~
nvidia/nv.c: In function 'nv_post_event':
././common/inc/nv-linux.h:578:37: warning: suggest braces around empty body in an 'if' statement [-Wempty-body]
  578 |             NV_MEMDBG_ADD(ptr, size); \
      |                                     ^
nvidia/nv.c:3881:9: note: in expansion of macro 'NV_KMALLOC_ATOMIC'
 3881 |         NV_KMALLOC_ATOMIC(nvet, sizeof(nvidia_event_t));
      |         ^~~~~~~~~~~~~~~~~
  CC [M]  nvidia/os-pci.o
In file included from ././common/inc/nv-pci.h:28,
                 from nvidia/nv-pci.c:26:
nvidia/nv-pci.c: In function 'nv_pci_probe':
././common/inc/nv-linux.h:571:37: warning: suggest braces around empty body in an 'if' statement [-Wempty-body]
  571 |             NV_MEMDBG_ADD(ptr, size); \
      |                                     ^
nvidia/nv-pci.c:774:5: note: in expansion of macro 'NV_KZALLOC'
  774 |     NV_KZALLOC(nvl, sizeof(nv_linux_state_t));
      |     ^~~~~~~~~~
make[5]: *** [/nix/store/2l0bd52ch90r0r1msj0banw4smii8igk-linux-6.16-dev/lib/modules/6.16.0/source/scripts/Makefile.build:287: nvidia/nv-dmabuf.o] Error 1
make[5]: *** Waiting for unfinished jobs....
nvidia/nv-mmap.c:333:5: warning: conflicting types for 'nv_encode_caching' due to enum/integer mismatch; have 'int(pgprot_t *, NvU32,  nv_memory_type_t)' {aka 'int(struct pgprot *, unsigned int,  nv_memory_type_t)'} [-Wenum-int-mismatch]
  333 | int nv_encode_caching(
      |     ^~~~~~~~~~~~~~~~~
In file included from ././common/inc/nv-linux.h:1777,
                 from nvidia/nv-mmap.c:29:
././common/inc/nv-proto.h:44:13: note: previous declaration of 'nv_encode_caching' with type 'int(pgprot_t *, NvU32,  NvU32)' {aka 'int(struct pgprot *, unsigned int,  unsigned int)'}
   44 | int         nv_encode_caching           (pgprot_t *, NvU32, NvU32);
      |             ^~~~~~~~~~~~~~~~~
In file included from nvidia/nv-procfs.c:27:
nvidia/nv-procfs.c: In function 'nv_procfs_open_file':
././common/inc/nv-linux.h:571:37: warning: suggest braces around empty body in an 'if' statement [-Wempty-body]
  571 |             NV_MEMDBG_ADD(ptr, size); \
      |                                     ^
nvidia/nv-procfs.c:273:5: note: in expansion of macro 'NV_KZALLOC'
  273 |     NV_KZALLOC(nvpp, sizeof(nv_procfs_private_t));
      |     ^~~~~~~~~~
make[4]: *** [/nix/store/2l0bd52ch90r0r1msj0banw4smii8igk-linux-6.16-dev/lib/modules/6.16.0/source/Makefile:2003: .] Error 2
make[3]: *** [/nix/store/2l0bd52ch90r0r1msj0banw4smii8igk-linux-6.16-dev/lib/modules/6.16.0/source/Makefile:248: __sub-make] Error 2
make[3]: Leaving directory '/build/source/kernel-open'
make[2]: *** [Makefile:248: __sub-make] Error 2
make[2]: Leaving directory '/nix/store/2l0bd52ch90r0r1msj0banw4smii8igk-linux-6.16-dev/lib/modules/6.16.0/source'
make[1]: *** [Makefile:115: modules] Error 2
make[1]: Leaving directory '/build/source/kernel-open'
make: *** [Makefile:59: modules] Error 2
error: builder for '/nix/store/fql6zz2rfvqv85hvgw68bpikha0d0bq1-nvidia-open-6.16-570.153.02.drv' failed with exit code 2
error: 1 dependencies of derivation '/nix/store/nm6gpnq4iig78gsd6isf81ky531zs325-linux-6.16-modules.drv' failed to build
error: 1 dependencies of derivation '/nix/store/kf0346b35cl8d4i2dwjzgzqnlmf8z1q2-nixos-system-nixos-25.05.808020.c5f08b62ed75.drv' failed to build
```
