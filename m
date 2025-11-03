From: "talex5" <talex5@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: element-desktop: fails to start ("Cannot create bo" with electron-38.4.0)
Date: Mon, 03 Nov 2025 15:23:29 +0000
Message-ID: <458132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/458132
X-GitHub-Login: talex5
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

After today's update to the latest NixOS 25.05, element-desktop no longer starts (just hangs without opening any window).

- The previous version works: `/nix/store/q024hg61k8hzw2a8d1lyg10wj19qi6za-element-desktop-1.12.1/bin/element-desktop`
- The current one fails: `/nix/store/vgzanjxgvj4xarf83xjjra24fg4psvix-element-desktop-1.12.1/bin/element-desktop`

### Steps to reproduce

1. Run `element-desktop`.
2. Observe that no window opens.

### Expected behaviour

Main window should open

### Screenshots

_No response_

### Relevant log output

```console
> element-desktop
/home/tal/.config/Element exists: yes
/home/tal/.config/Riot exists: no
Reached Electron ready state
Loading app config: /nix/store/vgzanjxgvj4xarf83xjjra24fg4psvix-element-desktop-1.12.1/share/element/webapp/config.json
Loading local config: /home/tal/.config/Element/config.json
Skipping nonexistent file: /home/tal/.config/Element/config.json
No update_base_url is defined: auto update is disabled
Fetching translation json for locale: en_EN
Changing application language to en
Fetching translation json for locale: en
Resetting the UI components after locale change
Resetting the UI components after locale change
Opening main window
Ensuring storage is ready
Using storage mode 'encrypted' with backend 'gnome_libsecret'
(node:6675) [DEP0044] DeprecationWarning: The `util.isArray` API is deprecated. Please use `Array.isArray()` instead.
(Use `electron --trace-deprecation ...` to show where the warning was created)
[6728:1103/150901.488893:ERROR:ui/ozone/platform/wayland/gpu/gbm_pixmap_wayland.cc:82] Cannot create bo with format= RGBA_8888 and usage=SCANOUT
[6728:1103/150901.488946:ERROR:ui/ozone/platform/wayland/gpu/gbm_pixmap_wayland.cc:82] Cannot create bo with format= RGBA_8888 and usage=GPU_READ
[6728:1103/150901.488980:ERROR:gpu/command_buffer/service/shared_image/shared_image_factory.cc:931] CreateSharedImage: could not create backing.
[6728:1103/150901.489040:ERROR:ui/ozone/platform/wayland/gpu/gbm_pixmap_wayland.cc:82] Cannot create bo with format= RGBA_8888 and usage=SCANOUT
[6728:1103/150901.489087:ERROR:ui/ozone/platform/wayland/gpu/gbm_pixmap_wayland.cc:82] Cannot create bo with format= RGBA_8888 and usage=GPU_READ
[6728:1103/150901.489129:ERROR:gpu/command_buffer/service/shared_image/shared_image_factory.cc:931] CreateSharedImage: could not create backing.
[6728:1103/150901.489173:ERROR:ui/ozone/platform/wayland/gpu/gbm_pixmap_wayland.cc:82] Cannot create bo with format= RGBA_8888 and usage=SCANOUT
[6728:1103/150901.489218:ERROR:ui/ozone/platform/wayland/gpu/gbm_pixmap_wayland.cc:82] Cannot create bo with format= RGBA_8888 and usage=GPU_READ
[6728:1103/150901.489257:ERROR:gpu/command_buffer/service/shared_image/shared_image_factory.cc:931] CreateSharedImage: could not create backing.
[6728:1103/150901.489313:ERROR:gpu/command_buffer/service/shared_image/shared_image_manager.cc:389] SharedImageManager::ProduceSkia: Trying to Produce a Skia representation from a non-existent mailbox.
[6728:1103/150901.489384:ERROR:components/viz/service/gl/exit_code.cc:13] Restarting GPU process due to unrecoverable error. Context was lost.
[6770:1103/150901.491924:ERROR:gpu/ipc/client/command_buffer_proxy_impl.cc:127] ContextResult::kTransientFailure: Failed to send GpuControl.CreateCommandBuffer.
[6675:1103/150901.493232:ERROR:content/browser/gpu/gpu_process_host.cc:964] GPU process exited unexpectedly: exit_code=8704
[6781:1103/150901.549030:ERROR:ui/ozone/platform/wayland/gpu/gbm_pixmap_wayland.cc:82] Cannot create bo with format= RGBA_8888 and usage=SCANOUT
[6781:1103/150901.549071:ERROR:ui/ozone/platform/wayland/gpu/gbm_pixmap_wayland.cc:82] Cannot create bo with format= RGBA_8888 and usage=GPU_READ
[6781:1103/150901.549094:ERROR:gpu/command_buffer/service/shared_image/shared_image_factory.cc:931] CreateSharedImage: could not create backing.
[6781:1103/150901.549163:ERROR:ui/ozone/platform/wayland/gpu/gbm_pixmap_wayland.cc:82] Cannot create bo with format= RGBA_8888 and usage=SCANOUT
[6781:1103/150901.549193:ERROR:ui/ozone/platform/wayland/gpu/gbm_pixmap_wayland.cc:82] Cannot create bo with format= RGBA_8888 and usage=GPU_READ
[6781:1103/150901.549219:ERROR:gpu/command_buffer/service/shared_image/shared_image_factory.cc:931] CreateSharedImage: could not create backing.
[6781:1103/150901.549251:ERROR:ui/ozone/platform/wayland/gpu/gbm_pixmap_wayland.cc:82] Cannot create bo with format= RGBA_8888 and usage=SCANOUT
[6781:1103/150901.549278:ERROR:ui/ozone/platform/wayland/gpu/gbm_pixmap_wayland.cc:82] Cannot create bo with format= RGBA_8888 and usage=GPU_READ
[6781:1103/150901.549302:ERROR:gpu/command_buffer/service/shared_image/shared_image_factory.cc:931] CreateSharedImage: could not create backing.
[6781:1103/150901.549340:ERROR:gpu/command_buffer/service/shared_image/shared_image_manager.cc:389] SharedImageManager::ProduceSkia: Trying to Produce a Skia representation from a non-existent mailbox.
[6781:1103/150901.549396:ERROR:components/viz/service/gl/exit_code.cc:13] Restarting GPU process due to unrecoverable error. Context was lost.
[6770:1103/150901.552002:ERROR:gpu/ipc/client/command_buffer_proxy_impl.cc:127] ContextResult::kTransientFailure: Failed to send GpuControl.CreateCommandBuffer.
[6675:1103/150901.553325:ERROR:content/browser/gpu/gpu_process_host.cc:964] GPU process exited unexpectedly: exit_code=8704
[6807:1103/150901.609183:ERROR:ui/ozone/platform/wayland/gpu/gbm_pixmap_wayland.cc:82] Cannot create bo with format= RGBA_8888 and usage=SCANOUT
[6807:1103/150901.609230:ERROR:ui/ozone/platform/wayland/gpu/gbm_pixmap_wayland.cc:82] Cannot create bo with format= RGBA_8888 and usage=GPU_READ
[6807:1103/150901.609260:ERROR:gpu/command_buffer/service/shared_image/shared_image_factory.cc:931] CreateSharedImage: could not create backing.
[6807:1103/150901.609298:ERROR:ui/ozone/platform/wayland/gpu/gbm_pixmap_wayland.cc:82] Cannot create bo with format= RGBA_8888 and usage=SCANOUT
[6807:1103/150901.609324:ERROR:ui/ozone/platform/wayland/gpu/gbm_pixmap_wayland.cc:82] Cannot create bo with format= RGBA_8888 and usage=GPU_READ
[6807:1103/150901.609346:ERROR:gpu/command_buffer/service/shared_image/shared_image_factory.cc:931] CreateSharedImage: could not create backing.
[6807:1103/150901.609422:ERROR:ui/ozone/platform/wayland/gpu/gbm_pixmap_wayland.cc:82] Cannot create bo with format= RGBA_8888 and usage=SCANOUT
[6807:1103/150901.609457:ERROR:ui/ozone/platform/wayland/gpu/gbm_pixmap_wayland.cc:82] Cannot create bo with format= RGBA_8888 and usage=GPU_READ
[6807:1103/150901.609478:ERROR:gpu/command_buffer/service/shared_image/shared_image_factory.cc:931] CreateSharedImage: could not create backing.
[6807:1103/150901.609512:ERROR:gpu/command_buffer/service/shared_image/shared_image_manager.cc:389] SharedImageManager::ProduceSkia: Trying to Produce a Skia representation from a non-existent mailbox.
[6807:1103/150901.609560:ERROR:components/viz/service/gl/exit_code.cc:13] Restarting GPU process due to unrecoverable error. Context was lost.
[6675:1103/150901.615151:ERROR:content/browser/gpu/gpu_process_host.cc:964] GPU process exited unexpectedly: exit_code=8704
[6770:1103/150901.667661:ERROR:gpu/ipc/client/command_buffer_proxy_impl.cc:127] ContextResult::kTransientFailure: Failed to send GpuControl.CreateCommandBuffer.
Changing application language to en
Fetching translation json for locale: en
Resetting the UI components after locale change
```

### Additional context

The difference seems to be the version of electron:

- works: `/nix/store/fbxx3ycg67ppn0z9133zwvh99b62gpg8-electron-38.2.2/bin/electron /nix/store/q024hg61k8hzw2a8d1lyg10wj19qi6za-element-desktop-1.12.1/share/element/electron`
- fails: `/nix/store/1647bw43yhlrn6jnp5sw8nbm5dlg6cnh-electron-38.4.0/bin/electron /nix/store/q024hg61k8hzw2a8d1lyg10wj19qi6za-element-desktop-1.12.1/share/element/electron`

This log message doesn't appear in the working version but does appear (with many later ones) in the failing version:
```
[7954:1103/151838.392587:ERROR:ui/ozone/platform/wayland/gpu/gbm_pixmap_wayland.cc:82] Cannot create bo with format= RGBA_8888 and usage=SCANOUT
```

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.56, NixOS, 25.05 (Warbler), 25.05.20251101.3de8f8d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.5`
 - channels(tal): `""`
 - channels(guest): `""`
 - channels(root): `"nixos-25.05"`
 - nixpkgs: `/nix/store/2mi16w3dcvymsa4lqgygfhcqrjid4ml9-source`


### Notify maintainers

@Ma27 @fadenb @mguentner @D4ndellion @NickCao @teutat3s



### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/458132
