From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/moonshine: init
Date: Tue, 28 Jul 2026 22:05:28 +0000
Message-ID: <544393.c5110171399@nixpkgs.nixlore.dev>
In-Reply-To: <544393@nixpkgs.nixlore.dev>
References: <544393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544393#issuecomment-5110171399
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>     * If we want to have tests, they could run `moonshine healthcheck` (not sure how feasible this is in a VM)

Thanks for illuminating me on this flag. Here's mine:

```
  OK       Render nodes  renderD128
  OK      Render access  /dev/dri/renderD128 (owned by group 'render')
  OK           EGL/GLES  amdgpu (HDR-capable, formats: DrmFourcc(AB12), DrmFourcc(AB15), DrmFourcc(AB24), DrmFourcc(AB30), DrmFourcc(AB4H), DrmFourcc(AR12), DrmFourcc(AR15), DrmFourcc(AR24), DrmFourcc(AR30), DrmFourcc(AYUV), DrmFourcc(BA24), DrmFourcc(BX24), DrmFourcc(GR32), DrmFourcc(GR88), DrmFourcc(NV12), DrmFourcc(NV16), DrmFourcc(NV21), DrmFourcc(NV24), DrmFourcc(NV42), DrmFourcc(NV61), DrmFourcc(P010), DrmFourcc(P012), DrmFourcc(P016), DrmFourcc(R16 ), DrmFourcc(R8  ), DrmFourcc(RA24), DrmFourcc(RG16), DrmFourcc(RX24), DrmFourcc(UYVY), DrmFourcc(VYUY), DrmFourcc(XB24), DrmFourcc(XB30), DrmFourcc(XB4H), DrmFourcc(XR24), DrmFourcc(XR30), DrmFourcc(XYUV), DrmFourcc(Y210), DrmFourcc(Y212), DrmFourcc(Y216), DrmFourcc(Y410), DrmFourcc(Y412), DrmFourcc(Y416), DrmFourcc(YU11), DrmFourcc(YU12), DrmFourcc(YU16), DrmFourcc(YU24), DrmFourcc(YUV9), DrmFourcc(YUYV), DrmFourcc(YV11), DrmFourcc(YV12), DrmFourcc(YV16), DrmFourcc(YV24), DrmFourcc(YVU9), DrmFourcc(YVYU))
  OK             Vulkan  AMD Radeon RX 7900 XTX (RADV NAVI31), driver 26.2.99, Vulkan 1.4.354
  OK             Codecs  H.264, HEVC, AV1
  OK            DMA-BUF  VK_KHR_external_memory_fd, VK_EXT_image_drm_format_modifier
  OK           Xwayland  /run/current-system/sw/bin/Xwayland
  OK        Runtime dir  /run/user/1000
  OK      Sleep inhibit  Can acquire logind sleep inhibit (user in moonshine group, polkit rules ok)
  OK             uinput  Writable
  OK               uhid  Writable
  WARN        WSI layer
          WSI layer manifest not found.
          Games will render through XWayland (higher latency, no direct scanout).
          Build and install from the moonshine-wsi crate.
```

Using the upstream flake. If you're running it too, are you also getting a warning with the WSI layer?
