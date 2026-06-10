From: "Silzinc" <Silzinc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: steam: missing build-ids for shared objects
Date: Wed, 10 Jun 2026 05:44:43 +0000
Message-ID: <530223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/530223
X-GitHub-Login: Silzinc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Describe the bug

Upon launching steam, the window simply will not open and crashes. This mostly happens when trying to launch and provides a crash report. This started yesterday.


### Steps to reproduce

Not really sure... I feel like this is also a my-machine problem, simply installing steam and launching does that.

### Expected behaviour

No crash, steam opens normally.

### Screenshots

_No response_

### Relevant log output

```console
PID: 6508 (steamwebhelper)
           UID: 1000 (username)
           GID: 100 (users)
        Signal: 11 (SEGV)
     Timestamp: Wed 2026-06-10 07:31:57 CEST (4s ago)
  Command Line: ./steamwebhelper -nocrashdialog -lang=fr_FR -cachedir=/home/username/.local/share/Steam/config/htmlcache -steampid=5228 -buildid=1780352834 -steamid=76561198827206250 -logdir=/home/username/.local/share/Steam/logs -uimode=7 -startcount=1 -steamuniverse=Public -realm=Global -clientui=/home/username/.local/share/Steam/clientui -steampath=/home/username/.local/share/Steam/ubuntu12_32/steam -launcher=0 --valve-initial-threadpool-size=4 --valve-enable-site-isolation --enable-smooth-scrolling --password-store=basic --log-file=/home/username/.local/share/Steam/logs/cef_log.txt --disable-quick-menu --disable-component-update --gaia-url=http://disabled.invalid --enable-features=PlatformHEVCDecoderSupport --disable-features=WinRetrieveSuggestionsOnlyOnDemand,SpareRendererForSitePerProcess,DcheckIsFatal,BlockPromptsIfIgnoredOften,ValveFFmpegAllowLowDelayHEVC
    Executable: /home/username/.local/share/Steam/ubuntu12_64/steamwebhelper
 Control Group: /user.slice/user-1000.slice/user@1000.service/app.slice/kitty-4998-0.scope
          Unit: user@1000.service
     User Unit: kitty-4998-0.scope
         Slice: user-1000.slice
     Owner UID: 1000 (username)
       Boot ID: 1f18538ec223444f97d605b1b1f0e31b
    Machine ID: d87a5d7f82554655b511f985236994ec
      Hostname: nixos
       Storage: /var/lib/systemd/coredump/core.steamwebhelper.1000.1f18538ec223444f97d605b1b1f0e31b.6508.1781069517000000.zst (present)
  Size on Disk: 12.5M
       Message: Process 6508 (steamwebhelper) of user 1000 dumped core.
                
                Module /nix/store/chqq8mpmpyfi9kgsngya71akv5xicn03-gcc-15.2.0-lib/lib/libstdc++.so.6.0.34 without build-id.
                Module /nix/store/9ks0gxl9ca51aihlr7vsvmqhmcf0nirf-libdisplay-info-0.3.0/lib/libdisplay-info.so.0.3.0 without build-id.
                Module /nix/store/d6vnmfmcz5b299180issiaad4m96wh8k-vulkan-loader-1.4.341.0/lib/libvulkan.so.1.4.341 without build-id.
                Module /nix/store/g273dhprbasws60m9867jdc5s2az689d-libpciaccess-0.19/lib/libpciaccess.so.0.11.1 without build-id.
                Module /nix/store/3lnvi6r17y9kki4r9klzvavranaz3131-bzip2-1.0.8/lib/libbz2.so.1.0.8 without build-id.
                Module /nix/store/waz72vmxc8zk90qqvgg9ikhzdk1kzjy4-xz-5.8.3/lib/liblzma.so.5.8.3 without build-id.
                Module /nix/store/bck1xkk9m0f60352gnjb512ix0n4x9qm-libxml2-2.15.2/lib/libxml2.so.16.1.2 without build-id.
                Module /nix/store/8fbsxg75a01nm3ivxg8kl3zxd7wx34p2-libdrm-2.4.133/lib/libdrm_intel.so.1.133.0 without build-id.
                Module /nix/store/8fbsxg75a01nm3ivxg8kl3zxd7wx34p2-libdrm-2.4.133/lib/libdrm_amdgpu.so.1.133.0 without build-id.
                Module /nix/store/gd74vdpqzq0qmmikvmrf3r3kghhhnf50-zstd-1.5.7/lib/libzstd.so.1.5.7 without build-id.
                Module /nix/store/51g7j72f4b65ywijai10sch1fb50bqmv-libxcb-keysyms-0.4.1/lib/libxcb-keysyms.so.1.0.0 without build-id.
                Module /nix/store/2rb85vmsqq77i6zw3v0kb75y1rxvm5gc-libxshmfence-1.3.3/lib/libxshmfence.so.1.0.0 without build-id.
                Module /nix/store/jj27mc075js673vkgd8fy6xxr34n8n9i-libxcb-1.17.0/lib/libxcb-sync.so.1.0.0 without build-id.
                Module /nix/store/jj27mc075js673vkgd8fy6xxr34n8n9i-libxcb-1.17.0/lib/libxcb-randr.so.0.1.0 without build-id.
                Module /nix/store/wi85nybflfgkny549lc56s2cxfbkv4js-lm-sensors-3.6.2/lib/libsensors.so.5.0.0 without build-id.
                Module /nix/store/jj27mc075js673vkgd8fy6xxr34n8n9i-libxcb-1.17.0/lib/libxcb-xfixes.so.0.0.0 without build-id.
                Module /nix/store/jj27mc075js673vkgd8fy6xxr34n8n9i-libxcb-1.17.0/lib/libxcb-glx.so.0.0.0 without build-id.
                Module /nix/store/jj27mc075js673vkgd8fy6xxr34n8n9i-libxcb-1.17.0/lib/libxcb-present.so.0.0.0 without build-id.
                Module /nix/store/jj27mc075js673vkgd8fy6xxr34n8n9i-libxcb-1.17.0/lib/libxcb-dri3.so.0.1.0 without build-id.
                Module /nix/store/0vsyi3ll34n145g0n8nc8d4s4fs1f3kq-libxxf86vm-1.1.7/lib/libXxf86vm.so.1.0.0 without build-id.
                Module /nix/store/2zs4bbi72plfm8j6zxf1js4f3yc4yzwy-libffi-3.5.2/lib/libffi.so.8.2.0 without build-id.
                Module /nix/store/7gwd2kvkx1s369cwiv5z4x2xjxbppav6-libx11-1.8.13/lib/libX11-xcb.so.1.0.0 without build-id.
                Module /nix/store/bf6wgamqnl3c91iamlb1branrfcwwy7x-libunistring-1.4.2/lib/libunistring.so.5.2.1 without build-id.
                Module /nix/store/6qa00czc79b3nb6ld0mdyacfp2p1k3jx-libidn2-2.3.8/lib/libidn2.so.0.4.0 without build-id.
                Module /nix/store/jj27mc075js673vkgd8fy6xxr34n8n9i-libxcb-1.17.0/lib/libxcb-shm.so.0.0.0 without build-id.
                Module /nix/store/vqyqaaar0dvcdbmzsap60r96n1va0idd-libpng-apng-1.6.56/lib/libpng16.so.16.56.0 without build-id.
                Module /nix/store/0hjbb0k3zn1y8fqm5sn0zfr2h5874qg1-libxdmcp-1.1.5/lib/libXdmcp.so.6.0.0 without build-id.
                Module /nix/store/dpi7sgi4dmnddwjwdi57d8x06sx49vkn-libglvnd-1.7.0/lib/libGLdispatch.so.0.0.0 without build-id.
                Module /nix/store/dpi7sgi4dmnddwjwdi57d8x06sx49vkn-libglvnd-1.7.0/lib/libGLX.so.0.0.0 without build-id.
                Module /nix/store/0nrv9x54jzw1pyqz8kd53a6zckhc1zhn-libxau-1.0.12/lib/libXau.so.6.0.0 without build-id.
                Module /nix/store/61a1nwx3w6rqyaisj5rn1sal1981apm7-zlib-1.3.2/lib/libz.so.1.3.2 without build-id.
                Module /nix/store/xyikkpwkyxx6syba3kfrr0h67ig5hwmn-gcc-15.2.0-libgcc/lib/libgcc_s.so.1 without build-id.
                Module /nix/store/vqdj7h2d94f494in371j7jwz8akymryi-mesa-libgbm-26.0.3/lib/libgbm.so.1.0.0 without build-id.
                Module /nix/store/jj27mc075js673vkgd8fy6xxr34n8n9i-libxcb-1.17.0/lib/libxcb.so.1.1.0 without build-id.
                Module /nix/store/d8927sznk6qnqln6hl9p4d42h8pq49vg-expat-2.8.0/lib/libexpat.so.1.12.0 without build-id.
                Module /nix/store/f9yj1bxn989y7fdrb4jaxd7kjrm3ajbk-libxfixes-6.0.2/lib/libXfixes.so.3.1.0 without build-id.
                Module /nix/store/7gwd2kvkx1s369cwiv5z4x2xjxbppav6-libx11-1.8.13/lib/libX11.so.6.4.0 without build-id.
                Module /nix/store/8fbsxg75a01nm3ivxg8kl3zxd7wx34p2-libdrm-2.4.133/lib/libdrm.so.2.133.0 without build-id.
                Module /nix/store/dpi7sgi4dmnddwjwdi57d8x06sx49vkn-libglvnd-1.7.0/lib/libGL.so.1.7.0 without build-id.
                Module /nix/store/l1im0bii1ld332kcgg0gr72k6xla2dq1-libxext-1.3.7/lib/libXext.so.6.4.0 without build-id.
                Stack trace of thread 6793:
                #0  0x0000000000000000 n/a (n/a + 0x0)
                ELF object binary architecture: AMD x86-64
```

### Additional context

I am using an NVidia GPU on laptop. This mostly happens when launching steam using the GPU, with the following script:
```sh
#!/usr/bin/env bash
export __NV_PRIME_RENDER_OFFLOAD=1
export __NV_PRIME_RENDER_OFFLOAD_PROVIDER=NVIDIA-G0
export __GLX_VENDOR_LIBRARY_NAME=nvidia
export __VK_LAYER_NV_optimus=NVIDIA_only
exec steam
```

### System metadata

```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.33, NixOS, 26.05 (Yarara), 26.05.20260529.e8e446a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.94.2
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/username/.config/nix/nix.conf:/nix/store/j2rc2z2nfv6rfncvnfa9b8wxvjyvyjjv-plasma-workspace-6.6.5/etc/xdg/nix/nix.conf:/nix/store/qiq8caxqaq7l861ra0rzm9xhgxwmnc0m-kglobalacceld-6.6.5/etc/xdg/nix/nix.conf:/nix/store/1qdbg1pm35jg71vcn81pm4dfckrsfllr-baloo-6.26.0/etc/xdg/nix/nix.conf:/home/username/.config/kdedefaults/nix/nix.conf:/home/username/.config/kdedefaults/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/username/.local/share/flatpak/exports/etc/xdg/nix/nix.conf:/var/lib/flatpak/exports/etc/xdg/nix/nix.conf:/home/username/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/username/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/username/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/hmqgwax4s290mg1mi1g9vbabyjckr0db-lix-2.94.2/share`
 - channels(root): `"nixos-25.05, nixos-unstable"`
 - nixpkgs: `/nix/store/mkjiaa6rqz1rxl9w8h1q56w1kc59ifb7-source`
```

### Notify maintainers

@Atemu @K900 @mkg20001 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/530223
