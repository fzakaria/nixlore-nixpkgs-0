From: "0xsimulacra" <0xsimulacra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linux_zen: Kernel panic
Date: Fri, 13 Nov 2026 16:19:43 +0000
Message-ID: <587387.c6858598799@nixpkgs.nixlore.dev>
In-Reply-To: <587387@nixpkgs.nixlore.dev>
References: <587387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/587387#issuecomment-6858598799
X-GitHub-Login: 0xsimulacra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This should have been [fixed in zen2](https://github.com/zen-kernel/zen-kernel/commit/ba87bc06b9e6116ac55347f400d8a9b83c5267e7):
> 
> > When a BH worker runs a work item, the kernel reads through a NULL pointer and panics at boot.
> 
> It's already merged in Nixpkgs and if you use the `nixos-unstable-small` or `nixpkgs-unstable` channels all you have to do is update your system. If not, you can either wait a few days ([track here](https://nixpkgs-tracker.ocfox.me/?pr=586820)) or build a [custom kernel](https://wiki.nixos.org/wiki/Linux_kernel#Custom_configuration).
> 
> I'll leave this issue open just in case the fix doesn't work, but I'm fairly certain it would.

Hello, I let you know that I just updated my flake lock file to the latest head of **nixos-unstable** and I still have this same kernel panic on the Zen kernel:

```nix
"nixpkgs": {
  "locked": {
    "lastModified": 1794386569,
    "narHash": "sha256-x9sADJvoVG0L6RejZB+/BB4YiGZFBZrfTlhF4uBq1tQ=",
    "owner": "nixos",
    "repo": "nixpkgs",
    "rev": "d4f25a3e562008648d45bcf2d70bcc7422cad84e",
    "type": "github"
  },
  "original": {
    "owner": "nixos",
    "ref": "nixos-unstable",
    "repo": "nixpkgs",
    "type": "github"
  }
}
```

My boot config:

```nix
{ pkgs, config, ... }:

{
  boot = {
    # https://github.com/zen-kernel/zen-kernel/wiki/FAQ
    kernelPackages = pkgs.linuxPackages_zen;
    kernelModules = [ "v4l2loopback" ];
    extraModulePackages = [ config.boot.kernelPackages.v4l2loopback ];
    kernel.sysctl = {
      "vm.max_map_count" = 2147483642;
      "vm.swappiness" = 10; # keep swapping low on desktop
      "fs.inotify.max_user_watches" = 1048576; # big codebases / IDEs
    };
    loader.systemd-boot = {
      enable = true;
      consoleMode = "max";
    };
    loader.efi.canTouchEfiVariables = true;
    # Appimage Support
    binfmt.registrations.appimage = {
      wrapInterpreterInShell = false;
      interpreter = "${pkgs.appimage-run}/bin/appimage-run";
      recognitionType = "magic";
      offset = 0;
      mask = ''\xff\xff\xff\xff\x00\x00\x00\x00\xff\xff\xff'';
      magicOrExtension = ''\x7fELF....AI\x02'';
    };
    # Quiet stage 1 so the per-device LUKS passphrase prompts aren't buried under
    # udev/kernel messages on a mistype (the prompt itself is unaffected).
    kernelParams = [
      "quiet"
      "rd.udev.log_level=3"
      "udev.log_level=3"
    ];
    plymouth.enable = false;
    supportedFilesystems = [
      "vfat" # FAT32
      "exfat"
      "ntfs" # (kernel side; actual driver may be ntfs3)
      "ext2"
      "ext3"
      "ext4"
      "xfs"
      "btrfs"
    ];
  };
}
```
