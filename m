From: "ryan-singleton" <ryan-singleton@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Nvidia open module automatically opts into kernel parameter nvidia.NVreg_OpenRmEnableUnsupportedGpus=1
Date: Sun, 31 Aug 2025 14:37:51 +0000
Message-ID: <438930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/438930
X-GitHub-Login: ryan-singleton
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note: I am technically reporting two things, but only looking to immediately resolve the first one.
- The open Nvidia module enables unsupported GPUs automatically via kernel params
- The above feature causing recent extremely problematic instability

----------

I am running NixOS on unstable (25.11)  with KDE Plasma and Wayland. I have an Nvidia RTX 4080 GPU and I'm using the open Nvidia package option. Below is my entire graphics config module.

```nix
{ lib, config, pkgs, ... }:

{
  services.xserver.videoDrivers = [ "nvidia" ];
  hardware.graphics.enable = true;

  hardware.nvidia = {
    open = true;
    modesetting.enable = true;
    powerManagement.enable = true;
    nvidiaSettings = true;
    package = config.boot.kernelPackages.nvidiaPackages.stable;
  };
  environment.systemPackages = with pkgs; [ mangojuice mangohud ];
}
```

nixos-version
`25.11.20250830.d7600c7 (Xantusia)`

Seeing that I am on a supported GPU, I assume that I really do not need to have the kernel parameter `nvidia.NVreg_OpenRmEnableUnsupportedGpus=1` set. Please correct me if I'm wrong.

Until recently, this has not been an issue and I have ignored it. But when I updated my packages yesterday, I began to experience:

- Slow startup of the KDE session after entering user login.
- Kicking back to login screen after roughly one minute.
  - Hard lockup if re-entering credentials
  - Can re-enter session with ctrl+f2, but then the machine cannot power down or reboot without power cycling manually because watchdog fails to stop

After perusing logs, I decided to take aim at this extraneous parameter. At generations selection, I pressed "e" and manually removed it. My machine then runs just fine.

# Proposal

I'm finding it very difficult to filter out a kernel parameter that gets set in this way. 

Would it not make more sense to have an opt-in option like this?
`hardware.nvidia.enableUnsupportedGpus = true`

Please let me know if you see something that I misunderstand or can be doing differently. Thank you.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/438930
