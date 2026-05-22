From: "W1Z44RD" <W1Z44RD@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_steam:_Proton_11_(Wine_11)_DX12_games_fail_=E2=80=94_"Direc?= =?utf-8?q?tX_12_is_not_supported"?=
Date: Fri, 22 May 2026 22:03:16 +0000
Message-ID: <515660.c4522978535@nixpkgs.nixlore.dev>
In-Reply-To: <515660@nixpkgs.nixlore.dev>
References: <515660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/515660#issuecomment-4522978535
X-GitHub-Login: W1Z44RD
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update: root cause identified

 Not a Wine 11 bug. The failure is in Vulkan ICD loading, before VKD3D-Proton or D3D12 ever runs.

**Cause:** NixOS Mesa 26.1.0 is linked against glibc 2.42 (which introduced new ABI versions
`GLIBC_ABI_GNU2_TLS` and `GLIBC_ABI_DT_X86_64_PLT`). Steam Linux Runtime 3 (sniper) ships an older internal
glibc that lacks those symbol versions. Inside pressure-vessel, every NixOS Mesa Vulkan driver fails to
`dlopen`:

[Vulkan Loader] ERROR: /lib/x86_64-linux-gnu/libc.so.6: version `GLIBC_ABI_GNU2_TLS' not found
(required by /nix/store/.../mesa-26.1.0/lib/libvulkan_radeon.so)
[Vulkan Loader] ERROR | DRIVER: loader_icd_scan: Failed loading library associated with ICD JSON
/nix/store/.../mesa-26.1.0/lib/libvulkan_radeon.so. Ignoring this JSON

With zero working ICDs:

err:vulkan:init_physical_devices Failed to enumerate physical devices, res -3
warn:vulkan:vulkan_instance_create Failed to create instance, res -3

VKD3D-Proton sees no Vulkan → D3D12 fails. In Cyberpunk this surfaces as silent black-screen.

  **Workarounds tested:**
  - `STEAM_RUNTIME=0` — ignored by SLR3
  - `PRESSURE_VESSEL_GRAPHICS_PROVIDER=/` — does NOT fix this
