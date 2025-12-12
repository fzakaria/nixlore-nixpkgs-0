From: "seriouscoder43" <seriouscoder43@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: linux: prepare_slab_obj_exts_hook, bio-200: Failed to create slab extension vector!
Date: Fri, 12 Dec 2025 19:50:25 +0000
Message-ID: <470228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/470228
X-GitHub-Login: seriouscoder43
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

Kernel warning with a trace

### Steps to reproduce

Use ext4

### Expected behaviour

No warnings

### Screenshots

_No response_

### Relevant log output
```console
[311869.227079] ------------[ cut here ]------------
[311869.227089] prepare_slab_obj_exts_hook, bio-200: Failed to create slab extension vector!
[311869.227125] WARNING: CPU: 1 PID: 321 at mm/slub.c:2112 alloc_tagging_slab_alloc_hook+0x18c/0x1b0
[311869.227143] Modules linked in: ntfs3 mptcp_diag unix_diag raw_diag xt_addrtype xt_nat xt_mark xt_comment xt_MASQUERADE veth bridge stp llc overlay snd_seq_dummy snd_hrtimer snd_seq snd_seq_device ccm af_packet nfnetlink_queue udp_diag nf_conntrack_netlink tcp_diag inet_diag nft_ct nft_queue nft_chain_nat nf_nat msr nls_iso8859_1 nls_cp437 vfat fat amdgpu rtl8723be btcoexist amdxcp drm_exec gpu_sched rtl8723_common rtl_pci xt_conntrack drm_buddy rtlwifi nf_conntrack btusb uvcvideo mac80211 nf_defrag_ipv6 btrtl nf_defrag_ipv4 videobuf2_vmalloc radeon uvc videobuf2_memops videobuf2_v4l2 videobuf2_common edac_mce_amd edac_core btintel videodev btbcm drm_suballoc_helper drm_ttm_helper snd_hda_codec_conexant btmtk snd_hda_codec_generic snd_hda_codec_hdmi mc crct10dif_pclmul snd_hda_intel crc32_pclmul cfg80211 ttm r8169 bluetooth snd_intel_dspcfg snd_intel_sdw_acpi snd_hda_codec libarc4 polyval_clmulni polyval_generic ip6t_rpfilter realtek snd_hda_core mdio_devres of_mdio drm_display_helper ghash_clmulni_intel ecdh_generic
[311869.227370]  ecc ipt_rpfilter snd_hwdep onboard_usb_dev cec sp5100_tco snd_pcm i2c_algo_bit rtsx_usb_ms psmouse watchdog memstick snd_timer fixed_phy fwnode_mdio joydev mousedev ideapad_laptop snd acpi_cpufreq platform_profile sparse_keymap i2c_piix4 fam15h_power k10temp rtc_cmos libphy rfkill soundcore i2c_smbus xt_pkttype battery xt_LOG evdev nf_log_syslog video wmi mac_hid xt_tcpudp nft_compat ac x_tables serio_raw tiny_power_button button nf_tables libcrc32c sch_fq_codel tun loop kvm_amd ccp kvm irqbypass fuse configfs efi_pstore nfnetlink efivarfs dmi_sysfs autofs4 ext4 crc32c_generic crc16 mbcache jbd2 dm_crypt cbc encrypted_keys trusted asn1_encoder tee tpm rng_core hid_generic usbhid hid rtsx_usb_sdmmc mmc_core sr_mod sd_mod cdrom input_leds led_class atkbd rtsx_usb libps2 vivaldi_fmap crc32c_intel sha512_ssse3 sha256_ssse3 sha1_ssse3 aesni_intel ahci gf128mul libahci crypto_simd cryptd i8042 libata serio xhci_pci ohci_pci ohci_hcd xhci_hcd ehci_pci scsi_mod ehci_hcd scsi_common dm_snapshot dm_bufio dm_mod dax

[311869.227596] CPU: 1 UID: 0 PID: 321 Comm: jbd2/dm-1-8 Not tainted 6.12.60 #1-NixOS
[311869.227605] Hardware name:
[311869.227611] Sched_ext: bpfland_1.0.19_x86_64_unknown_linux_gnu (enabled+all), task: runnable_at=-1ms
[311869.227615] RIP: 0010:alloc_tagging_slab_alloc_hook+0x18c/0x1b0
[311869.227627] Code: ee 4c 89 e7 e8 35 ec ff ff 85 c0 0f 84 1b ff ff ff 90 48 8b 55 60 48 c7 c6 b0 ce 07 87 48 c7 c7 78 51 63 87 e8 55 b4 cf ff 90 <0f> 0b 90 90 eb 93 48 8b 0d 37 a1 a6 01 e9 ae fe ff ff 4c 8d 61 ff
[311869.227633] RSP: 0018:ffffcf60c043bb60 EFLAGS: 00010282
[311869.227639] RAX: 0000000000000000 RBX: ffff8de1a9559900 RCX: 0000000000000027
[311869.227643] RDX: ffff8de59fca3a88 RSI: 0000000000000001 RDI: ffff8de59fca3a80
[311869.227647] RBP: ffff8de282b04400 R08: 0000000000000000 R09: ffffcf60c043b9f0
[311869.227651] R10: ffffffff87f0d188 R11: 0000000000000003 R12: fffff71480a55640
[311869.227654] R13: 0000000000092800 R14: ffffffff86327437 R15: 00000000000000c8
[311869.227659] FS:  0000000000000000(0000) GS:ffff8de59fc80000(0000) knlGS:0000000000000000
[311869.227664] CS:  0010 DS: 0000 ES: 0000 CR0: 0000000080050033
[311869.227668] CR2: 00007f90203be000 CR3: 000000011bf6e000 CR4: 00000000000506f0
[311869.227673] Call Trace:
[311869.227678]  <TASK>
[311869.227687]  kmem_cache_alloc_noprof+0x123/0x300
[311869.227698]  mempool_alloc_noprof+0x87/0x180
[311869.227711]  bio_alloc_bioset+0x226/0x530
[311869.227720]  ? submit_bio_noacct_nocheck+0x197/0x3e0
[311869.227730]  submit_bh_wbc+0x9c/0x160
[311869.227743]  jbd2_journal_commit_transaction+0xcf4/0x1cb0 [jbd2]
[311869.227797]  kjournald2+0xaa/0x250 [jbd2]
[311869.227831]  ? __pfx_autoremove_wake_function+0x10/0x10
[311869.227840]  ? __pfx_kjournald2+0x10/0x10 [jbd2]
[311869.227873]  kthread+0xd0/0x100
[311869.227880]  ? __pfx_kthread+0x10/0x10
[311869.227886]  ret_from_fork+0x34/0x50
[311869.227895]  ? __pfx_kthread+0x10/0x10
[311869.227900]  ret_from_fork_asm+0x1a/0x30
[311869.227911]  </TASK>
[311869.227914] ---[ end trace 0000000000000000 ]---
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.60, NixOS, 25.11 (Xantusia), 25.11.20251209.09eb77e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - nixpkgs: `/nix/store/wdqrnd6fkxdsf4xn2kkfa8f42shfw0i3-source`

### Notify maintainers

@thoughtpolice @alyssais @K900 @Ma27 @NeQuissimus @TredwellGit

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
GitHub: https://github.com/NixOS/nixpkgs/issues/470228
