From: "zierf" <zierf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: No cache for popular packages like firefox-devedition/thunderbird/krita
Date: Sun, 30 Nov 2025 16:21:52 +0000
Message-ID: <466610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/466610
X-GitHub-Login: zierf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, I have been observing the problem for quite some time that some packages are not pulled from the cache for no apparent reason, but are completely rebuilt every time.

For some smaller packages, this isn't too relevant, but some easily take over an hour to build. This includes `firefox-devedition-unwrapped`, `thunderbird-unwrapped`, and `krita-unwrapped`.

https://github.com/user-attachments/assets/8395f79a-7eb1-47af-84de-95526e9fb685

https://github.com/user-attachments/assets/e2152686-b579-4a18-9468-e27368204442

If you also have to wait for the build of other CUDA/AI packages beforehand, a simple update can quickly drag on for several hours. Especially if one of these preceding builds fails.

This also happened when I wanted to update the _NixOS/nixpkgs/nixos-unstable_ from revision 050e09e091117c3d7328c7b2b7b577492c43c134 to 2fad6eac6077f03fe109c4d4eb171cf96791faa4 today.
After a long wait for `kdenlive`, which apparently wants to build `ffmpeg-full` and thus presumably `whisper-cpp`, the system rebuild has failed.
I then wanted to investigate the error more closely later, or repin the package to an older version if necessary, so I restarted the rebuild without `kdenlive`. I also removed `obs-backgroundremoval` so that all other important packages would run without having to wait for them again.

https://github.com/user-attachments/assets/10d5872c-3f3b-43da-9caa-2add554ed123

However, it then turned out that this resulted in an hours-long build of Firefox, Thunderbird and Krita, which had apparently been postponed before.

---

I recently integrated _Chaotic's Nyx_ and installed the kernel and proton from _CachyOS_. However, the problem existed long before that and I don't think that's the cause.

There are no overlays for Firefox or Krita, only one for Thunderbird (to better integrate it with `birdtray`). I also don't have any overlays for any library dependencies.
```SH
(final: prev: {
  birdtray = prev.birdtray.overrideAttrs (oldAttrs: {
    qtWrapperArgs = oldAttrs.qtWrapperArgs or [ ] ++ [ "--set MOZ_ENABLE_WAYLAND 0" ];
  });
})
```
I suspect it's related to activating the Nvidia drivers or CUDA. At least I didn't experience this problem to such an extent when I set it up on my AMD system back then.
```Nix
hardware = {
  bluetooth.enable = true;
  enableAllFirmware = true;
  graphics = {
    enable = true;
    enable32Bit = true;
    # extraPackages = with pkgs; [ ];
    # extraPackages32 = with pkgs; [ ];
  };
  nvidia = {
    package = config.boot.kernelPackages.nvidiaPackages.beta;
    modesetting.enable = true;
    nvidiaSettings = true;
    open = true;
    powerManagement.enable = true;
    powerManagement.finegrained = false;
  };
  nvidia-container-toolkit.enable = true;
};
```
```Nix
nixpkgs = {
  config = {
    allowBroken = false;
    allowUnfree = true;
    cudaSupport = true;
    joypixels.acceptLicense = true;
    permittedInsecurePackages = [
      "qtwebengine-5.15.19" # teamspeak3 (v3.6.2)
      "ventoy-qt5-1.1.07"
    ];
  };
};
```
Unfortunately, I haven't found a good resource on how to meaningfully check whether a specific setting is causing a cache miss on my system, or whether Hydra is unable to build or cache the packages properly.

I also tried following this tip [How to debug nix cache misses?](https://discourse.nixos.org/t/how-to-debug-nix-cache-misses/49151/12), but the Hydra pages are very slow and the search is also failing with errors. At the same time, I must say that always keep locking a specific package doesn't seem to be a viable long-term solution.

---

__Firefox__
@jopejoe1
@rhendric

__Thunderbird__
@nydragon

__Krita__
@sifmelcara
@nek0
```SH
$> nix-shell -p nix-info --run "nix-info -m"

 - system: `"x86_64-linux"`
 - host os: `Linux 6.17.8-cachyos, NixOS, 25.11 (Xantusia), 25.11.20251122.050e09e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - nixpkgs: `/nix/store/lrp7nzx3k8myna6hr9vz0liqmqxmkysk-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/466610
