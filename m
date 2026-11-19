From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jagex-launcher: init at 0.1.8
Date: Thu, 19 Nov 2026 11:42:06 +0000
Message-ID: <547255.c7008079722@nixpkgs.nixlore.dev>
In-Reply-To: <547255@nixpkgs.nixlore.dev>
References: <547255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547255#issuecomment-7008079722
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Logs from attempting to use this on NixOS unstable:
```text
❯ nix-shell -p runelite
❯ ./result/bin/jagex-launcher
Note: Running with --no-sandbox since unprivileged_userns_clone is disabled or apparmor_restrict_unprivileged_userns is enabled.
MESA-LOADER: failed to open dri: /lib/libm.so.6: version `GLIBC_2.43' not found (required by /nix/store/r1bfgf188gmfh2vh2j0x23bv7ywp9b0y-mesa-26.3.0/lib/libgallium-26.3.0.so) (search paths /run/opengl-driver/lib/gbm, suffix _gbm)
MESA-LOADER: failed to open dri: /lib/libm.so.6: version `GLIBC_2.43' not found (required by /nix/store/r1bfgf188gmfh2vh2j0x23bv7ywp9b0y-mesa-26.3.0/lib/libgallium-26.3.0.so) (search paths /run/opengl-driver/lib/gbm, suffix _gbm)
12:37:36.555 (main) › Platform and architecture detected: linux (x64)
12:37:36.565 (main) › Detected user timezone: Europe/Zurich (GMT+01:00)
12:37:36.565 (main) › Application startup initiated.
12:37:36.566 (main) › main window already destroyed
MESA-LOADER: failed to open dri: /lib/libm.so.6: version `GLIBC_2.43' not found (required by /nix/store/r1bfgf188gmfh2vh2j0x23bv7ywp9b0y-mesa-26.3.0/lib/libgallium-26.3.0.so) (search paths /run/opengl-driver/lib/gbm, suffix _gbm)
MESA-LOADER: failed to open dri: /lib/libm.so.6: version `GLIBC_2.43' not found (required by /nix/store/r1bfgf188gmfh2vh2j0x23bv7ywp9b0y-mesa-26.3.0/lib/libgallium-26.3.0.so) (search paths /run/opengl-driver/lib/gbm, suffix _gbm)
MESA-LOADER: failed to open dri: /lib/libm.so.6: version `GLIBC_2.43' not found (required by /nix/store/r1bfgf188gmfh2vh2j0x23bv7ywp9b0y-mesa-26.3.0/lib/libgallium-26.3.0.so) (search paths /run/opengl-driver/lib/gbm, suffix _gbm)
12:37:36.638 (main) › APPIMAGE env is not defined, current application is not an AppImage
Error: net::ERR_CONNECTION_REFUSED
    at SimpleURLLoaderWrapper.<anonymous> (node:electron/js2c/browser_init:2:143434)
    at SimpleURLLoaderWrapper.emit (node:events:514:28)
Error: net::ERR_CONNECTION_REFUSED
    at SimpleURLLoaderWrapper.<anonymous> (node:electron/js2c/browser_init:2:143434)
    at SimpleURLLoaderWrapper.emit (node:events:514:28)
Error: net::ERR_CONNECTION_REFUSED
    at SimpleURLLoaderWrapper.<anonymous> (node:electron/js2c/browser_init:2:143434)
    at SimpleURLLoaderWrapper.emit (node:events:514:28)
12:37:41.040 (main) › Preparing RuneLite launch.
12:37:41.041 (main) › Checking for existing game client installation. {
  installPath: '/home/[omitted]/.local/share/Jagex Launcher/games/runelite/RuneLite.AppImage'
}
12:37:41.041 (main) › Launching RuneLite for character: .
12:37:41.049 (main) › Launched RuneLite.
```
Login using the app worked. When I click "play now" the window is minimised, but nothing else happens.

It also does not recognise the runelite install from the surrounding Nix shell: https://github.com/user-attachments/assets/1d0744f6-ee9b-465f-9674-eb7196715492
