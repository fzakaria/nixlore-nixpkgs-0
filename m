From: "Michael-D-Hart" <Michael-D-Hart@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linux-firmware: amdgpu regression causing freezes, fix available upstream
Date: Tue, 02 Dec 2025 12:54:44 +0000
Message-ID: <466945.c3601892523@nixpkgs.nixlore.dev>
In-Reply-To: <466945@nixpkgs.nixlore.dev>
References: <466945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/466945#issuecomment-3601892523
X-GitHub-Login: Michael-D-Hart
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was just about to open an issue on this...

This commit updates the firmware version: https://github.com/NixOS/nixpkgs/commit/9c7701dcc7e55cce484ed9b86993314e393866ed

Looking at the [kernel/git/firmware/linux-firmware.git](https://git.kernel.org/pub/scm/linux/kernel/git/firmware/linux-firmware.git/diff/?h=20251125&id=4ee5122b3f58e4c07951746c4425e2f4f42e860f) I see only amdgpu updates moving from [20251111](https://git.kernel.org/pub/scm/linux/kernel/git/firmware/linux-firmware.git/tag/?h=20251111) to [20251125](https://git.kernel.org/pub/scm/linux/kernel/git/firmware/linux-firmware.git/tag/?h=20251125) .

Pinning your flake nikpkgs to the state at the previous commit keeps the system stable. And by stable I mean being able to run for more than 10 minutes without crashing in my case. It is unusable.

flake.nix
```
{
   inputs = {
      # nixpkgs.url = "github:NixOS/nixpkgs/nixos-25.05"; # deprecated
      nixpkgs.url = "github:NixOS/nixpkgs/df3793a20f2e3f62359faf5eb084d3bb88347682"; # works fine, commit before firmware update
      # nixpkgs.url = "github:NixOS/nixpkgs/9c7701dcc7e55cce484ed9b86993314e393866ed"; # breaks things,  display driver crashes, system crashes, reboots, display goes black
      # nixpkgs.url = "github:NixOS/nixpkgs/nixos-25.11"; # latest version, usage conditioned by firmware override
      ...
   }
   ...
}
```

That also means you will stay on 25.05.

To update  to the latest 25.11 and not pin my flake to that commit I have an override:

configuration.nix
```
{ pkgs, ... }:{
 ....
  hardware.firmware = [
    (pkgs.linux-firmware.overrideAttrs (old: {
      version = "20251111";
      src = pkgs.fetchurl {
        # https://www.kernel.org/pub/linux/kernel/firmware/
        url = "https://www.kernel.org/pub/linux/kernel/firmware/linux-firmware-20251111.tar.gz";
        # > nix-prefetch-url https://www.kernel.org/pub/linux/kernel/firmware/linux-firmware-20251111.tar.gz
        sha256 = "0rp2ah8drcnl7fh9vbawa8p8c9lhvn1d8zkl48ckj20vba0maz2g";
      };
    }))
  ];
...
}
```

~~However, some things seem to not work. For example `reboot` or `dd` commands seem to break. I'm not sure this is a issue because of the override or another unreleated nixos package issue.~~ Nevermind that, it was toybox messing with my commands.
