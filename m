From: "ccicnce113424" <ccicnce113424@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] linuxPackages.nvidiaPackages: move the driver derivation into binaries.nix, find nvidia-settings data via XDG
Date: Tue, 26 May 2026 19:01:09 +0000
Message-ID: <519313.rc3306186256@nixpkgs.nixlore.dev>
In-Reply-To: <519313.rc3305546649@nixpkgs.nixlore.dev>
References: <519313@nixpkgs.nixlore.dev> <519313.rc3305546649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519313#discussion_r3306186256
X-GitHub-Login: ccicnce113424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nvidia-x11/kernel-modules.nix b/pkgs/os-specific/linux/nvidia-x11/kernel-modules.nix

Both of the following derivations build successfully.
```nix
pkgs.testers.invalidateFetcherByDrvHash pkgs.fetchzip {
  url = "https://github.com/NVIDIA/open-gpu-kernel-modules/archive/595.71.05.tar.gz";
  hash = "sha256-2tnz4um63Nme3Gefu2K2ezRk19WuCbuOVjD1B7xKRQE=";
  postFetch = "rm -rf $out/.github";
}
```
```nix
pkgs.testers.invalidateFetcherByDrvHash pkgs.fetchzip {
  url = "https://download.nvidia.com/XFree86/NVIDIA-kernel-module-source/NVIDIA-kernel-module-source-595.71.05.tar.xz";
  hash = "sha256-2tnz4um63Nme3Gefu2K2ezRk19WuCbuOVjD1B7xKRQE=";
  postFetch = "rm -rf $out/.github";
}
```
