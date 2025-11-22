From: "futile" <futile@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amdvlk,nixos/amdvlk: drop
Date: Sat, 22 Nov 2025 20:00:56 +0000
Message-ID: <444693.c3567007697@nixpkgs.nixlore.dev>
In-Reply-To: <444693@nixpkgs.nixlore.dev>
References: <444693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444693#issuecomment-3567007697
X-GitHub-Login: futile
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, running `vkcube` and `vulkaninfo` works, so I guess you are right, huh. Thanks!

This was (and is) the error I see when trying to run an app that uses bevy (Rust gamedev library/framework), which worked before (hidden because long):

Error Output
```
❯ cargo run                                                                                                                                                                                                                                                 ─╯
    Finished `dev` profile [optimized + debuginfo] target(s) in 1.47s
     Running `target/debug/ultra-game`
2025-11-22T19:41:04.230595Z ERROR wgpu_hal::vulkan::instance: GENERAL [Loader Message (0x0)]
        /nix/store/7c23zj0yjqqmrwypjz10yr77prkm8hma-mesa-25.2.6/lib/libvulkan_intel_hasvk.so: undefined symbol: wl_display_dispatch_queue_timeout
2025-11-22T19:41:04.230787Z ERROR wgpu_hal::vulkan::instance:   objects: (type: INSTANCE, hndl: 0x55bfa3a84730, name: ?)
2025-11-22T19:41:04.230805Z ERROR wgpu_hal::vulkan::instance: GENERAL [Loader Message (0x0)]
        loader_icd_scan: Failed loading library associated with ICD JSON /nix/store/7c23zj0yjqqmrwypjz10yr77prkm8hma-mesa-25.2.6/lib/libvulkan_intel_hasvk.so. Ignoring this JSON
2025-11-22T19:41:04.230812Z ERROR wgpu_hal::vulkan::instance:   objects: (type: INSTANCE, hndl: 0x55bfa3a84730, name: ?)
2025-11-22T19:41:04.245194Z ERROR wgpu_hal::vulkan::instance: GENERAL [Loader Message (0x0)]
        /nix/store/7c23zj0yjqqmrwypjz10yr77prkm8hma-mesa-25.2.6/lib/libvulkan_radeon.so: undefined symbol: wl_display_dispatch_queue_timeout
2025-11-22T19:41:04.245221Z ERROR wgpu_hal::vulkan::instance:   objects: (type: INSTANCE, hndl: 0x55bfa3a84730, name: ?)
2025-11-22T19:41:04.245230Z ERROR wgpu_hal::vulkan::instance: GENERAL [Loader Message (0x0)]
        loader_icd_scan: Failed loading library associated with ICD JSON /nix/store/7c23zj0yjqqmrwypjz10yr77prkm8hma-mesa-25.2.6/lib/libvulkan_radeon.so. Ignoring this JSON
2025-11-22T19:41:04.245238Z ERROR wgpu_hal::vulkan::instance:   objects: (type: INSTANCE, hndl: 0x55bfa3a84730, name: ?)
2025-11-22T19:41:04.249113Z ERROR wgpu_hal::vulkan::instance: GENERAL [Loader Message (0x0)]
        /nix/store/7c23zj0yjqqmrwypjz10yr77prkm8hma-mesa-25.2.6/lib/libvulkan_gfxstream.so: undefined symbol: wl_display_dispatch_queue_timeout
2025-11-22T19:41:04.249132Z ERROR wgpu_hal::vulkan::instance:   objects: (type: INSTANCE, hndl: 0x55bfa3a84730, name: ?)
2025-11-22T19:41:04.249139Z ERROR wgpu_hal::vulkan::instance: GENERAL [Loader Message (0x0)]
        loader_icd_scan: Failed loading library associated with ICD JSON /nix/store/7c23zj0yjqqmrwypjz10yr77prkm8hma-mesa-25.2.6/lib/libvulkan_gfxstream.so. Ignoring this JSON
2025-11-22T19:41:04.249147Z ERROR wgpu_hal::vulkan::instance:   objects: (type: INSTANCE, hndl: 0x55bfa3a84730, name: ?)
2025-11-22T19:41:04.254281Z ERROR wgpu_hal::vulkan::instance: GENERAL [Loader Message (0x0)]
        /nix/store/7c23zj0yjqqmrwypjz10yr77prkm8hma-mesa-25.2.6/lib/libvulkan_powervr_mesa.so: undefined symbol: wl_display_dispatch_queue_timeout
2025-11-22T19:41:04.254300Z ERROR wgpu_hal::vulkan::instance:   objects: (type: INSTANCE, hndl: 0x55bfa3a84730, name: ?)
2025-11-22T19:41:04.254310Z ERROR wgpu_hal::vulkan::instance: GENERAL [Loader Message (0x0)]
        loader_icd_scan: Failed loading library associated with ICD JSON /nix/store/7c23zj0yjqqmrwypjz10yr77prkm8hma-mesa-25.2.6/lib/libvulkan_powervr_mesa.so. Ignoring this JSON
2025-11-22T19:41:04.254317Z ERROR wgpu_hal::vulkan::instance:   objects: (type: INSTANCE, hndl: 0x55bfa3a84730, name: ?)
2025-11-22T19:41:04.259279Z ERROR wgpu_hal::vulkan::instance: GENERAL [Loader Message (0x0)]
        /nix/store/7c23zj0yjqqmrwypjz10yr77prkm8hma-mesa-25.2.6/lib/libvulkan_freedreno.so: undefined symbol: wl_display_dispatch_queue_timeout
2025-11-22T19:41:04.259297Z ERROR wgpu_hal::vulkan::instance:   objects: (type: INSTANCE, hndl: 0x55bfa3a84730, name: ?)
2025-11-22T19:41:04.259305Z ERROR wgpu_hal::vulkan::instance: GENERAL [Loader Message (0x0)]
        loader_icd_scan: Failed loading library associated with ICD JSON /nix/store/7c23zj0yjqqmrwypjz10yr77prkm8hma-mesa-25.2.6/lib/libvulkan_freedreno.so. Ignoring this JSON
2025-11-22T19:41:04.259312Z ERROR wgpu_hal::vulkan::instance:   objects: (type: INSTANCE, hndl: 0x55bfa3a84730, name: ?)
2025-11-22T19:41:04.261981Z ERROR wgpu_hal::vulkan::instance: GENERAL [Loader Message (0x0)]
        /nix/store/7c23zj0yjqqmrwypjz10yr77prkm8hma-mesa-25.2.6/lib/libvulkan_virtio.so: undefined symbol: wl_display_dispatch_queue_timeout
2025-11-22T19:41:04.261996Z ERROR wgpu_hal::vulkan::instance:   objects: (type: INSTANCE, hndl: 0x55bfa3a84730, name: ?)
2025-11-22T19:41:04.262002Z ERROR wgpu_hal::vulkan::instance: GENERAL [Loader Message (0x0)]
        loader_icd_scan: Failed loading library associated with ICD JSON /nix/store/7c23zj0yjqqmrwypjz10yr77prkm8hma-mesa-25.2.6/lib/libvulkan_virtio.so. Ignoring this JSON
2025-11-22T19:41:04.262008Z ERROR wgpu_hal::vulkan::instance:   objects: (type: INSTANCE, hndl: 0x55bfa3a84730, name: ?)
2025-11-22T19:41:04.266259Z ERROR wgpu_hal::vulkan::instance: GENERAL [Loader Message (0x0)]
        /nix/store/7c23zj0yjqqmrwypjz10yr77prkm8hma-mesa-25.2.6/lib/libvulkan_asahi.so: undefined symbol: wl_display_dispatch_queue_timeout
2025-11-22T19:41:04.266273Z ERROR wgpu_hal::vulkan::instance:   objects: (type: INSTANCE, hndl: 0x55bfa3a84730, name: ?)
2025-11-22T19:41:04.266279Z ERROR wgpu_hal::vulkan::instance: GENERAL [Loader Message (0x0)]
        loader_icd_scan: Failed loading library associated with ICD JSON /nix/store/7c23zj0yjqqmrwypjz10yr77prkm8hma-mesa-25.2.6/lib/libvulkan_asahi.so. Ignoring this JSON
2025-11-22T19:41:04.266285Z ERROR wgpu_hal::vulkan::instance:   objects: (type: INSTANCE, hndl: 0x55bfa3a84730, name: ?)
2025-11-22T19:41:04.270437Z ERROR wgpu_hal::vulkan::instance: GENERAL [Loader Message (0x0)]
        /nix/store/7c23zj0yjqqmrwypjz10yr77prkm8hma-mesa-25.2.6/lib/libvulkan_broadcom.so: undefined symbol: wl_display_dispatch_queue_timeout
2025-11-22T19:41:04.270451Z ERROR wgpu_hal::vulkan::instance:   objects: (type: INSTANCE, hndl: 0x55bfa3a84730, name: ?)
2025-11-22T19:41:04.270457Z ERROR wgpu_hal::vulkan::instance: GENERAL [Loader Message (0x0)]
        loader_icd_scan: Failed loading library associated with ICD JSON /nix/store/7c23zj0yjqqmrwypjz10yr77prkm8hma-mesa-25.2.6/lib/libvulkan_broadcom.so. Ignoring this JSON
2025-11-22T19:41:04.270464Z ERROR wgpu_hal::vulkan::instance:   objects: (type: INSTANCE, hndl: 0x55bfa3a84730, name: ?)
2025-11-22T19:41:04.284826Z ERROR wgpu_hal::vulkan::instance: GENERAL [Loader Message (0x0)]
        /nix/store/7c23zj0yjqqmrwypjz10yr77prkm8hma-mesa-25.2.6/lib/libvulkan_lvp.so: undefined symbol: wl_display_dispatch_queue_timeout
2025-11-22T19:41:04.284855Z ERROR wgpu_hal::vulkan::instance:   objects: (type: INSTANCE, hndl: 0x55bfa3a84730, name: ?)
2025-11-22T19:41:04.284865Z ERROR wgpu_hal::vulkan::instance: GENERAL [Loader Message (0x0)]
        loader_icd_scan: Failed loading library associated with ICD JSON /nix/store/7c23zj0yjqqmrwypjz10yr77prkm8hma-mesa-25.2.6/lib/libvulkan_lvp.so. Ignoring this JSON
2025-11-22T19:41:04.284872Z ERROR wgpu_hal::vulkan::instance:   objects: (type: INSTANCE, hndl: 0x55bfa3a84730, name: ?)
2025-11-22T19:41:04.290315Z ERROR wgpu_hal::vulkan::instance: GENERAL [Loader Message (0x0)]
        /nix/store/7c23zj0yjqqmrwypjz10yr77prkm8hma-mesa-25.2.6/lib/libvulkan_nouveau.so: undefined symbol: wl_display_dispatch_queue_timeout
2025-11-22T19:41:04.290342Z ERROR wgpu_hal::vulkan::instance:   objects: (type: INSTANCE, hndl: 0x55bfa3a84730, name: ?)
2025-11-22T19:41:04.290350Z ERROR wgpu_hal::vulkan::instance: GENERAL [Loader Message (0x0)]
        loader_icd_scan: Failed loading library associated with ICD JSON /nix/store/7c23zj0yjqqmrwypjz10yr77prkm8hma-mesa-25.2.6/lib/libvulkan_nouveau.so. Ignoring this JSON
2025-11-22T19:41:04.290356Z ERROR wgpu_hal::vulkan::instance:   objects: (type: INSTANCE, hndl: 0x55bfa3a84730, name: ?)
2025-11-22T19:41:04.295270Z ERROR wgpu_hal::vulkan::instance: GENERAL [Loader Message (0x0)]
        /nix/store/7c23zj0yjqqmrwypjz10yr77prkm8hma-mesa-25.2.6/lib/libvulkan_panfrost.so: undefined symbol: wl_display_dispatch_queue_timeout
2025-11-22T19:41:04.295297Z ERROR wgpu_hal::vulkan::instance:   objects: (type: INSTANCE, hndl: 0x55bfa3a84730, name: ?)
2025-11-22T19:41:04.295305Z ERROR wgpu_hal::vulkan::instance: GENERAL [Loader Message (0x0)]
        loader_icd_scan: Failed loading library associated with ICD JSON /nix/store/7c23zj0yjqqmrwypjz10yr77prkm8hma-mesa-25.2.6/lib/libvulkan_panfrost.so. Ignoring this JSON
2025-11-22T19:41:04.295312Z ERROR wgpu_hal::vulkan::instance:   objects: (type: INSTANCE, hndl: 0x55bfa3a84730, name: ?)
2025-11-22T19:41:04.299949Z ERROR wgpu_hal::vulkan::instance: GENERAL [Loader Message (0x0)]
        /nix/store/7c23zj0yjqqmrwypjz10yr77prkm8hma-mesa-25.2.6/lib/libvulkan_intel.so: undefined symbol: wl_display_dispatch_queue_timeout
2025-11-22T19:41:04.299972Z ERROR wgpu_hal::vulkan::instance:   objects: (type: INSTANCE, hndl: 0x55bfa3a84730, name: ?)
2025-11-22T19:41:04.299980Z ERROR wgpu_hal::vulkan::instance: GENERAL [Loader Message (0x0)]
        loader_icd_scan: Failed loading library associated with ICD JSON /nix/store/7c23zj0yjqqmrwypjz10yr77prkm8hma-mesa-25.2.6/lib/libvulkan_intel.so. Ignoring this JSON
2025-11-22T19:41:04.299986Z ERROR wgpu_hal::vulkan::instance:   objects: (type: INSTANCE, hndl: 0x55bfa3a84730, name: ?)
2025-11-22T19:41:04.304453Z ERROR wgpu_hal::vulkan::instance: GENERAL [Loader Message (0x0)]
        /nix/store/7c23zj0yjqqmrwypjz10yr77prkm8hma-mesa-25.2.6/lib/libvulkan_dzn.so: undefined symbol: wl_display_dispatch_queue_timeout
2025-11-22T19:41:04.304468Z ERROR wgpu_hal::vulkan::instance:   objects: (type: INSTANCE, hndl: 0x55bfa3a84730, name: ?)
2025-11-22T19:41:04.304475Z ERROR wgpu_hal::vulkan::instance: GENERAL [Loader Message (0x0)]
        loader_icd_scan: Failed loading library associated with ICD JSON /nix/store/7c23zj0yjqqmrwypjz10yr77prkm8hma-mesa-25.2.6/lib/libvulkan_dzn.so. Ignoring this JSON
2025-11-22T19:41:04.304481Z ERROR wgpu_hal::vulkan::instance:   objects: (type: INSTANCE, hndl: 0x55bfa3a84730, name: ?)
2025-11-22T19:41:04.304519Z ERROR wgpu_hal::vulkan::instance: GENERAL [Loader Message (0x0)]
        vkCreateInstance: Found no drivers!
2025-11-22T19:41:04.304525Z ERROR wgpu_hal::vulkan::instance:   objects: (type: INSTANCE, hndl: 0x55bfa3a84730, name: ?)

thread 'main' (249794) panicked at /home/felix/.cargo/registry/src/index.crates.io-1949cf8c6b5b557f/bevy_render-0.16.1/src/renderer/mod.rs:197:10:
Unable to find a GPU! Make sure you have installed required drivers! For extra information, see: https://github.com/bevyengine/bevy/blob/latest/docs/linux_dependencies.md
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
```
Cleaning the build directory and updating the nixpkgs input of the project's flake.nix now, to see if that helps.

--> It worked! Project is running now again :) Thanks a lot @K900 for letting me know it should work, that helped me try some more stuff! :)
