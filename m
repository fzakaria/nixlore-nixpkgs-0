From: "Airzh1124" <Airzh1124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] asusctl: add driver runpath to rog-control-center
Date: Wed, 11 Nov 2026 18:06:57 +0000
Message-ID: <586781.c6803530251@nixpkgs.nixlore.dev>
In-Reply-To: <586781@nixpkgs.nixlore.dev>
References: <586781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586781#issuecomment-6803530251
X-GitHub-Login: Airzh1124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit



NVIDIA's open kernel modules don't register a hwmon device, so with them asusctl has nothing to read from hwmon and uses its NVML fallback whenever the dGPU is active.

- `nm -u` on the 615.78.08 modules shows no hwmon symbols imported, while nouveau and amdgpu register one
  ([nouveau_hwmon.c#L694](https://github.com/torvalds/linux/blob/v7.3/drivers/gpu/drm/nouveau/nouveau_hwmon.c#L694), [amdgpu_pm.c#L4748](https://github.com/torvalds/linux/blob/v7.3/drivers/gpu/drm/amd/pm/amdgpu_pm.c#L4748)).
- [`kernel-open/`](https://github.com/NVIDIA/open-gpu-kernel-modules/tree/615.78.08/kernel-open) has no mention of hwmon in 515.43.04 (the first release), 615.78.08 or 620.70.06 (the latest); I didn't check every release in between.

I haven't checked the closed kernel modules.
