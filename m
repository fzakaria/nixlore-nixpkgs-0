From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [Backport release-25.05] kernel updates for 2025-09-25
Date: Wed, 01 Oct 2025 15:52:15 +0000
Message-ID: <446024.c3357059635@nixpkgs.nixlore.dev>
In-Reply-To: <446024@nixpkgs.nixlore.dev>
References: <446024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446024#issuecomment-3357059635
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just in case anyone stumbles over this via the GitHub search (I'm trying to get all the keywords in here):

[Linux *6.16.9* currently breaks Intel Arc cards](https://lore.kernel.org/stable/a6055d09-62e4-4c56-abcf-0fb2fedf42a3@intel.com/) using the *xe* driver.
This is known upstream, however a fix is, as far as I can tell, not currently planned since the bug only happens on *6.16* and not *6.17*, and the former is not an LTS version.

So in case anyone with an Arc card (like me and by B580) finds themselves with no video output and a blank (but turned on) screen on boot and a call trace like below, **that's not NixOS**, that's Linux upstream; either downgrade or upgrade (testing is on *6.17-rc7* as of time of writing), or throw in some kernel patches to revert the commits from the linked thread (if you're okay compiling a kernel that is).

For the NixOS maintainers this is just a heads up I guess.

Call Trace in hopes of catching search results
```text
xe 0000:07:00.0: probe with driver xe failed with error -105
------------[ cut here ]------------
WARNING: CPU: 7 PID: 1369 at drivers/gpu/drm/drm_mode_config.c:536 drm_mode_config_cleanup+0x2b7/0x310
Modules linked in: xe(+) intel_vsec drm_gpuvm drm_gpusvm gpu_sched edac_mce_amd snd_hda_intel drm_buddy edac_core snd_intel_dspcfg drm_exec snd_intel_sdw_acpi drm_suballoc_helper intel_rapl_msr amd_atl snd_hda_codec drm_ttm_helper intel_rapl_common ttm snd_hda_core drm_display_helper snd_hwdep kvm_amd snd_pcm cec ee1004 i2c_algo_bit snd_timer wmi_bmof kvm sp5100_tco snd irqbypass soundcore polyval_clmulni watchdog video mlx4_core(+) ghash_clmulni_intel rapl ccp i2c_piix4 i2c_smbus k10temp onboard_usb_dev sch_fq_codel wmi mousedev evdev joydev rtc_cmos gpio_amdpt mac_hid hid_steam gpio_generic tiny_power_button button xt_comment xt_MASQUERADE nf_nat nf_conntrack nf_defrag_ipv6 nf_defrag_ipv4 xt_CHECKSUM vhost_vsock vmw_vsock_virtio_transport_common vhost vhost_iotlb vsock veth uinput tun rbd r8169 realtek mdio_devres of_mdio fixed_phy fwnode_mdio libphy mdio_bus ntsync loop ceph libceph netfs br_netfilter bridge stp llc atkbd libps2 serio vivaldi_fmap fuse efi_pstore configfs nfnetlink zram 842_decompress
 842_compress lz4hc_compress lz4_compress dmi_sysfs crc32c_cryptoapi ext4 crc16 mbcache jbd2 dm_crypt encrypted_keys trusted asn1_encoder tee input_leds led_class raid1 hid_generic md_mod usbhid hid sd_mod vfat fat ahci libahci nls_iso8859_1 nls_cp437 libata nvme dm_mod nvme_core dax tpm_crb scsi_mod xhci_pci sha512_ssse3 nvme_keyring sha1_ssse3 tpm_tis xhci_hcd aesni_intel nvme_auth scsi_common tpm_tis_core btrfs blake2b_generic xor raid6_pq af_packet efivarfs tpm rng_core libaescfb ecdh_generic ecc autofs4
CPU: 7 UID: 0 PID: 1369 Comm: (udev-worker) Not tainted 6.16.9 #1-NixOS PREEMPT(voluntary)
Hardware name: To Be Filled By O.E.M. B550M Pro4/B550M Pro4, BIOS L3.61 04/08/2025
RIP: 0010:drm_mode_config_cleanup+0x2b7/0x310
Code: 45 00 48 39 e8 75 66 48 8b 44 24 48 65 48 2b 05 77 11 f1 01 75 5d 48 83 c4 50 5b 5d 41 5c 41 5d 41 5e 41 5f e9 65 c2 54 ff 90 <0f> 0b 90 48 89 de 48 89 ef e8 5b 4a fe ff eb 10 48 8b 70 60 48 c7
RSP: 0018:ffffd2f984f1bb58 EFLAGS: 00010212
RAX: ffff8eb7da5e0278 RBX: ffffd2f984f1bb58 RCX: ffffffffad9f1087
RDX: ffff8eb7e67bf020 RSI: ffffd2f984f1ba68 RDI: ffffd2f984f1baf8
RBP: ffff8eb7da5e0000 R08: 0000000000000014 R09: 0000000000000004
R10: 0000000000000007 R11: 0000000000000001 R12: ffff8eb7da5e02b8
R13: ffff8eb7d3ce10c0 R14: ffff8eb7d3ce1370 R15: ffff8eb7d3ce136c
FS:  00007fda371b6880(0000) GS:ffff8ed6cf0cf000(0000) knlGS:0000000000000000
CS:  0010 DS: 0000 ES: 0000 CR0: 0000000080050033
CR2: 0000556187909728 CR3: 000000011aa8d000 CR4: 0000000000f50ef0
PKRU: 55555554
Call Trace:
 <TASK>
 ? srso_alias_return_thunk+0x5/0xfbef5
 ? intel_atomic_global_obj_cleanup+0xe2/0x1a0 [xe]
 intel_display_driver_remove_noirq+0x59/0xa0 [xe]
 xe_display_fini_early+0x2f/0x40 [xe]
 release_nodes+0x38/0xb0
 devres_release_all+0x8f/0xf0
 device_unbind_cleanup+0xe/0x70
 really_probe+0x221/0x340
 ? pm_runtime_barrier+0x54/0x90
 ? __pfx___driver_attach+0x10/0x10
 __driver_probe_device+0x78/0x110
 driver_probe_device+0x1f/0xa0
 __driver_attach+0xba/0x1c0
 bus_for_each_dev+0x8e/0xe0
 bus_add_driver+0x111/0x2a0
 driver_register+0x72/0xd0
 xe_init+0x25/0x50 [xe]
 ? __pfx_xe_init+0x10/0x10 [xe]
 do_one_initcall+0x5a/0x310
 do_init_module+0xb2/0x2e0
 __do_sys_init_module+0x1ab/0x1e0
 do_syscall_64+0xb7/0x3a0
 entry_SYSCALL_64_after_hwframe+0x77/0x7f
RIP: 0033:0x7fda3732429e
Code: 48 8b 0d 75 5b 0d 00 f7 d8 64 89 01 48 83 c8 ff c3 66 2e 0f 1f 84 00 00 00 00 00 90 f3 0f 1e fa 49 89 ca b8 af 00 00 00 0f 05 <48> 3d 01 f0 ff ff 73 01 c3 48 8b 0d 42 5b 0d 00 f7 d8 64 89 01 48
RSP: 002b:00007ffc5fb76a08 EFLAGS: 00000246 ORIG_RAX: 00000000000000af
RAX: ffffffffffffffda RBX: 0000556187911c20 RCX: 00007fda3732429e
RDX: 00007fda371b0304 RSI: 00000000007f9928 RDI: 00007fda350eb010
RBP: 00007ffc5fb76a50 R08: 0000000000000000 R09: 0000000000000000
R10: 0000000000000000 R11: 0000000000000246 R12: 00007fda350eb010
R13: 00007fda371b0304 R14: 0000000000020000 R15: 0000556187940020
 </TASK>
---[ end trace 0000000000000000 ]---
[drm:drm_mode_config_cleanup] *ERROR* connector DP-1 leaked!
------------[ cut here ]------------
xe 0000:07:00.0: [drm] drm_WARN_ON(plane_state->ggtt_vma)
WARNING: CPU: 7 PID: 1369 at drivers/gpu/drm/i915/display/intel_atomic_plane.c:160 intel_plane_destroy_state+0x88/0xe0 [xe]
Modules linked in: xe(+) intel_vsec drm_gpuvm drm_gpusvm gpu_sched edac_mce_amd snd_hda_intel drm_buddy edac_core snd_intel_dspcfg drm_exec snd_intel_sdw_acpi drm_suballoc_helper intel_rapl_msr amd_atl snd_hda_codec drm_ttm_helper intel_rapl_common ttm snd_hda_core drm_display_helper snd_hwdep kvm_amd snd_pcm cec ee1004 i2c_algo_bit snd_timer wmi_bmof kvm sp5100_tco snd irqbypass soundcore polyval_clmulni watchdog video mlx4_core(+) ghash_clmulni_intel rapl ccp i2c_piix4 i2c_smbus k10temp onboard_usb_dev sch_fq_codel wmi mousedev evdev joydev rtc_cmos gpio_amdpt mac_hid hid_steam gpio_generic tiny_power_button button xt_comment xt_MASQUERADE nf_nat nf_conntrack nf_defrag_ipv6 nf_defrag_ipv4 xt_CHECKSUM vhost_vsock vmw_vsock_virtio_transport_common vhost vhost_iotlb vsock veth uinput tun rbd r8169 realtek mdio_devres of_mdio fixed_phy fwnode_mdio libphy mdio_bus ntsync loop ceph libceph netfs br_netfilter bridge stp llc atkbd libps2 serio vivaldi_fmap fuse efi_pstore configfs nfnetlink zram 842_decompress
 842_compress lz4hc_compress lz4_compress dmi_sysfs crc32c_cryptoapi ext4 crc16 mbcache jbd2 dm_crypt encrypted_keys trusted asn1_encoder tee input_leds led_class raid1 hid_generic md_mod usbhid hid sd_mod vfat fat ahci libahci nls_iso8859_1 nls_cp437 libata nvme dm_mod nvme_core dax tpm_crb scsi_mod xhci_pci sha512_ssse3 nvme_keyring sha1_ssse3 tpm_tis xhci_hcd aesni_intel nvme_auth scsi_common tpm_tis_core btrfs blake2b_generic xor raid6_pq af_packet efivarfs tpm rng_core libaescfb ecdh_generic ecc autofs4
CPU: 7 UID: 0 PID: 1369 Comm: (udev-worker) Tainted: G        W           6.16.9 #1-NixOS PREEMPT(voluntary)
Tainted: [W]=WARN
Hardware name: To Be Filled By O.E.M. B550M Pro4/B550M Pro4, BIOS L3.61 04/08/2025
RIP: 0010:intel_plane_destroy_state+0x88/0xe0 [xe]
Code: 8b 67 50 4d 85 e4 75 03 4c 8b 27 e8 32 96 35 eb 48 c7 c1 c8 88 0e c2 4c 89 e2 48 c7 c7 82 39 0d c2 48 89 c6 e8 99 5e a6 ea 90 <0f> 0b 90 90 48 83 bb e0 00 00 00 00 74 91 90 48 8b 7d 00 48 85 ff
RSP: 0018:ffffd2f984f1bb08 EFLAGS: 00010286
RAX: 0000000000000000 RBX: ffff8eb7df421800 RCX: 0000000000000027
RDX: ffff8ed67e59e408 RSI: 0000000000000001 RDI: ffff8ed67e59e400
RBP: ffff8eb7dc7a9800 R08: 0000000000000000 R09: ffffd2f984f1b998
R10: ffffffffaeb10a28 R11: 0000000000000003 R12: ffff8eb7d3445db0
R13: ffff8eb7d3ce10c0 R14: ffff8eb7d3ce1370 R15: ffff8eb7d3ce136c
FS:  00007fda371b6880(0000) GS:ffff8ed6cf0cf000(0000) knlGS:0000000000000000
CS:  0010 DS: 0000 ES: 0000 CR0: 0000000080050033
CR2: 0000556187909728 CR3: 000000011aa8d000 CR4: 0000000000f50ef0
PKRU: 55555554
Call Trace:
 <TASK>
 drm_plane_cleanup+0xb5/0x110
 intel_plane_destroy+0x12/0x20 [xe]
 drm_mode_config_cleanup+0x11f/0x310
 ? srso_alias_return_thunk+0x5/0xfbef5
 ? intel_atomic_global_obj_cleanup+0xe2/0x1a0 [xe]
 intel_display_driver_remove_noirq+0x59/0xa0 [xe]
 xe_display_fini_early+0x2f/0x40 [xe]
 release_nodes+0x38/0xb0
 devres_release_all+0x8f/0xf0
 device_unbind_cleanup+0xe/0x70
 really_probe+0x221/0x340
 ? pm_runtime_barrier+0x54/0x90
 ? __pfx___driver_attach+0x10/0x10
 __driver_probe_device+0x78/0x110
 driver_probe_device+0x1f/0xa0
 __driver_attach+0xba/0x1c0
 bus_for_each_dev+0x8e/0xe0
 bus_add_driver+0x111/0x2a0
 driver_register+0x72/0xd0
 xe_init+0x25/0x50 [xe]
 ? __pfx_xe_init+0x10/0x10 [xe]
 do_one_initcall+0x5a/0x310
 do_init_module+0xb2/0x2e0
 __do_sys_init_module+0x1ab/0x1e0
 do_syscall_64+0xb7/0x3a0
 entry_SYSCALL_64_after_hwframe+0x77/0x7f
RIP: 0033:0x7fda3732429e
Code: 48 8b 0d 75 5b 0d 00 f7 d8 64 89 01 48 83 c8 ff c3 66 2e 0f 1f 84 00 00 00 00 00 90 f3 0f 1e fa 49 89 ca b8 af 00 00 00 0f 05 <48> 3d 01 f0 ff ff 73 01 c3 48 8b 0d 42 5b 0d 00 f7 d8 64 89 01 48
RSP: 002b:00007ffc5fb76a08 EFLAGS: 00000246 ORIG_RAX: 00000000000000af
RAX: ffffffffffffffda RBX: 0000556187911c20 RCX: 00007fda3732429e
RDX: 00007fda371b0304 RSI: 00000000007f9928 RDI: 00007fda350eb010
RBP: 00007ffc5fb76a50 R08: 0000000000000000 R09: 0000000000000000
R10: 0000000000000000 R11: 0000000000000246 R12: 00007fda350eb010
R13: 00007fda371b0304 R14: 0000000000020000 R15: 0000556187940020
 </TASK>
---[ end trace 0000000000000000 ]---
------------[ cut here ]------------
xe 0000:07:00.0: [drm] drm_WARN_ON(atomic_read(&front->bits))
WARNING: CPU: 7 PID: 1369 at drivers/gpu/drm/i915/display/intel_frontbuffer.c:264 frontbuffer_release+0xe1/0xf0 [xe]
Modules linked in: xe(+) intel_vsec drm_gpuvm drm_gpusvm gpu_sched edac_mce_amd snd_hda_intel drm_buddy edac_core snd_intel_dspcfg drm_exec snd_intel_sdw_acpi drm_suballoc_helper intel_rapl_msr amd_atl snd_hda_codec drm_ttm_helper intel_rapl_common ttm snd_hda_core drm_display_helper snd_hwdep kvm_amd snd_pcm cec ee1004 i2c_algo_bit snd_timer wmi_bmof kvm sp5100_tco snd irqbypass soundcore polyval_clmulni watchdog video mlx4_core(+) ghash_clmulni_intel rapl ccp i2c_piix4 i2c_smbus k10temp onboard_usb_dev sch_fq_codel wmi mousedev evdev joydev rtc_cmos gpio_amdpt mac_hid hid_steam gpio_generic tiny_power_button button xt_comment xt_MASQUERADE nf_nat nf_conntrack nf_defrag_ipv6 nf_defrag_ipv4 xt_CHECKSUM vhost_vsock vmw_vsock_virtio_transport_common vhost vhost_iotlb vsock veth uinput tun rbd r8169 realtek mdio_devres of_mdio fixed_phy fwnode_mdio libphy mdio_bus ntsync loop ceph libceph netfs br_netfilter bridge stp llc atkbd libps2 serio vivaldi_fmap fuse efi_pstore configfs nfnetlink zram 842_decompress
 842_compress lz4hc_compress lz4_compress dmi_sysfs crc32c_cryptoapi ext4 crc16 mbcache jbd2 dm_crypt encrypted_keys trusted asn1_encoder tee input_leds led_class raid1 hid_generic md_mod usbhid hid sd_mod vfat fat ahci libahci nls_iso8859_1 nls_cp437 libata nvme dm_mod nvme_core dax tpm_crb scsi_mod xhci_pci sha512_ssse3 nvme_keyring sha1_ssse3 tpm_tis xhci_hcd aesni_intel nvme_auth scsi_common tpm_tis_core btrfs blake2b_generic xor raid6_pq af_packet efivarfs tpm rng_core libaescfb ecdh_generic ecc autofs4
CPU: 7 UID: 0 PID: 1369 Comm: (udev-worker) Tainted: G        W           6.16.9 #1-NixOS PREEMPT(voluntary)
Tainted: [W]=WARN
Hardware name: To Be Filled By O.E.M. B550M Pro4/B550M Pro4, BIOS L3.61 04/08/2025
RIP: 0010:frontbuffer_release+0xe1/0xf0 [xe]
Code: 8b 6f 50 4d 85 ed 75 03 4c 8b 2f e8 99 8f 2b eb 48 c7 c1 10 1f 10 c2 4c 89 ea 48 c7 c7 64 83 0d c2 48 89 c6 e8 00 58 9c ea 90 <0f> 0b 90 90 e9 44 ff ff ff 66 0f 1f 44 00 00 90 90 90 90 90 90 90
RSP: 0018:ffffd2f984f1bad0 EFLAGS: 00010282
RAX: 0000000000000000 RBX: ffff8eb7da5e1cc0 RCX: 0000000000000027
RDX: ffff8ed67e59e408 RSI: 0000000000000001 RDI: ffff8ed67e59e400
RBP: ffff8eb7d34e8d00 R08: 0000000000000000 R09: ffffd2f984f1b960
R10: ffffffffaeb10a28 R11: 0000000000000003 R12: ffff8eb7d03c3c00
R13: ffff8eb7d3445db0 R14: ffff8eb7d3ce1370 R15: ffff8eb7d3ce136c
FS:  00007fda371b6880(0000) GS:ffff8ed6cf0cf000(0000) knlGS:0000000000000000
CS:  0010 DS: 0000 ES: 0000 CR0: 0000000080050033
CR2: 0000556187909728 CR3: 000000011aa8d000 CR4: 0000000000f50ef0
PKRU: 55555554
Call Trace:
 <TASK>
 intel_user_framebuffer_destroy+0x48/0x80 [xe]
 intel_plane_destroy_state+0x44/0xe0 [xe]
 drm_plane_cleanup+0xb5/0x110
 intel_plane_destroy+0x12/0x20 [xe]
 drm_mode_config_cleanup+0x11f/0x310
 ? srso_alias_return_thunk+0x5/0xfbef5
 ? intel_atomic_global_obj_cleanup+0xe2/0x1a0 [xe]
 intel_display_driver_remove_noirq+0x59/0xa0 [xe]
 xe_display_fini_early+0x2f/0x40 [xe]
 release_nodes+0x38/0xb0
 devres_release_all+0x8f/0xf0
 device_unbind_cleanup+0xe/0x70
 really_probe+0x221/0x340
 ? pm_runtime_barrier+0x54/0x90
 ? __pfx___driver_attach+0x10/0x10
 __driver_probe_device+0x78/0x110
 driver_probe_device+0x1f/0xa0
 __driver_attach+0xba/0x1c0
 bus_for_each_dev+0x8e/0xe0
 bus_add_driver+0x111/0x2a0
 driver_register+0x72/0xd0
 xe_init+0x25/0x50 [xe]
 ? __pfx_xe_init+0x10/0x10 [xe]
 do_one_initcall+0x5a/0x310
 do_init_module+0xb2/0x2e0
 __do_sys_init_module+0x1ab/0x1e0
 do_syscall_64+0xb7/0x3a0
 entry_SYSCALL_64_after_hwframe+0x77/0x7f
RIP: 0033:0x7fda3732429e
Code: 48 8b 0d 75 5b 0d 00 f7 d8 64 89 01 48 83 c8 ff c3 66 2e 0f 1f 84 00 00 00 00 00 90 f3 0f 1e fa 49 89 ca b8 af 00 00 00 0f 05 <48> 3d 01 f0 ff ff 73 01 c3 48 8b 0d 42 5b 0d 00 f7 d8 64 89 01 48
RSP: 002b:00007ffc5fb76a08 EFLAGS: 00000246 ORIG_RAX: 00000000000000af
RAX: ffffffffffffffda RBX: 0000556187911c20 RCX: 00007fda3732429e
RDX: 00007fda371b0304 RSI: 00000000007f9928 RDI: 00007fda350eb010
RBP: 00007ffc5fb76a50 R08: 0000000000000000 R09: 0000000000000000
R10: 0000000000000000 R11: 0000000000000246 R12: 00007fda350eb010
R13: 00007fda371b0304 R14: 0000000000020000 R15: 0000556187940020
 </TASK>
---[ end trace 0000000000000000 ]---
------------[ cut here ]------------
WARNING: CPU: 7 PID: 1369 at drivers/gpu/drm/ttm/ttm_bo.c:253 ttm_bo_release+0x296/0x2f0 [ttm]
Modules linked in: xe(+) intel_vsec drm_gpuvm drm_gpusvm gpu_sched edac_mce_amd snd_hda_intel drm_buddy edac_core snd_intel_dspcfg drm_exec snd_intel_sdw_acpi drm_suballoc_helper intel_rapl_msr amd_atl snd_hda_codec drm_ttm_helper intel_rapl_common ttm snd_hda_core drm_display_helper snd_hwdep kvm_amd snd_pcm cec ee1004 i2c_algo_bit snd_timer wmi_bmof kvm sp5100_tco snd irqbypass soundcore polyval_clmulni watchdog video mlx4_core(+) ghash_clmulni_intel rapl ccp i2c_piix4 i2c_smbus k10temp onboard_usb_dev sch_fq_codel wmi mousedev evdev joydev rtc_cmos gpio_amdpt mac_hid hid_steam gpio_generic tiny_power_button button xt_comment xt_MASQUERADE nf_nat nf_conntrack nf_defrag_ipv6 nf_defrag_ipv4 xt_CHECKSUM vhost_vsock vmw_vsock_virtio_transport_common vhost vhost_iotlb vsock veth uinput tun rbd r8169 realtek mdio_devres of_mdio fixed_phy fwnode_mdio libphy mdio_bus ntsync loop ceph libceph netfs br_netfilter bridge stp llc atkbd libps2 serio vivaldi_fmap fuse efi_pstore configfs nfnetlink zram 842_decompress
 842_compress lz4hc_compress lz4_compress dmi_sysfs crc32c_cryptoapi ext4 crc16 mbcache jbd2 dm_crypt encrypted_keys trusted asn1_encoder tee input_leds led_class raid1 hid_generic md_mod usbhid hid sd_mod vfat fat ahci libahci nls_iso8859_1 nls_cp437 libata nvme dm_mod nvme_core dax tpm_crb scsi_mod xhci_pci sha512_ssse3 nvme_keyring sha1_ssse3 tpm_tis xhci_hcd aesni_intel nvme_auth scsi_common tpm_tis_core btrfs blake2b_generic xor raid6_pq af_packet efivarfs tpm rng_core libaescfb ecdh_generic ecc autofs4
CPU: 7 UID: 0 PID: 1369 Comm: (udev-worker) Tainted: G        W           6.16.9 #1-NixOS PREEMPT(voluntary)
Tainted: [W]=WARN
Hardware name: To Be Filled By O.E.M. B550M Pro4/B550M Pro4, BIOS L3.61 04/08/2025
RIP: 0010:ttm_bo_release+0x296/0x2f0 [ttm]
Code: 48 08 00 00 41 8b bc 24 e8 00 00 00 48 83 c4 38 48 8d 53 30 5b 5d 41 5c 41 5d 41 5e e9 33 34 d4 ea 4c 89 e7 e9 54 fe ff ff 90 <0f> 0b 90 48 83 7b 20 00 0f 84 9a fd ff ff 90 0f 0b 90 e9 91 fd ff
RSP: 0018:ffffd2f984f1ba90 EFLAGS: 00010202
RAX: 0000000000000001 RBX: ffff8eb7d03c3d78 RCX: ffffffffad9f12c8
RDX: 0000000000000001 RSI: 0000000055555554 RDI: ffff8eb7d03c3d78
RBP: ffff8eb7d03c3c00 R08: 0000000000000000 R09: 0000000000000001
R10: 0000000000000007 R11: 0000000000000001 R12: ffff8eb7d3445db0
R13: ffff8eb7d3ce10c0 R14: ffff8eb7d3ce1370 R15: ffff8eb7d3ce136c
FS:  00007fda371b6880(0000) GS:ffff8ed6cf0cf000(0000) knlGS:0000000000000000
CS:  0010 DS: 0000 ES: 0000 CR0: 0000000080050033
CR2: 0000556187909728 CR3: 000000011aa8d000 CR4: 0000000000f50ef0
PKRU: 55555554
Call Trace:
 <TASK>
 ? ww_mutex_lock+0x2f/0x110
 ? kvfree_call_rcu+0x1c0/0x360
 ? srso_alias_return_thunk+0x5/0xfbef5
 ? ttm_bo_unpin+0x34/0x90 [ttm]
 ? srso_alias_return_thunk+0x5/0xfbef5
 intel_user_framebuffer_destroy+0x59/0x80 [xe]
 intel_plane_destroy_state+0x44/0xe0 [xe]
 drm_plane_cleanup+0xb5/0x110
 intel_plane_destroy+0x12/0x20 [xe]
 drm_mode_config_cleanup+0x11f/0x310
 ? srso_alias_return_thunk+0x5/0xfbef5
 ? intel_atomic_global_obj_cleanup+0xe2/0x1a0 [xe]
 intel_display_driver_remove_noirq+0x59/0xa0 [xe]
 xe_display_fini_early+0x2f/0x40 [xe]
 release_nodes+0x38/0xb0
 devres_release_all+0x8f/0xf0
 device_unbind_cleanup+0xe/0x70
 really_probe+0x221/0x340
 ? pm_runtime_barrier+0x54/0x90
 ? __pfx___driver_attach+0x10/0x10
 __driver_probe_device+0x78/0x110
 driver_probe_device+0x1f/0xa0
 __driver_attach+0xba/0x1c0
 bus_for_each_dev+0x8e/0xe0
 bus_add_driver+0x111/0x2a0
 driver_register+0x72/0xd0
 xe_init+0x25/0x50 [xe]
 ? __pfx_xe_init+0x10/0x10 [xe]
 do_one_initcall+0x5a/0x310
 do_init_module+0xb2/0x2e0
 __do_sys_init_module+0x1ab/0x1e0
 do_syscall_64+0xb7/0x3a0
 entry_SYSCALL_64_after_hwframe+0x77/0x7f
RIP: 0033:0x7fda3732429e
Code: 48 8b 0d 75 5b 0d 00 f7 d8 64 89 01 48 83 c8 ff c3 66 2e 0f 1f 84 00 00 00 00 00 90 f3 0f 1e fa 49 89 ca b8 af 00 00 00 0f 05 <48> 3d 01 f0 ff ff 73 01 c3 48 8b 0d 42 5b 0d 00 f7 d8 64 89 01 48
RSP: 002b:00007ffc5fb76a08 EFLAGS: 00000246 ORIG_RAX: 00000000000000af
RAX: ffffffffffffffda RBX: 0000556187911c20 RCX: 00007fda3732429e
RDX: 00007fda371b0304 RSI: 00000000007f9928 RDI: 00007fda350eb010
RBP: 00007ffc5fb76a50 R08: 0000000000000000 R09: 0000000000000000
R10: 0000000000000000 R11: 0000000000000246 R12: 00007fda350eb010
R13: 00007fda371b0304 R14: 0000000000020000 R15: 0000556187940020
 </TASK>
---[ end trace 0000000000000000 ]---
------------[ cut here ]------------
ida_free called for id=0 which is not allocated.
WARNING: CPU: 7 PID: 304 at lib/idr.c:592 ida_free+0xec/0x150
Modules linked in: xe(+) intel_vsec drm_gpuvm drm_gpusvm gpu_sched edac_mce_amd snd_hda_intel drm_buddy edac_core snd_intel_dspcfg drm_exec snd_intel_sdw_acpi drm_suballoc_helper intel_rapl_msr amd_atl snd_hda_codec drm_ttm_helper intel_rapl_common ttm snd_hda_core drm_display_helper snd_hwdep kvm_amd snd_pcm cec ee1004 i2c_algo_bit snd_timer wmi_bmof kvm sp5100_tco snd irqbypass soundcore polyval_clmulni watchdog video mlx4_core(+) ghash_clmulni_intel rapl ccp i2c_piix4 i2c_smbus k10temp onboard_usb_dev sch_fq_codel wmi mousedev evdev joydev rtc_cmos gpio_amdpt mac_hid hid_steam gpio_generic tiny_power_button button xt_comment xt_MASQUERADE nf_nat nf_conntrack nf_defrag_ipv6 nf_defrag_ipv4 xt_CHECKSUM vhost_vsock vmw_vsock_virtio_transport_common vhost vhost_iotlb vsock veth uinput tun rbd r8169 realtek mdio_devres of_mdio fixed_phy fwnode_mdio libphy mdio_bus ntsync loop ceph libceph netfs br_netfilter bridge stp llc atkbd libps2 serio vivaldi_fmap fuse efi_pstore configfs nfnetlink zram 842_decompress
 842_compress lz4hc_compress lz4_compress dmi_sysfs crc32c_cryptoapi ext4 crc16 mbcache jbd2 dm_crypt encrypted_keys trusted asn1_encoder tee input_leds led_class raid1 hid_generic md_mod usbhid hid sd_mod vfat fat ahci libahci nls_iso8859_1 nls_cp437 libata nvme dm_mod nvme_core dax tpm_crb scsi_mod xhci_pci sha512_ssse3 nvme_keyring sha1_ssse3 tpm_tis xhci_hcd aesni_intel nvme_auth scsi_common tpm_tis_core btrfs blake2b_generic xor raid6_pq af_packet efivarfs tpm rng_core libaescfb ecdh_generic ecc autofs4
CPU: 7 UID: 0 PID: 304 Comm: kworker/7:1 Tainted: G        W           6.16.9 #1-NixOS PREEMPT(voluntary)
Tainted: [W]=WARN
Hardware name: To Be Filled By O.E.M. B550M Pro4/B550M Pro4, BIOS L3.61 04/08/2025
Workqueue: events drm_connector_free_work_fn
RIP: 0010:ida_free+0xec/0x150
Code: ef e8 58 5a 02 00 eb 65 41 83 fe 3e 76 40 48 8b 3c 24 4c 89 e6 e8 14 02 04 00 90 48 c7 c7 18 64 2c ae 89 de e8 e5 15 35 ff 90 <0f> 0b 90 90 48 8b 44 24 38 65 48 2b 05 8b 05 b1 01 75 3e 48 83 c4
RSP: 0018:ffffd2f980cfbd48 EFLAGS: 00010286
RAX: 0000000000000000 RBX: 0000000000000000 RCX: 0000000000000027
RDX: ffff8ed67e59e408 RSI: 0000000000000001 RDI: ffff8ed67e59e400
RBP: 0000000000000000 R08: 0000000000000000 R09: ffffd2f980cfbbd8
R10: ffffffffaeb10a28 R11: 0000000000000003 R12: 0000000000000246
R13: ffffd2f980cfbd48 R14: 0000000000000000 R15: ffff8eb7da5e0000
FS:  0000000000000000(0000) GS:ffff8ed6cf0cf000(0000) knlGS:0000000000000000
CS:  0010 DS: 0000 ES: 0000 CR0: 0000000080050033
CR2: 0000556187909728 CR3: 000000011aa8d000 CR4: 0000000000f50ef0
PKRU: 55555554
Call Trace:
 <TASK>
 drm_connector_cleanup+0x1a7/0x350
 intel_connector_destroy+0x31/0x50 [xe]
 drm_connector_free_work_fn+0x72/0x90
 process_one_work+0x18d/0x340
 worker_thread+0x225/0x360
 ? __pfx_worker_thread+0x10/0x10
 kthread+0xfb/0x250
 ? srso_alias_return_thunk+0x5/0xfbef5
 ? finish_task_switch.isra.0+0x99/0x2e0
 ? __pfx_kthread+0x10/0x10
 ? __pfx_kthread+0x10/0x10
 ret_from_fork+0x199/0x1d0
 ? __pfx_kthread+0x10/0x10
 ret_from_fork_asm+0x1a/0x30
 </TASK>
---[ end trace 0000000000000000 ]---
------------[ cut here ]------------
refcount_t: underflow; use-after-free.
WARNING: CPU: 7 PID: 304 at lib/refcount.c:28 refcount_warn_saturate+0xd0/0x130
Modules linked in: xe(+) intel_vsec drm_gpuvm drm_gpusvm gpu_sched edac_mce_amd snd_hda_intel drm_buddy edac_core snd_intel_dspcfg drm_exec snd_intel_sdw_acpi drm_suballoc_helper intel_rapl_msr amd_atl snd_hda_codec drm_ttm_helper intel_rapl_common ttm snd_hda_core drm_display_helper snd_hwdep kvm_amd snd_pcm cec ee1004 i2c_algo_bit snd_timer wmi_bmof kvm sp5100_tco snd irqbypass soundcore polyval_clmulni watchdog video mlx4_core(+) ghash_clmulni_intel rapl ccp i2c_piix4 i2c_smbus k10temp onboard_usb_dev sch_fq_codel wmi mousedev evdev joydev rtc_cmos gpio_amdpt mac_hid hid_steam gpio_generic tiny_power_button button xt_comment xt_MASQUERADE nf_nat nf_conntrack nf_defrag_ipv6 nf_defrag_ipv4 xt_CHECKSUM vhost_vsock vmw_vsock_virtio_transport_common vhost vhost_iotlb vsock veth uinput tun rbd r8169 realtek mdio_devres of_mdio fixed_phy fwnode_mdio libphy mdio_bus ntsync loop ceph libceph netfs br_netfilter bridge stp llc atkbd libps2 serio vivaldi_fmap fuse efi_pstore configfs nfnetlink zram 842_decompress
 842_compress lz4hc_compress lz4_compress dmi_sysfs crc32c_cryptoapi ext4 crc16 mbcache jbd2 dm_crypt encrypted_keys trusted asn1_encoder tee input_leds led_class raid1 hid_generic md_mod usbhid hid sd_mod vfat fat ahci libahci nls_iso8859_1 nls_cp437 libata nvme dm_mod nvme_core dax tpm_crb scsi_mod xhci_pci sha512_ssse3 nvme_keyring sha1_ssse3 tpm_tis xhci_hcd aesni_intel nvme_auth scsi_common tpm_tis_core btrfs blake2b_generic xor raid6_pq af_packet efivarfs tpm rng_core libaescfb ecdh_generic ecc autofs4
CPU: 7 UID: 0 PID: 304 Comm: kworker/7:1 Tainted: G        W           6.16.9 #1-NixOS PREEMPT(voluntary)
Tainted: [W]=WARN
Hardware name: To Be Filled By O.E.M. B550M Pro4/B550M Pro4, BIOS L3.61 04/08/2025
Workqueue: events drm_connector_free_work_fn
RIP: 0010:refcount_warn_saturate+0xd0/0x130
Code: 0b 90 90 e9 0d fa 7f ff 80 3d 10 da 92 01 00 0f 85 75 ff ff ff c6 05 03 da 92 01 01 90 48 c7 c7 08 d5 26 ae e8 31 59 a0 ff 90 <0f> 0b 90 90 e9 e2 f9 7f ff 80 3d e6 d9 92 01 00 0f 85 4a ff ff ff
RSP: 0018:ffffd2f980cfbd90 EFLAGS: 00010282
RAX: 0000000000000000 RBX: ffff8eb7d123c200 RCX: 0000000000000027
RDX: ffff8ed67e59e408 RSI: 0000000000000001 RDI: ffff8ed67e59e400
RBP: ffff8eb7e67bf020 R08: 0000000000000000 R09: ffffd2f980cfbc20
R10: ffffffffaeb10a28 R11: 0000000000000003 R12: ffff8eb7da5e0000
R13: ffff8eb7da5e0260 R14: ffff8eb7e67bf060 R15: ffff8eb7da5e0000
FS:  0000000000000000(0000) GS:ffff8ed6cf0cf000(0000) knlGS:0000000000000000
CS:  0010 DS: 0000 ES: 0000 CR0: 0000000080050033
CR2: 0000556187909728 CR3: 000000011aa8d000 CR4: 0000000000f50ef0
PKRU: 55555554
Call Trace:
 <TASK>
 __drm_atomic_helper_connector_destroy_state+0x20/0x80
 drm_atomic_helper_connector_destroy_state+0x15/0x20
 drm_connector_cleanup+0x285/0x350
 intel_connector_destroy+0x31/0x50 [xe]
 drm_connector_free_work_fn+0x72/0x90
 process_one_work+0x18d/0x340
 worker_thread+0x225/0x360
 ? __pfx_worker_thread+0x10/0x10
 kthread+0xfb/0x250
 ? srso_alias_return_thunk+0x5/0xfbef5
 ? finish_task_switch.isra.0+0x99/0x2e0
 ? __pfx_kthread+0x10/0x10
 ? __pfx_kthread+0x10/0x10
 ret_from_fork+0x199/0x1d0
 ? __pfx_kthread+0x10/0x10
 ret_from_fork_asm+0x1a/0x30
 </TASK>
---[ end trace 0000000000000000 ]---
```
