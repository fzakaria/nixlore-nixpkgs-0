From: "eiis1000" <eiis1000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rocmPackages: 7.0.2 -> 7.1.1
Date: Wed, 21 Jan 2026 03:05:01 +0000
Message-ID: <481349.c3775916387@nixpkgs.nixlore.dev>
In-Reply-To: <481349@nixpkgs.nixlore.dev>
References: <481349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481349#issuecomment-3775916387
X-GitHub-Login: eiis1000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is this expected to fix the `MES ring buffer full` Strix Halo issue being reported by many sources (on various OS) recently? I myself am on nixos-unstable with kernelPackages_latest both fully updated and have for several days been running into full system hangs much like is noted here:
https://community.frame.work/t/amd-gpu-mes-timeouts-causing-system-hangs-on-framework-laptop-13-amd-ai-300-series/71364?page=3
https://gitlab.freedesktop.org/drm/amd/-/issues/4881

The logs generally look like this:
```
Jan 20 20:28:25 eabrnixos kernel: hid-generic 0003:413C:B06E.0015: hiddev99,hidraw5: USB HID v1.11 Device [Dell Thunderbolt Dock WD22TB4] on usb-0000:c3:00.3-1.1.5/input0
Jan 20 21:21:23 eabrnixos kernel: Bluetooth: hci0: Opcode 0x0401 failed: -16
Jan 20 21:22:43 eabrnixos kernel: amdgpu 0000:c1:00.0: amdgpu: MES failed to respond to msg=MISC (WAIT_REG_MEM)
Jan 20 21:22:43 eabrnixos kernel: amdgpu 0000:c1:00.0: amdgpu: failed to reg_write_reg_wait
Jan 20 21:22:46 eabrnixos kernel: amdgpu 0000:c1:00.0: amdgpu: MES failed to respond to msg=MISC (WAIT_REG_MEM)
Jan 20 21:22:46 eabrnixos kernel: amdgpu 0000:c1:00.0: amdgpu: failed to reg_write_reg_wait
Jan 20 21:22:48 eabrnixos kernel: amdgpu 0000:c1:00.0: amdgpu: MES failed to respond to msg=MISC (WAIT_REG_MEM)
Jan 20 21:22:48 eabrnixos kernel: amdgpu 0000:c1:00.0: amdgpu: failed to reg_write_reg_wait
Jan 20 21:22:51 eabrnixos kernel: amdgpu 0000:c1:00.0: amdgpu: MES failed to respond to msg=MISC (WAIT_REG_MEM)
Jan 20 21:22:51 eabrnixos kernel: amdgpu 0000:c1:00.0: amdgpu: failed to reg_write_reg_wait
Jan 20 21:22:53 eabrnixos kernel: amdgpu 0000:c1:00.0: amdgpu: MES failed to respond to msg=MISC (WAIT_REG_MEM)
Jan 20 21:22:53 eabrnixos kernel: amdgpu 0000:c1:00.0: amdgpu: failed to reg_write_reg_wait
Jan 20 21:22:56 eabrnixos kernel: amdgpu 0000:c1:00.0: amdgpu: MES failed to respond to msg=MISC (WAIT_REG_MEM)
Jan 20 21:22:56 eabrnixos kernel: amdgpu 0000:c1:00.0: amdgpu: failed to reg_write_reg_wait
Jan 20 21:22:59 eabrnixos kernel: amdgpu 0000:c1:00.0: amdgpu: MES failed to respond to msg=MISC (WAIT_REG_MEM)
Jan 20 21:22:59 eabrnixos kernel: amdgpu 0000:c1:00.0: amdgpu: failed to reg_write_reg_wait
Jan 20 21:23:01 eabrnixos kernel: amdgpu 0000:c1:00.0: amdgpu: MES failed to respond to msg=MISC (WAIT_REG_MEM)
Jan 20 21:23:01 eabrnixos kernel: amdgpu 0000:c1:00.0: amdgpu: failed to reg_write_reg_wait
Jan 20 21:23:04 eabrnixos kernel: amdgpu 0000:c1:00.0: amdgpu: MES failed to respond to msg=MISC (WAIT_REG_MEM)
Jan 20 21:23:04 eabrnixos kernel: amdgpu 0000:c1:00.0: amdgpu: failed to reg_write_reg_wait
Jan 20 21:23:07 eabrnixos kernel: amdgpu 0000:c1:00.0: amdgpu: MES failed to respond to msg=MISC (WAIT_REG_MEM)
Jan 20 21:23:07 eabrnixos kernel: amdgpu 0000:c1:00.0: amdgpu: failed to reg_write_reg_wait
Jan 20 21:23:09 eabrnixos kernel: amdgpu 0000:c1:00.0: amdgpu: MES failed to respond to msg=MISC (WAIT_REG_MEM)
Jan 20 21:23:09 eabrnixos kernel: amdgpu 0000:c1:00.0: amdgpu: failed to reg_write_reg_wait
Jan 20 21:23:12 eabrnixos kernel: amdgpu 0000:c1:00.0: amdgpu: MES failed to respond to msg=MISC (WAIT_REG_MEM)
Jan 20 21:23:12 eabrnixos kernel: amdgpu 0000:c1:00.0: amdgpu: failed to reg_write_reg_wait
Jan 20 21:23:15 eabrnixos kernel: amdgpu 0000:c1:00.0: amdgpu: MES failed to respond to msg=MISC (WAIT_REG_MEM)
Jan 20 21:23:15 eabrnixos kernel: amdgpu 0000:c1:00.0: amdgpu: failed to reg_write_reg_wait
Jan 20 21:23:17 eabrnixos kernel: amdgpu 0000:c1:00.0: amdgpu: MES failed to respond to msg=MISC (WAIT_REG_MEM)
Jan 20 21:23:17 eabrnixos kernel: amdgpu 0000:c1:00.0: amdgpu: failed to reg_write_reg_wait
Jan 20 21:23:20 eabrnixos kernel: amdgpu 0000:c1:00.0: amdgpu: MES failed to respond to msg=MISC (WAIT_REG_MEM)
Jan 20 21:23:20 eabrnixos kernel: amdgpu 0000:c1:00.0: amdgpu: failed to reg_write_reg_wait
Jan 20 21:23:22 eabrnixos kernel: amdgpu 0000:c1:00.0: amdgpu: MES ring buffer is full.
Jan 20 21:23:25 eabrnixos kernel: amdgpu 0000:c1:00.0: amdgpu: MES ring buffer is full.
Jan 20 21:23:27 eabrnixos kernel: amdgpu 0000:c1:00.0: amdgpu: MES ring buffer is full.
Jan 20 21:23:30 eabrnixos kernel: amdgpu 0000:c1:00.0: amdgpu: MES ring buffer is full.
Jan 20 21:23:32 eabrnixos kernel: amdgpu 0000:c1:00.0: amdgpu: MES ring buffer is full.
Jan 20 21:23:35 eabrnixos kernel: amdgpu 0000:c1:00.0: amdgpu: MES ring buffer is full.
Jan 20 21:23:37 eabrnixos kernel: amdgpu 0000:c1:00.0: amdgpu: MES ring buffer is full.
Jan 20 21:23:40 eabrnixos kernel: amdgpu 0000:c1:00.0: amdgpu: MES ring buffer is full.
Jan 20 21:23:43 eabrnixos kernel: amdgpu 0000:c1:00.0: amdgpu: MES ring buffer is full.
Jan 20 21:23:45 eabrnixos kernel: amdgpu 0000:c1:00.0: amdgpu: MES ring buffer is full.
Jan 20 21:23:48 eabrnixos kernel: amdgpu 0000:c1:00.0: amdgpu: MES ring buffer is full.
Jan 20 21:23:50 eabrnixos kernel: amdgpu 0000:c1:00.0: amdgpu: MES ring buffer is full.
```

To be clear, I do not have this patch installed.
