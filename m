From: "Jayman2000" <Jayman2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: `linuxPackages_latest.drbd`
Date: Tue, 24 Feb 2026 18:42:57 +0000
Message-ID: <493749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/493749
X-GitHub-Login: Jayman2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

1. Create a file named `linuxPackages_latest-drbd.nix` that contains the following Nix expression:

    ```nix
    # This file is dedicated to the public domain using 🅭🄍1.0:
    # <https://creativecommons.org/publicdomain/zero/1.0>.
    let
      nixpkgsCommit = "391dad4ea25b433230fb7298c153c9c412f62ee5";
      nixpkgsDirectory = builtins.fetchTarball {
        url = "https://github.com/NixOS/nixpkgs/archive/${nixpkgsCommit}.tar.gz";
        sha256 = "18pxdkf4kn1naa477fn2ws9qn3591q3m8n4na9mhnfpb6xgl8rn4";
      };
      pkgs = import nixpkgsDirectory { };
    in
    pkgs.linuxPackages_latest.drbd
    ```
1. Attempt to build that Nix expression by running this command:

    ```bash
    nix-build <path to linuxPackages_latest-drbd.nix>
    ```
### Can Hydra reproduce this build failure?

Please select the Hydra Status.

### Link to Hydra build job

https://hydra.nixos.org/job/nixos/unstable/nixpkgs.linuxPackages_latest.drbd.x86_64-linux

### Relevant log output
```console
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/ziwyj83a71ir0wcw0rd274p01hbb32fp-drbd-9.2.16.tar.gz
source root is drbd-9.2.16
setting SOURCE_DATE_EPOCH to timestamp 1764066863 of file "drbd-9.2.16/.filelist"
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
patching script interpreter paths in .
./drbd/drbd-kernel-compat/build_cocci_cache.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/2hjsch59amjs3nbgh7ahcfzm2bfwl8zi-bash-5.3p9/bin/bash"
./drbd/drbd-kernel-compat/collect_compat_h.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/2hjsch59amjs3nbgh7ahcfzm2bfwl8zi-bash-5.3p9/bin/bash"
./drbd/drbd-kernel-compat/scripts/unused-patches.sh: interpreter directive changed from "#! /bin/sh" to "/nix/store/2hjsch59amjs3nbgh7ahcfzm2bfwl8zi-bash-5.3p9/bin/sh"
./drbd/drbd-kernel-compat/scripts/constant-tests.sh: interpreter directive changed from "#! /bin/bash" to "/nix/store/2hjsch59amjs3nbgh7ahcfzm2bfwl8zi-bash-5.3p9/bin/bash"
./drbd/drbd-kernel-compat/scripts/findunused.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/m1fw8l8y9ycxh5dzispbb7cwl6rra14l-python3-3.13.12/bin/python3"
./drbd/drbd-kernel-compat/scripts/unused-tests.sh: interpreter directive changed from "#! /bin/sh" to "/nix/store/2hjsch59amjs3nbgh7ahcfzm2bfwl8zi-bash-5.3p9/bin/sh"
./misc/pre-commit: interpreter directive changed from "#!/bin/bash" to "/nix/store/2hjsch59amjs3nbgh7ahcfzm2bfwl8zi-bash-5.3p9/bin/bash"
./misc/twopc-graph: interpreter directive changed from "#! /usr/bin/perl -w" to "/nix/store/4pfrhja4j3j5g4iwssn9w43sgihdf4wl-perl-5.42.0/bin/perl -w"
./misc/copy-to-mainline.sh: interpreter directive changed from "#! /bin/sh" to "/nix/store/2hjsch59amjs3nbgh7ahcfzm2bfwl8zi-bash-5.3p9/bin/sh"
./docker/entry.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/2hjsch59amjs3nbgh7ahcfzm2bfwl8zi-bash-5.3p9/bin/bash"
substituteStream() in derivation drbd-9.2.16: WARNING: '--replace' is deprecated, use --replace-{fail,warn,quiet}. (file 'Makefile')
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
no configure script, doing nothing
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
build flags: -j10 SHELL=/nix/store/2hjsch59amjs3nbgh7ahcfzm2bfwl8zi-bash-5.3p9/bin/bash CC=/nix/store/sca0pf46jmxva40qahkcwys5c1lvk6n2-gcc-15.2.0/bin/gcc LD=/nix/store/9nmzd62x45ayp4vmswvn6z45h6bzrsla-binutils-2.44/bin/ld AR=/nix/store/kbw2j1vag664b3sj3rjwz9v53cqx87sb-gcc-wrapper-15.2.0/bin/ar NM=/nix/store/kbw2j1vag664b3sj3rjwz9v53cqx87sb-gcc-wrapper-15.2.0/bin/nm STRIP=/nix/store/9nmzd62x45ayp4vmswvn6z45h6bzrsla-binutils-2.44/bin/strip OBJCOPY=/nix/store/kbw2j1vag664b3sj3rjwz9v53cqx87sb-gcc-wrapper-15.2.0/bin/objcopy OBJDUMP=/nix/store/kbw2j1vag664b3sj3rjwz9v53cqx87sb-gcc-wrapper-15.2.0/bin/objdump READELF=/nix/store/kbw2j1vag664b3sj3rjwz9v53cqx87sb-gcc-wrapper-15.2.0/bin/readelf HOSTCC=/nix/store/kbw2j1vag664b3sj3rjwz9v53cqx87sb-gcc-wrapper-15.2.0/bin/cc HOSTCXX=/nix/store/kbw2j1vag664b3sj3rjwz9v53cqx87sb-gcc-wrapper-15.2.0/bin/c++ HOSTAR=/nix/store/4yi6jj75bb5hhdzpzlxfyf69d35wsf2x-binutils-wrapper-2.44/bin/ar HOSTLD=/nix/store/4yi6jj75bb5hhdzpzlxfyf69d35wsf2x-binutils-wrapper-2.44/bin/ld ARCH=x86_64 CROSS_COMPILE= KBUILD_OUTPUT=/nix/store/m5ya7nan3zv38v0vzxchfcm0ryjnkmmh-linux-6.19.3-dev/lib/modules/6.19.3/build KDIR=/nix/store/m5ya7nan3zv38v0vzxchfcm0ryjnkmmh-linux-6.19.3-dev/lib/modules/6.19.3/build KVER=6.19.3 INSTALL_MOD_PATH=/nix/store/l05ahniv3gbh76hmvj34m56wf0agzk8y-drbd-9.2.16 M=\$\(sourceRoot\) SPAAS=false
Need a git checkout to regenerate drbd/.drbd_git_revision
make[1]: Entering directory '/build/drbd-9.2.16/drbd'

    Calling toplevel makefile of kernel source tree, which I believe is in
    KDIR=/nix/store/m5ya7nan3zv38v0vzxchfcm0ryjnkmmh-linux-6.19.3-dev/lib/modules/6.19.3/build

make -C /nix/store/m5ya7nan3zv38v0vzxchfcm0ryjnkmmh-linux-6.19.3-dev/lib/modules/6.19.3/build    "PRE_CFLAGS=" M=/build/drbd-9.2.16/drbd obj-m=dummy-for-compat.o dummy-for-compat-h.o
  COMPAT  have_sane_test_environment
  COMPAT  have_sane_test_environment_always_fail
  LN      build-current -> build-6.19.3/
  UPD     build-6.19.3/.drbd_kernelrelease
  LN      compat.h -> build-6.19.3/compat.h
  LN      .compat_test -> build-6.19.3/.compat_test
  LN      compat.6.19.3.h -> build-6.19.3/compat.h
  LN      .compat_test.6.19.3 -> build-6.19.3/.compat_test
  COMPAT  __vmalloc_has_2_params
  COMPAT  add_disk_returns_int
  COMPAT  before_4_13_kernel_read
  COMPAT  bio_alloc_has_4_params
  COMPAT  blk_alloc_disk_takes_queue_limits
  COMPAT  blkdev_get_by_path_has_holder_ops
  COMPAT  blkdev_issue_discard_takes_flags
  COMPAT  blkdev_issue_zeroout_discard
  COMPAT  blkdev_put_has_holder
  COMPAT  block_device_operations_open_takes_gendisk
  COMPAT  block_device_operations_release_takes_single_argument
  COMPAT  can_include_vermagic_h
  COMPAT  dax_direct_access_takes_mode
  COMPAT  fs_dax_get_by_bdev_takes_start_off
  COMPAT  fs_dax_get_by_bdev_takes_start_off_and_holder
  COMPAT  genl_policy_in_ops
  COMPAT  genlmsg_multicast_allns_has_4_params
  COMPAT  have_BIO_MAX_VECS
  COMPAT  have_CRYPTO_TFM_NEED_KEY
  COMPAT  have_GENHD_FL_NO_PART
  COMPAT  have_SHASH_DESC_ON_STACK
  COMPAT  have_WB_congested_enum
  COMPAT  have___bio_add_page
  COMPAT  have_allow_kernel_signal
  COMPAT  have_bdev_discard_granularity
  COMPAT  have_bdev_file_open_by_path
  COMPAT  have_bdev_max_discard_sectors
  COMPAT  have_bdev_nr_sectors
  COMPAT  have_bdev_open_by_path
  COMPAT  have_bdevname
  COMPAT  have_bdgrab
  COMPAT  have_bdi_congested
  COMPAT  have_bdi_congested_fn
  COMPAT  have_bio_advance_iter_single
  COMPAT  have_bio_alloc_clone
  COMPAT  have_bio_bi_bdev
  COMPAT  have_bio_bi_error
  COMPAT  have_bio_bi_opf
  COMPAT  have_bio_bi_status
  COMPAT  have_bio_clone_fast
  COMPAT  have_bio_max_segs
  COMPAT  have_bio_op_shift
  COMPAT  have_bio_set_dev
  COMPAT  have_bio_split_to_limits
  COMPAT  have_bio_start_io_acct
  COMPAT  have_bioset_init
  COMPAT  have_bioset_need_bvecs
  COMPAT  have_blk_alloc_disk
  COMPAT  have_blk_alloc_queue_rh
  COMPAT  have_blk_cleanup_disk
  COMPAT  have_blk_feat_stable_writes
  COMPAT  have_blk_mode_t
  COMPAT  have_blk_opf_t
  COMPAT  have_blk_qc_t_make_request
  COMPAT  have_blk_qc_t_submit_bio
  COMPAT  have_blk_queue_flag_set
  COMPAT  have_blk_queue_make_request
  COMPAT  have_blk_queue_max_write_same_sectors
  COMPAT  have_blk_queue_merge_bvec
  COMPAT  have_blk_queue_split_bio
  COMPAT  have_blk_queue_split_q_bio
  COMPAT  have_blk_queue_split_q_bio_bioset
  COMPAT  have_blk_queue_update_readahead
  COMPAT  have_blk_queue_write_cache
  COMPAT  have_bvec_kmap_local
  COMPAT  have_counted_by
  COMPAT  have_d_inode
  COMPAT  have_debugfs_change_name
  COMPAT  have_disk_update_readahead
  COMPAT  have_enum_req_op
  COMPAT  have_fallthrough
  COMPAT  have_fs_dax_get_by_bdev
  COMPAT  have_generic_start_io_acct_q_rw_sect_part
  COMPAT  have_generic_start_io_acct_rw_sect_part
  COMPAT  have_genl_info_userhdr
  COMPAT  have_get_random_u32
  COMPAT  have_get_random_u32_below
  COMPAT  have_hd_struct
  COMPAT  have_ib_cq_init_attr
  COMPAT  have_ib_get_dma_mr
  COMPAT  have_idr_is_empty
  COMPAT  have_inode_lock
  COMPAT  have_kmap_local_page
  COMPAT  have_ktime_to_timespec64
  COMPAT  have_kvfree
  COMPAT  have_kvfree_rcu
  COMPAT  have_kvfree_rcu_mightsleep
  COMPAT  have_linux_unaligned_h
  COMPAT  have_list_is_first
  COMPAT  have_list_next_entry
  COMPAT  have_lookup_user_key
  COMPAT  have_max_send_recv_sge
  COMPAT  have_mempool_is_saturated
  COMPAT  have_nla_nest_start_noflag
  COMPAT  have_nla_parse_deprecated
  COMPAT  have_nla_put_64bit
  COMPAT  have_nla_strscpy
  COMPAT  have_part_stat_h
  COMPAT  have_part_stat_read_accum
  COMPAT  have_pfn_t
  COMPAT  have_pointer_backing_dev_info
  COMPAT  have_proc_create_single
  COMPAT  have_queue_flag_discard
  COMPAT  have_queue_flag_stable_writes
  COMPAT  have_queue_limits_start_update
  COMPAT  have_rb_declare_callbacks_max
  COMPAT  have_refcount_inc
  COMPAT  have_req_noidle
  COMPAT  have_req_nounmap
  COMPAT  have_req_op_write
  COMPAT  have_req_op_write_zeroes
  COMPAT  have_req_write
  COMPAT  have_revalidate_disk_size
  COMPAT  have_sched_set_fifo
  COMPAT  have_sched_signal_h
  COMPAT  have_sendpage
  COMPAT  have_sendpage_ok
  COMPAT  have_set_capacity_and_notify
  COMPAT  have_shash_desc_zero
  COMPAT  have_simple_positive
  COMPAT  have_sk_use_task_frag
  COMPAT  have_sock_set_keepalive
  COMPAT  have_strscpy
  COMPAT  have_struct_bvec_iter
  COMPAT  have_struct_size
  COMPAT  have_submit_bio_noacct
  COMPAT  have_tasklet_setup
  COMPAT  have_tcp_sock_set_cork
  COMPAT  have_tcp_sock_set_keepcnt
  COMPAT  have_tcp_sock_set_keepidle
  COMPAT  have_tcp_sock_set_nodelay
  COMPAT  have_tcp_sock_set_quickack
  COMPAT  have_time64_to_tm
  COMPAT  have_timer_container_of
  COMPAT  have_timer_delete
  COMPAT  have_timer_setup
  COMPAT  have_timer_shutdown
  COMPAT  have_tls_get_record_type
  COMPAT  have_tls_tx_rx
  COMPAT  have_void_make_request
  COMPAT  have_void_submit_bio
  COMPAT  ib_alloc_pd_has_2_params
  COMPAT  ib_device_has_ops
  COMPAT  ib_post_send_const_params
  COMPAT  ib_query_device_has_3_params
  COMPAT  need_drbd_wrappers
  COMPAT  need_make_request_recursion
  COMPAT  need_recalc_sigpending
  COMPAT  part_stat_read_takes_block_device
  COMPAT  queue_limits_has_discard_zeroes_data
  COMPAT  queue_limits_has_features
  COMPAT  queue_limits_has_max_hw_discard_sectors
  COMPAT  queue_limits_has_max_hw_zone_append_sectors
  COMPAT  queue_limits_has_max_zone_append_sectors
  COMPAT  rdma_create_id_has_net_ns
  COMPAT  rdma_reject_has_reason_arg
  COMPAT  sk_data_ready_has_1_param
  COMPAT  sock_create_kern_has_netns_parameter
  COMPAT  sock_ops_returns_addr_len
  COMPAT  struct_gendisk_has_backing_dev_info
  UPD     build-6.19.3/compat.h
make -C /nix/store/m5ya7nan3zv38v0vzxchfcm0ryjnkmmh-linux-6.19.3-dev/lib/modules/6.19.3/build    "PRE_CFLAGS=" M=/build/drbd-9.2.16/drbd obj-m=dummy-for-prep.o dummy-for-patch.o
  GEN     build-6.19.3/drbd_buildtag.c 
  GEN     build-6.19.3/.kernel.config.gz 
  COPY    build-6.19.3/Kbuild
make -C ./. -f Makefile.spatch build-6.19.3/compat.patch
  COPY    build-6.19.3/drbd-kernel-compat/handshake/Kbuild
  GENPATCHNAMES   6.19.3
	SPATCH	 b1503642649aafd4116586a20a2fa93b  6.19.3 - nothing to do
  You can create a new .tgz including this pre-computed compat patch
  by calling "echo drbd/drbd-kernel-compat/cocci_cache/b1503642649aafd4116586a20a2fa93b/compat.patch >>.filelist ; make tgz"
  CHK     build-6.19.3/compat.patch
  LN      build-6.19.3/compat.patch -> ../drbd-kernel-compat/cocci_cache/b1503642649aafd4116586a20a2fa93b/compat.patch
set -- ./build-6.19.3/compat.patch ./build-6.19.3/compat.h;	\
test $1 -nt $2 || touch -r $1 $2
  SPLIT   build-6.19.3/compat.patch
  PATCH   build-6.19.3/drbd-headers/drbd_meta_data.h
  PATCH   build-6.19.3/drbd-headers/compat.h
  PATCH   build-6.19.3/drbd-headers/drbd_protocol.h
  PATCH   build-6.19.3/drbd-headers/drbd_strings.c
  PATCH   build-6.19.3/drbd-headers/drbd_strings.h
  PATCH   build-6.19.3/drbd-headers/drbd_transport.h
  PATCH   build-6.19.3/drbd-headers/linux/drbd.h
  PATCH   build-6.19.3/drbd-headers/linux/drbd_genl.h
  PATCH   build-6.19.3/drbd-headers/linux/drbd_genl_api.h
  PATCH   build-6.19.3/drbd-headers/linux/drbd_limits.h
  PATCH   build-6.19.3/drbd-headers/linux/genl_magic_func-genl_register_family_with_ops_groups.h
  PATCH   build-6.19.3/drbd-headers/linux/genl_magic_func-genl_register_mc_group.h
  PATCH   build-6.19.3/drbd-headers/linux/genl_magic_func.h
  PATCH   build-6.19.3/drbd-headers/linux/genl_magic_struct.h
  PATCH   build-6.19.3/drbd-headers/windrbd/windrbd_ioctl.h
  PATCH   build-6.19.3/drbd-kernel-compat/cocci_macros.h
  PATCH   build-6.19.3/drbd-kernel-compat/drbd_wrappers.c
  PATCH   build-6.19.3/drbd-kernel-compat/drbd_wrappers.h
  PATCH   build-6.19.3/drbd-kernel-compat/handshake/genl.c
  PATCH   build-6.19.3/drbd-kernel-compat/handshake/genl.h
  PATCH   build-6.19.3/drbd-kernel-compat/handshake/handshake.h
  PATCH   build-6.19.3/drbd-kernel-compat/handshake/netlink.c
  PATCH   build-6.19.3/drbd-kernel-compat/handshake/request.c
  PATCH   build-6.19.3/drbd-kernel-compat/handshake/tlshd.c
  PATCH   build-6.19.3/drbd-kernel-compat/linux/libnvdimm.h
  PATCH   build-6.19.3/drbd-kernel-compat/linux/lru_cache.h
  PATCH   build-6.19.3/drbd-kernel-compat/linux/overflow.h
  PATCH   build-6.19.3/drbd-kernel-compat/lru_cache.c
  PATCH   build-6.19.3/drbd-kernel-compat/net/handshake.h
  PATCH   build-6.19.3/drbd-kernel-compat/nsecs_to_jiffies.c
  PATCH   build-6.19.3/drbd-kernel-compat/uapi/linux/handshake.h
  PATCH   build-6.19.3/drbd-kernel-compat/uapi/linux/sched/types.h
  PATCH   build-6.19.3/drbd_actlog.c
  PATCH   build-6.19.3/drbd_bitmap.c
  PATCH   build-6.19.3/drbd_dax_pmem.c
  PATCH   build-6.19.3/drbd_dax_pmem.h
  PATCH   build-6.19.3/drbd_debugfs.c
  PATCH   build-6.19.3/drbd_debugfs.h
  PATCH   build-6.19.3/drbd_int.h
  PATCH   build-6.19.3/drbd_interval.c
  PATCH   build-6.19.3/drbd_interval.h
  PATCH   build-6.19.3/drbd_kref_debug.c
  PATCH   build-6.19.3/drbd_kref_debug.h
  PATCH   build-6.19.3/drbd_legacy_84.c
  PATCH   build-6.19.3/drbd_legacy_84.h
  PATCH   build-6.19.3/drbd_main.c
  PATCH   build-6.19.3/drbd_nla.c
  PATCH   build-6.19.3/drbd_nl.c
  PATCH   build-6.19.3/drbd_nla.h
  PATCH   build-6.19.3/drbd_polymorph_printk.h
  PATCH   build-6.19.3/drbd_proc.c
  PATCH   build-6.19.3/drbd_receiver.c
  PATCH   build-6.19.3/drbd_req.c
  PATCH   build-6.19.3/drbd_req.h
  PATCH   build-6.19.3/drbd_sender.c
  PATCH   build-6.19.3/drbd_state.c
  PATCH   build-6.19.3/drbd_state.h
  PATCH   build-6.19.3/drbd_state_change.h
  PATCH   build-6.19.3/drbd_transport.c
  PATCH   build-6.19.3/drbd_transport_lb-tcp.c
  PATCH   build-6.19.3/drbd_transport_rdma.c
  PATCH   build-6.19.3/drbd_transport_tcp.c
  PATCH   build-6.19.3/drbd_transport_template.c
  PATCH   build-6.19.3/kref_debug.c
  PATCH   build-6.19.3/kref_debug.h
  PATCH   build-6.19.3/drbd_vli.h
  PATCH   build-6.19.3/linux/drbd_config.h
test -e build-current && \
make -C /nix/store/m5ya7nan3zv38v0vzxchfcm0ryjnkmmh-linux-6.19.3-dev/lib/modules/6.19.3/build    "PRE_CFLAGS=" M=/build/drbd-9.2.16/drbd/build-current modules
  CC [M]  drbd_buildtag.o
  CC [M]  drbd_bitmap.o
  CC [M]  drbd_proc.o
  CC [M]  drbd_sender.o
  CC [M]  drbd_receiver.o
  CC [M]  drbd_req.o
  CC [M]  drbd_actlog.o
  CC [M]  drbd_main.o
  COPY    drbd_strings.c
  CC [M]  drbd_nl.o
  CC [M]  drbd_interval.o
  CC [M]  drbd_state.o
  CC [M]  drbd_nla.o
  CC [M]  drbd_transport.o
  CC [M]  drbd-kernel-compat/drbd_wrappers.o
  CC [M]  drbd_dax_pmem.o
  CC [M]  drbd_debugfs.o
  CC [M]  drbd_transport_tcp.o
  CC [M]  drbd_transport_lb-tcp.o
  CC [M]  drbd_transport_rdma.o
  CC [M]  drbd_strings.o
drbd_transport_tcp.c: In function 'dtt_try_connect':
drbd_transport_tcp.c:498:41: error: passing argument 2 of 'socket->ops->bind' from incompatible pointer type [-Wincompatible-pointer-types]
  498 |         what = "bind before connect";
      |                                         ^                           
      |                                         |
      |                                         struct sockaddr *
drbd_transport_tcp.c:498:41: note: expected 'struct sockaddr_unsized *' but argument is of type 'struct sockaddr *'
drbd_transport_tcp.c:505:44: error: passing argument 2 of 'socket->ops->connect' from incompatible pointer type [-Wincompatible-pointer-types]
  505 |         what = "connect";
      |                                            ^                             
      |                                            |
      |                                            struct sockaddr *
drbd_transport_tcp.c:505:44: note: expected 'struct sockaddr_unsized *' but argument is of type 'struct sockaddr *'
drbd_transport_tcp.c: In function 'dtt_init_listener':
drbd_transport_tcp.c:1033:38: error: passing argument 2 of 's_listen->ops->bind' from incompatible pointer type [-Wincompatible-pointer-types]
 1033 | 
      |                                      ^                          
      |                                      |
      |                                      struct sockaddr *
drbd_transport_tcp.c:1033:38: note: expected 'struct sockaddr_unsized *' but argument is of type 'struct sockaddr *'
drbd_transport_lb-tcp.c: In function 'dtl_try_connect':
drbd_transport_lb-tcp.c:626:37: error: passing argument 2 of 'sock->ops->bind' from incompatible pointer type [-Wincompatible-pointer-types]
  626 |         what = "bind before connect";
      |                                     ^                           
      |                                     |
      |                                     struct sockaddr *
drbd_transport_lb-tcp.c:626:37: note: expected 'struct sockaddr_unsized *' but argument is of type 'struct sockaddr *'
drbd_transport_lb-tcp.c:632:40: error: passing argument 2 of 'sock->ops->connect' from incompatible pointer type [-Wincompatible-pointer-types]
  632 |         what = "connect";
      |                                        ^                             
      |                                        |
      |                                        struct sockaddr *
drbd_transport_lb-tcp.c:632:40: note: expected 'struct sockaddr_unsized *' but argument is of type 'struct sockaddr *'
make[4]: *** [/nix/store/m5ya7nan3zv38v0vzxchfcm0ryjnkmmh-linux-6.19.3-dev/lib/modules/6.19.3/source/scripts/Makefile.build:289: drbd_transport_tcp.o] Error 1
make[4]: *** Waiting for unfinished jobs....
drbd_transport_lb-tcp.c: In function 'dtl_init_listener':
drbd_transport_lb-tcp.c:1081:38: error: passing argument 2 of 's_listen->ops->bind' from incompatible pointer type [-Wincompatible-pointer-types]
 1081 | 
      |                                      ^                          
      |                                      |
      |                                      struct sockaddr *
drbd_transport_lb-tcp.c:1081:38: note: expected 'struct sockaddr_unsized *' but argument is of type 'struct sockaddr *'
make[4]: *** [/nix/store/m5ya7nan3zv38v0vzxchfcm0ryjnkmmh-linux-6.19.3-dev/lib/modules/6.19.3/source/scripts/Makefile.build:289: drbd_transport_lb-tcp.o] Error 1
make[3]: *** [/nix/store/m5ya7nan3zv38v0vzxchfcm0ryjnkmmh-linux-6.19.3-dev/lib/modules/6.19.3/source/Makefile:2055: .] Error 2
make[2]: *** [/nix/store/m5ya7nan3zv38v0vzxchfcm0ryjnkmmh-linux-6.19.3-dev/lib/modules/6.19.3/source/Makefile:248: __sub-make] Error 2
make[1]: *** [Makefile:248: kbuild] Error 2
make[1]: Leaving directory '/build/drbd-9.2.16/drbd'
make: *** [Makefile:131: module] Error 2
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.74, NixOS, 25.11 (Xantusia), 25.11.6495.e764fc9a4058`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - channels(root): `"nixos-25.11"`
 - nixpkgs: `/nix/store/hknnhckf6b70w5h6mb7nxqjshszl5gg6-nixos-25.11/nixos`

### Notify maintainers

@birkb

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
GitHub: https://github.com/NixOS/nixpkgs/issues/493749
