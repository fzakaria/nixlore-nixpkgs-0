From: "levihuayuzhang" <levihuayuzhang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure and help needed: `nvidia-x11` and `cudatoolkit` due to network issue with nvidia domains from China Mainland
Date: Wed, 30 Sep 2026 18:01:56 +0000
Message-ID: <568747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/568747
X-GitHub-Login: levihuayuzhang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi guys,

I'm a NixOS user from China Mainland. I think a lot of Chinese users may have same issue when accessing nvidia's [international/US](https://github.com/NixOS/nixpkgs/blob/ab461358c67a43725fd6feabc5515adf1be38d81/pkgs/os-specific/linux/nvidia-x11/generic.nix#L166) domain due to traffice control of GFW. People may need VPN/proxy to have a reasonable access speed to have `latest` nvidia driver file and cuda toolkits downloaded from those domain. And this may particularly cause trouble when installing NixOS (with no proxy setup yet), thus make a lot of people given up installing NixOS.

Would you mind consider:

1. Wondering if you would like to "additionally" add "extra" official `CN domain` of nvidia sites (see `https://developer.nvidia.cn/downloads`) to packages (maybe `https://download.nvidia.cn` and `https://developer.download.nvidia.cn`, but not sure), so the Chinese users may leverage the local nvidia CDN to speed up download the `cutting edge` nvidia drivers and cudatoolkit.

2. Wondering if you would like to add a `cudaPackages_latest` (just like the `llvmPackages_latest`) to keep tracking the latest version of cuda packages, so it can sync with `config.boot.kernelPackages.nvidiaPackages.latest`'s `CUDA UMD Version` for unstable/rolling update users. (for now it may point to `cudaPackages_13_4`)

3. Wondering if you would like to add `NVIDIA HPC SDK` to cuda packages.


Thanks again for your helps.

Best,
Huayu

@ConnorBaker @GaetanLepage @SomeoneSerge @YorikSar @samuela @ethancedwards8 @prusnak @Kiskae @edwtjo

---
GitHub: https://github.com/NixOS/nixpkgs/issues/568747
