From: "infgotoinf" <infgotoinf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qt6.qtwebengine: dependent apps hang on start with GBM warning on NVIDIA
Date: Tue, 21 Apr 2026 09:47:32 +0000
Message-ID: <508998.c4287539074@nixpkgs.nixlore.dev>
In-Reply-To: <508998@nixpkgs.nixlore.dev>
References: <508998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/508998#issuecomment-4287539074
X-GitHub-Login: infgotoinf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got the exact same issue with qutebrowser on Sway after adding `services.xserver.videoDrivers = [ "nvidia" ];` to my NixOS configuration:

```sh
$ nix run nixpkgs#qutebrowser
10:52:13 INFO: Run :adblock-update to get adblock lists.
10:52:14 WARNING: GBM is not supported with the current configuration. Fallback to Vulkan rendering in Chromium.
```

However I found a way to fix this by changing `hardware.nvidia.open` from true to false:

```diff
hardware = {
  graphics = {
    enable = true;
  };
  nvidia = {
-    open = true;
+    open = false;
  };
};

services.xserver.videoDrivers = [ "nvidia" ];
```

After rebuilding and rebooting, qutebrowser successfully launched. I then switched back to `hardware.nvidia.open = true`, rebooted and tried to start nextcloud-cliend, anki, jellyfin-desktop and got the exact same errors as in issue description. Then I switched back again to `hardware.nvidia.open = false`, rebooted and every of those applications launched successfully.

I don't know that exact issue is with NVIDIA open drivers, but according to [NixOS Official NVIDIA wiki page](https://wiki.nixos.org/wiki/NVIDIA) they don't support NVIDIA GPUs bellow RTX 20 and GTX 16 series:

> Open-source kernel modules are preferred over and planned to steadily replace proprietary modules[1], although they only support GPUs of the Turing architecture or newer (from GeForce RTX 20 series and GeForce GTX 16 series onwards).

But my GPU is RTX 2060 Super so it should probably work I guess? So I don't really know. NVIDIA drivers are pretty unstable on Linux especcialy on Wayland so that's the only explanation I can come up with.

For more information I recommend to refer to [NixOS Official NVIDIA wiki page](https://wiki.nixos.org/wiki/NVIDIA).

Anyway, hope that helps!
