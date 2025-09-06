From: "taha-yassine" <taha-yassine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: linuxKernel.packages.linux_6_16.nvidia_x11_latest_open
Date: Sat, 06 Sep 2025 11:49:20 +0000
Message-ID: <429624.c3261936923@nixpkgs.nixlore.dev>
In-Reply-To: <429624@nixpkgs.nixlore.dev>
References: <429624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/429624#issuecomment-3261936923
X-GitHub-Login: taha-yassine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This error is making me unable to use Linux 6.16 and 6.15 has reached end of life and cannot be used either, and I believe a lot of people having liked this issue are also in the same boat
> 
> To me, it seems we have 5 options:
> 
>     * Not to rebuild anything until 25.11 is released
> 
>     * Go back to Linux LTS
> 
>     * Rebase NixOS to master
> 
>     * Use nvidia (not nvidia-open)
> 
>     * Pin the latest working nvidia-open module
> 
> 
> Logs, just in case

This works with 6.16

```nix
hardware.nvidia.package = config.boot.kernelPackages.nvidiaPackages.mkDriver {
  version = "580.65.06";
  sha256_64bit = "sha256-BLEIZ69YXnZc+/3POe1fS9ESN1vrqwFy6qGHxqpQJP8=";
  openSha256 = "sha256-BKe6LQ1ZSrHUOSoV6UCksUE0+TIa0WcCHZv4lagfIgA=";
  settingsSha256 = "sha256-9PWmj9qG/Ms8Ol5vLQD3Dlhuw4iaFtVHNC0hSyMCU24=";
  usePersistenced = false;
};
```
