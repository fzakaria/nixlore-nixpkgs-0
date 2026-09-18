From: "xopclabs" <xopclabs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/amdgpu: overdrive default ppfeaturemask disables GFXOFF and breaks s2idle on Navi 48
Date: Fri, 18 Sep 2026 14:08:53 +0000
Message-ID: <564601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/564601
X-GitHub-Login: xopclabs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

Enabling:
```nix
hardware.amdgpu.overdrive.enable = true;
```
uses `0xfffd7fff` as the default `amdgpu.ppfeaturemask`.

On my RX 9070 XT (Navi 48 / gfx1201), this prevents s2idle from reaching S0i3. The machine appears to suspend, but the eGPU remains powered at approximately 250 W from the wall. On resume, AMDGPU performs a MODE1/SMU reset.

I isolated the failure to the NixOS default mask disabling GFXOFF. Using the upstream-default feature set with only the OverDrive bit added (`ppfeaturemask = "0xfff7ffff"`) restores working s2idle while retaining working OverDrive functionality (tested with LACT utility). 

### Steps to reproduce

1. Configure `hardware.amdgpu.overdrive.enable = true;`
2. Rebuild and reboot
3. `sudo systemctl suspend`
4. At this point on my machine it:
    - GPU power draw ramps up, fans start spinning
    - GPU starts pulling about 250W from the wall
    - AMD PMC reports that the deepest state was not reached
    - AMDGPU performs a MODE1/SMU reset on resume

The solution I found for myself: 
1. Configure `hardware.amdgpu.overdrive.ppfeaturemask = "0xfff7ffff"`
2. Rebuild and reboot
3. `sudo systemctl suspend`
4.  s2idle now works correctly. AMD PMC reports successful S0i3 residency, the eGPU powers down normally, yet overdrive remains available

I additionally tested all combinations of the GFXOFF, STUTTER_MODE, and GFX_DCS differences. Every tested mask with GFXOFF enabled suspends correctly, while every tested mask with GFXOFF disabled fails.

### Expected behaviour

Enabling `hardware.amdgpu.overdrive.enable` should enable AMDGPU OverDrive without disabling unrelated power-management features in a way that breaks suspend.

### Screenshots

_No response_

### Relevant log output

```console
# NixOS default OverDrive mask: GFXOFF off, STUTTER off, GFX_DCS on — FAIL
2026-09-18T14:13:07+02:00 pc kernel: Command line: BOOT_IMAGE=(hd0,gpt1)//kernels/j66ih4hz9b6k8fm6qhspnxancdfwsbda-linux-7.2.4-bzImage init=/nix/store/hdx2xapfpqd6zb0a3amkvj8h1zv85dp4-nixos-system-pc-26.11.20260910.8ce4ef6/init fbcon=rotate:0 root=fstab loglevel=4 amdgpu.ppfeaturemask=0xfffd7fff lsm=landlock,yama,bpf
Sep 18 14:14:08.168806 pc kernel: PM: suspend entry (s2idle)
Sep 18 14:14:19.663669 pc kernel: amd_pmc AMDI0009:00: Last suspend didn't reach deepest state
Sep 18 14:14:19.664229 pc kernel: amdgpu 0000:03:00.0: S3 suspend aborted, resetting...
Sep 18 14:14:19.664461 pc kernel: amdgpu 0000:03:00.0: MODE1 reset
Sep 18 14:14:19.664905 pc kernel: amdgpu 0000:03:00.0: GPU smu mode1 reset
Sep 18 14:14:19.677048 pc kernel: PM: suspend exit

# GFXOFF disabled only — FAIL
2026-09-18T14:36:11+02:00 pc kernel: Command line: BOOT_IMAGE=(hd0,gpt1)//kernels/j66ih4hz9b6k8fm6qhspnxancdfwsbda-linux-7.2.4-bzImage init=/nix/store/4a0i59v2rgf4sdlf5ajghrdbn1km5naw-nixos-system-pc-26.11.20260910.8ce4ef6/init fbcon=rotate:0 root=fstab loglevel=4 amdgpu.ppfeaturemask=0xfff77fff lsm=landlock,yama,bpf
Sep 18 14:37:11.178263 pc kernel: PM: suspend entry (s2idle)
Sep 18 14:37:21.668804 pc kernel: amd_pmc AMDI0009:00: Last suspend didn't reach deepest state
Sep 18 14:37:21.669390 pc kernel: amdgpu 0000:03:00.0: S3 suspend aborted, resetting...
Sep 18 14:37:21.669629 pc kernel: amdgpu 0000:03:00.0: MODE1 reset
Sep 18 14:37:21.670106 pc kernel: amdgpu 0000:03:00.0: GPU smu mode1 reset
Sep 18 14:37:21.683125 pc kernel: PM: suspend exit

# STUTTER disabled only, GFXOFF enabled — WORKS
2026-09-18T14:38:41+02:00 pc kernel: Command line: BOOT_IMAGE=(hd0,gpt1)//kernels/j66ih4hz9b6k8fm6qhspnxancdfwsbda-linux-7.2.4-bzImage init=/nix/store/c0m5qbplm703r7xwgrnnhancxn3d6c2p-nixos-system-pc-26.11.20260910.8ce4ef6/init fbcon=rotate:0 root=fstab loglevel=4 amdgpu.ppfeaturemask=0xfff5ffff lsm=landlock,yama,bpf
Sep 18 14:39:45.892264 pc kernel: PM: suspend entry (s2idle)
Sep 18 14:39:58.046280 pc kernel: PM: suspend exit

# GFX_DCS enabled only, GFXOFF enabled — WORKS
2026-09-18T14:41:43+02:00 pc kernel: Command line: BOOT_IMAGE=(hd0,gpt1)//kernels/j66ih4hz9b6k8fm6qhspnxancdfwsbda-linux-7.2.4-bzImage init=/nix/store/1x25zfadx0ayqzj1hkvydmn82blqnr7p-nixos-system-pc-26.11.20260910.8ce4ef6/init fbcon=rotate:0 root=fstab loglevel=4 amdgpu.ppfeaturemask=0xffffffff lsm=landlock,yama,bpf
Sep 18 14:42:53.118229 pc kernel: PM: suspend entry (s2idle)
Sep 18 14:43:10.858110 pc kernel: PM: suspend exit

# GFXOFF + STUTTER disabled — FAIL
2026-09-18T14:44:33+02:00 pc kernel: Command line: BOOT_IMAGE=(hd0,gpt1)//kernels/j66ih4hz9b6k8fm6qhspnxancdfwsbda-linux-7.2.4-bzImage init=/nix/store/wh3ippfk8g9vds3y98ig1km2mf4lba7s-nixos-system-pc-26.11.20260910.8ce4ef6/init fbcon=rotate:0 root=fstab loglevel=4 amdgpu.ppfeaturemask=0xfff57fff lsm=landlock,yama,bpf
Sep 18 14:45:30.492603 pc kernel: PM: suspend entry (s2idle)
Sep 18 14:45:40.668375 pc kernel: amd_pmc AMDI0009:00: Last suspend didn't reach deepest state
Sep 18 14:45:40.668972 pc kernel: amdgpu 0000:03:00.0: S3 suspend aborted, resetting...
Sep 18 14:45:40.669212 pc kernel: amdgpu 0000:03:00.0: MODE1 reset
Sep 18 14:45:40.669679 pc kernel: amdgpu 0000:03:00.0: GPU smu mode1 reset
Sep 18 14:45:40.682061 pc kernel: PM: suspend exit

# GFXOFF disabled + GFX_DCS enabled — FAIL
2026-09-18T14:47:09+02:00 pc kernel: Command line: BOOT_IMAGE=(hd0,gpt1)//kernels/j66ih4hz9b6k8fm6qhspnxancdfwsbda-linux-7.2.4-bzImage init=/nix/store/b8a3q1234yn0ghjrlgprlbf9chk7wrdb-nixos-system-pc-26.11.20260910.8ce4ef6/init fbcon=rotate:0 root=fstab loglevel=4 amdgpu.ppfeaturemask=0xffff7fff lsm=landlock,yama,bpf
Sep 18 14:48:00.289898 pc kernel: PM: suspend entry (s2idle)
Sep 18 14:48:11.668059 pc kernel: amd_pmc AMDI0009:00: Last suspend didn't reach deepest state
Sep 18 14:48:11.668869 pc kernel: amdgpu 0000:03:00.0: S3 suspend aborted, resetting...
Sep 18 14:48:11.669114 pc kernel: amdgpu 0000:03:00.0: MODE1 reset
Sep 18 14:48:11.669557 pc kernel: amdgpu 0000:03:00.0: GPU smu mode1 reset
Sep 18 14:48:11.681060 pc kernel: PM: suspend exit

# STUTTER disabled + GFX_DCS enabled, GFXOFF enabled — WORKS
2026-09-18T14:49:14+02:00 pc kernel: Command line: BOOT_IMAGE=(hd0,gpt1)//kernels/j66ih4hz9b6k8fm6qhspnxancdfwsbda-linux-7.2.4-bzImage init=/nix/store/2kn88b65lla20vbsjr8sjnddz80y8vrr-nixos-system-pc-26.11.20260910.8ce4ef6/init fbcon=rotate:0 root=fstab loglevel=4 amdgpu.ppfeaturemask=0xfffdffff lsm=landlock,yama,bpf
Sep 18 14:49:50.043054 pc kernel: PM: suspend entry (s2idle)
Sep 18 14:50:07.944398 pc kernel: PM: suspend exit

# Upstream feature set + OverDrive only, GFXOFF enabled — WORKS
2026-09-18T14:58:17+02:00 pc kernel: Command line: BOOT_IMAGE=(hd0,gpt1)//kernels/j66ih4hz9b6k8fm6qhspnxancdfwsbda-linux-7.2.4-bzImage init=/nix/store/qn9s7fjjsq0jcl9wi8dcm6ipic67gdfi-nixos-system-pc-26.11.20260910.8ce4ef6/init fbcon=rotate:0 root=fstab loglevel=4 amdgpu.ppfeaturemask=0xfff7ffff lsm=landlock,yama,bpf
Sep 18 14:59:25.819198 pc kernel: PM: suspend entry (s2idle)
Sep 18 14:59:40.012688 pc kernel: PM: suspend exit
Sep 18 15:00:15.699861 pc kernel: PM: suspend entry (s2idle)
Sep 18 15:00:31.043431 pc kernel: PM: suspend exit
```

### Additional context

Note that this is was tested with RX 9070 used as an eGPU over OcuLink 

I exhaustively tested the three relevant feature-bit differences between upstream default mask and the NixOS OverDrive default:
| Configuration | Mask | GFXOFF | STUTTER_MODE | GFX_DCS | Suspend |
|---|---|---:|---:|---:|---:|
| Upstream default, no OverDrive | `0xfff7bfff` | on | on | off | works |
| Upstream default + OverDrive | `0xfff7ffff` | on | on | off | works |
| Disable GFXOFF only | `0xfff77fff` | off | on | off | fails |
| Disable STUTTER_MODE only | `0xfff5ffff` | on | off | off | works |
| Enable GFX_DCS only | `0xffffffff` | on | on | on | works |
| Disable GFXOFF + STUTTER_MODE | `0xfff57fff` | off | off | off | fails |
| Disable GFXOFF + enable GFX_DCS | `0xffff7fff` | off | on | on | fails |
| Disable STUTTER_MODE + enable GFX_DCS | `0xfffdffff` | on | off | on | works |
| NixOS OverDrive default | `0xfffd7fff` | off | off | on | fails |

I can provide paired working/failing suspend logs and AMD PMC debug output if useful.

---
#### AI disclosure
GPT-5.6 Sol was used to write logging scripts, organize the debugging results, and draft this issue. I performed the tests myself and reviewed everything. 

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.2.4, NixOS, 26.11 (Zokor), 26.11.20260910.8ce4ef6`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - nixpkgs: `/nix/store/wr3njgpzrbmxfcdys91h0x23i9v12551-source`

### Notify maintainers

@JohnRTitor 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/564601
