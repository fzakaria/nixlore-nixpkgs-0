From: "i-am-called-glitchy" <i-am-called-glitchy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: linux: Panics because of a bad touchpad
Date: Sun, 20 Jul 2025 20:54:16 +0000
Message-ID: <427013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/427013
X-GitHub-Login: i-am-called-glitchy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

The system crashes rarely but randomly whenever i'm using it.

### Steps to reproduce

Use the system for a while, idk it happens randomly

### Expected behaviour

N/A

### Screenshots

_No response_

### Relevant log output
```console
Jul 20 21:32:29 gbox kernel: psmouse serio1: synaptics: Unable to query device.
Jul 20 21:32:30 gbox kernel: psmouse serio1: synaptics: queried max coordinates: x [..5712], y [..4780]
Jul 20 21:32:30 gbox kernel: psmouse serio1: synaptics: queried min coordinates: x [1232..], y [1074..]
Jul 20 21:32:30 gbox kernel: psmouse serio1: synaptics: Your touchpad (PNP: LEN2014 PNP0f13) says it can support a different bus. If i2c-hid and hid-rmi are not used, you might want to try settin>
Jul 20 21:32:30 gbox kernel: psmouse serio1: synaptics: Touchpad model: 1, fw: 8.1, id: 0x1e2b1, caps: 0xf002a3/0x943300/0x12e800/0x10000, board id: 3075, fw id: 2560
Jul 20 21:32:30 gbox kernel: psmouse serio1: synaptics: serio: Synaptics pass-through port at isa0060/serio1/input0
Jul 20 21:32:30 gbox kernel: input: SynPS/2 Synaptics TouchPad as /devices/platform/i8042/serio1/input/input165
Jul 20 21:32:30 gbox (udev-worker)[617089]: event1: Process '/nix/store/7cjw0450q11cmc80wkmwn6z0jb149jpn-libinput-1.27.1/lib/udev/libinput-fuzz-to-zero /sys/devices/platform/i8042/serio1/input/in>
Jul 20 21:32:31 gbox kernel: input: PS/2 Generic Mouse as /devices/platform/i8042/serio1/input/input167
Jul 20 21:32:31 gbox kernel: BUG: kernel NULL pointer dereference, address: 0000000000000048
Jul 20 21:32:31 gbox kernel: #PF: supervisor write access in kernel mode
Jul 20 21:32:31 gbox kernel: #PF: error_code(0x0002) - not-present page
Jul 20 21:32:31 gbox kernel: PGD 8000000135122067 P4D 8000000135122067 PUD 1215fa067 PMD 0 
Jul 20 21:32:31 gbox kernel: Oops: Oops: 0002 [#1] PREEMPT SMP PTI
Jul 20 21:32:31 gbox kernel: CPU: 0 UID: 0 PID: 616713 Comm: kworker/0:1 Not tainted 6.12.36 #1-NixOS
Jul 20 21:32:31 gbox kernel: Hardware name: LENOVO 20F5S17W04/20F5S17W04, BIOS R02ET74W (1.47 ) 09/15/2020
Jul 20 21:32:31 gbox kernel: Workqueue: events_long serio_handle_event [serio]
Jul 20 21:32:31 gbox kernel: RIP: 0010:synaptics_pt_start+0x32/0x60 [psmouse]
Jul 20 21:32:31 gbox kernel: Code: 00 41 54 55 48 89 fd 53 48 8b bf 00 01 00 00 e8 74 e6 ff ff 4c 8b 20 48 89 c3 48 8b 40 10 48 8d b8 d0 00 00 00 e8 ae 40 a6 e2 <49> 89 6c 24 48 48 8b 7b 10 48 81>
Jul 20 21:32:31 gbox kernel: RSP: 0000:ffffd18e0946be10 EFLAGS: 00010046
Jul 20 21:32:31 gbox kernel: RAX: 0000000000000000 RBX: ffff89d211b3a800 RCX: 0000000000000000
Jul 20 21:32:31 gbox kernel: RDX: 0000000000000000 RSI: 0000000000000000 RDI: 0000000000000000
Jul 20 21:32:31 gbox kernel: RBP: ffff89d2e7d95000 R08: 0000000000000000 R09: 0000000000000000
Jul 20 21:32:31 gbox kernel: R10: 0000000000000000 R11: 0000000000000000 R12: 0000000000000000
Jul 20 21:32:31 gbox kernel: R13: ffff89d203f18450 R14: ffff89d2e7d95450 R15: ffff89d2e7d95108
Jul 20 21:32:31 gbox kernel: FS:  0000000000000000(0000) GS:ffff89d511a00000(0000) knlGS:0000000000000000
Jul 20 21:32:31 gbox kernel: CS:  0010 DS: 0000 ES: 0000 CR0: 0000000080050033
Jul 20 21:32:31 gbox kernel: CR2: 0000000000000048 CR3: 0000000114a76004 CR4: 00000000003726f0
Jul 20 21:32:31 gbox kernel: Call Trace:
Jul 20 21:32:31 gbox kernel:  <TASK>
Jul 20 21:32:31 gbox kernel:  serio_handle_event+0x26e/0x2d0 [serio]
Jul 20 21:32:31 gbox kernel:  process_one_work+0x18a/0x350
Jul 20 21:32:31 gbox kernel:  worker_thread+0x234/0x360
Jul 20 21:32:31 gbox kernel:  ? __pfx_worker_thread+0x10/0x10
Jul 20 21:32:31 gbox kernel:  ? __pfx_worker_thread+0x10/0x10
Jul 20 21:32:31 gbox kernel:  kthread+0xcd/0x100
Jul 20 21:32:31 gbox kernel:  ? __pfx_kthread+0x10/0x10
Jul 20 21:32:31 gbox kernel:  ret_from_fork+0x31/0x50
Jul 20 21:32:31 gbox kernel:  ? __pfx_kthread+0x10/0x10
Jul 20 21:32:31 gbox kernel:  ret_from_fork_asm+0x1a/0x30
Jul 20 21:32:31 gbox kernel:  </TASK>
Jul 20 21:32:31 gbox kernel: Modules linked in: udp_diag inet_diag uvcvideo videobuf2_vmalloc uvc videobuf2_memops videobuf2_v4l2 videobuf2_common videodev mc ccm qrtr snd_seq_dummy snd_hrtimer s>
Jul 20 21:32:31 gbox kernel:  snd_hda_intel crct10dif_pclmul snd_intel_dspcfg crc32_pclmul snd_intel_sdw_acpi polyval_clmulni polyval_generic ghash_clmulni_intel sha512_ssse3 sha256_ssse3 sha1_ss>
Jul 20 21:32:31 gbox kernel:  kvm_intel kvm irqbypass fuse configfs efi_pstore nfnetlink dmi_sysfs ip_tables x_tables autofs4 ext4 crc32c_generic crc16 mbcache jbd2 sr_mod cdrom hid_generic usbhi>
Jul 20 21:32:31 gbox kernel: CR2: 0000000000000048
Jul 20 21:32:31 gbox kernel: ---[ end trace 0000000000000000 ]---
Jul 20 21:32:31 gbox kernel: RIP: 0010:synaptics_pt_start+0x32/0x60 [psmouse]
Jul 20 21:32:31 gbox kernel: Code: 00 41 54 55 48 89 fd 53 48 8b bf 00 01 00 00 e8 74 e6 ff ff 4c 8b 20 48 89 c3 48 8b 40 10 48 8d b8 d0 00 00 00 e8 ae 40 a6 e2 <49> 89 6c 24 48 48 8b 7b 10 48 81>
Jul 20 21:32:31 gbox kernel: RSP: 0000:ffffd18e0946be10 EFLAGS: 00010046
Jul 20 21:32:31 gbox kernel: RAX: 0000000000000000 RBX: ffff89d211b3a800 RCX: 0000000000000000
Jul 20 21:32:31 gbox kernel: RDX: 0000000000000000 RSI: 0000000000000000 RDI: 0000000000000000
Jul 20 21:32:31 gbox kernel: RBP: ffff89d2e7d95000 R08: 0000000000000000 R09: 0000000000000000
Jul 20 21:32:31 gbox kernel: R10: 0000000000000000 R11: 0000000000000000 R12: 0000000000000000
Jul 20 21:32:31 gbox kernel: R13: ffff89d203f18450 R14: ffff89d2e7d95450 R15: ffff89d2e7d95108
Jul 20 21:32:31 gbox kernel: FS:  0000000000000000(0000) GS:ffff89d511a00000(0000) knlGS:0000000000000000
Jul 20 21:32:31 gbox kernel: CS:  0010 DS: 0000 ES: 0000 CR0: 0000000080050033
Jul 20 21:32:31 gbox kernel: CR2: 0000000000000048 CR3: 0000000114a76004 CR4: 00000000003726f0
Jul 20 21:32:31 gbox kernel: note: kworker/0:1[616713] exited with irqs disabled
Jul 20 21:32:31 gbox kernel: note: kworker/0:1[616713] exited with preempt_count 1
-- Boot eea084770bc54f9fa561917231f37d8f --
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.37, NixOS, 25.05 (Warbler), 25.05.806192.10e687235226`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - channels(root): `"home-manager-25.05.tar.gz, nixos-25.05"`
 - nixpkgs: `/nix/store/5dc91x75yx80h489m4jy2l33w0yxg049-nixos-25.05/nixos`

### Notify maintainers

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
GitHub: https://github.com/NixOS/nixpkgs/issues/427013
