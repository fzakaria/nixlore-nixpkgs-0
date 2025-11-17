From: "msanft" <msanft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Boot stuck due to AMDGPU memory leak after NixOS bump
Date: Mon, 17 Nov 2025 08:17:41 +0000
Message-ID: <462516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/462516
X-GitHub-Login: msanft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After bumping my system from e99366c665bdd53b7b500ccdc5226675cfc51f45 to 85a6c4a07faa12aaccd81b36ba9bfc2bec974fa1, my system got stuck in my motherboard's boot splash screen after unlocking the disk.

No firmware updates took place, so the cause is likely in userspace. After re-booting into an older generation, everything worked again. I examined the dmesg output and was presented with floods of the following:

```
Nov 17 09:03:09 bastion kernel: [drm:amdgpu_cs_ioctl [amdgpu]] *ERROR* Not enough memory for command submission!
Nov 17 09:03:09 bastion kernel: [drm:amdgpu_cs_ioctl [amdgpu]] *ERROR* Not enough memory for command submission!
Nov 17 09:03:09 bastion kernel: [drm:amdgpu_cs_ioctl [amdgpu]] *ERROR* Not enough memory for command submission!
Nov 17 09:03:09 bastion kernel: [drm:amdgpu_cs_ioctl [amdgpu]] *ERROR* Not enough memory for command submission!
Nov 17 09:03:09 bastion kernel: [drm:amdgpu_cs_ioctl [amdgpu]] *ERROR* Not enough memory for command submission!
```

Reading about this for a little, it seems that this error is typically caused by userspace programs leaking graphics memory.

This issue occurred on a setup with a AMD Ryzen 9 9950X CPU and a NVIDIA RTX 3070 GPU, running the latest kernel (i.e., `linuxPackages_latest`).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/462516
