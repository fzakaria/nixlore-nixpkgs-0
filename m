From: "ryan4yin" <ryan4yin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mesa: 26.2.0 can hard-hang Intel iGPUs (i915) with certain apps (e.g. firefox, WezTerm)
Date: Sun, 16 Aug 2026 14:48:23 +0000
Message-ID: <553285.c5308009389@nixpkgs.nixlore.dev>
In-Reply-To: <553285@nixpkgs.nixlore.dev>
References: <553285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/553285#issuecomment-5308009389
X-GitHub-Login: ryan4yin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

  Adding two detailed cases for comparison:

  1. Upstream [Mesa report](https://gitlab.freedesktop.org/mesa/mesa/-/work_items/16066):
     - CPU: 13th Gen Intel Core i7-13700HX
     - GPU: Intel UHD Graphics 770 (Alder Lake-HX GT)
     - Kernel: Linux 7.1.7
     - Mesa 26.2.0: affected
     - Mesa 26.1.6: works
     - Compositor: niri 26.04

  2. My system:
     - CPU: Intel Core Ultra 7 270K Plus
     - GPU: Intel Arrow Lake-S Graphics
     - Kernel: Linux 6.18.44
     - Mesa 26.2.0: affected
     - Mesa 26.1.4: works
     - Driver: i915
     - Compositor: niri 26.04

  On my system, i915 reports a GPU hang, Firefox triggers a device reset, and the desktop recovers. However, Firefox then enters a repeated freeze/recovery loop while the pointer is over its window and remains unusable until terminated. The whole
  system does not require a hard reboot.
