From: "DiegoNogueiraDev" <DiegoNogueiraDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linux-firmware: amdgpu regression causing freezes, fix available upstream
Date: Sat, 21 Feb 2026 19:49:10 +0000
Message-ID: <466945.c3939320794@nixpkgs.nixlore.dev>
In-Reply-To: <466945@nixpkgs.nixlore.dev>
References: <466945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/466945#issuecomment-3939320794
X-GitHub-Login: DiegoNogueiraDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm experiencing a closely related regression on AMD Barcelo (Renoir) APU with kernel 6.17.0-14-generic on Ubuntu 24.04.4.

**15 consecutive boots on 6.17 — ALL hard-froze. 2 boots on kernel 6.8 — both stable.** Same hardware, same boot parameters.

Full monitoring data shows system completely healthy at time of freeze (42°C CPU, 0% swap, load 0.4). No NMI watchdog trigger, no softlockup, no kdump — indicating PCIe bus hang from GPU firmware lockup.

Hardware: AMD Ryzen 7 5825U (Barcelo), PCI ID `1002:15e7`, ATOM BIOS `113-BARCELO-004`.

Full write-up with infographics and methodology: https://github.com/DiegoNogueiraDev/kernel-617-amdgpu-freeze-bug
