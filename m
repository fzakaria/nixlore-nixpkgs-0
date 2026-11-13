From: "savyajha" <savyajha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nvidia: enable runtime PM on device add too
Date: Fri, 13 Nov 2026 05:57:52 +0000
Message-ID: <587067.c6845454130@nixpkgs.nixlore.dev>
In-Reply-To: <587067@nixpkgs.nixlore.dev>
References: <587067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587067#issuecomment-6845454130
X-GitHub-Login: savyajha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Disclosure: this review was done with the help of Claude Opus 5.5, specifically helping with the udevadm commands.

Tested on an ASUS GA401 (AMD iGPU + RTX 3060 Laptop GPU) with open modules, PRIME offload and powerManagement.finegrained = true, on nixos-unstable d4f25a3 with this commit cherry-picked.

Reproducing the bug: the module is loaded from the initrd, so the driver is already bound when udev coldplugs and only add is replayed. I simulated that with udevadm trigger --action=add --subsystem-match=pci --attr-match=vendor=0x10de:

- master: power/control = on, runtime_status = active (stays on)
- this PR: auto / suspended

Regression checks with the PR:

- nvidia-offload glxinfo -B renders on the RTX 3060, and the GPU goes back to suspended within ~10 s afterwards.
- Suspend/resume: back to suspended after resume.
- PCI remove + rescan: the driver rebinds cleanly, no NVRM errors, control = auto, offload still works.

Two notes:

- supergfxd ships 90-supergfxd-nvidia-pm.rules with the same bind-only rules, so services.supergfxd users have the same gap, though this PR's rules cover it since they run later.
- With add|bind, add can now set power/control=auto before any driver binds. That seemed harmless here (the PCI core keeps an unbound device active), but it's worth confirming that's intended.

LGTM.
