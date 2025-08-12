From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] flameshot: 12.1.0-unstable-2025-05-04 -> 13.0.1
Date: Tue, 12 Aug 2025 14:00:40 +0000
Message-ID: <431307.rc2269958664@nixpkgs.nixlore.dev>
In-Reply-To: <431307.patch.05f54c4d89a3@nixpkgs.nixlore.dev>
References: <431307@nixpkgs.nixlore.dev> <431307.patch.05f54c4d89a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431307#discussion_r2269958664
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flameshot/package.nix b/pkgs/by-name/fl/flameshot/package.nix
> @@ -63,8 +59,15 @@ stdenv.mkDerivation {
> [...]
> -    libsForQt5.qtbase
> -    libsForQt5.kguiaddons
> +    kdsingleapplication
> +    kdePackages.qt-color-widgets
> +    kdePackages.qtbase
> +  ]
> +  ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [
> +    kdePackages.kguiaddons

```suggestion
    kdePackages.kguiaddons
    kdePackages.qtwayland
```
a friend reported this on gnome. I did not test this myself.

```
qt.qpa.plugin: Could not find the Qt platform plugin "wayland" in ""
This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.

Available platform plugins are: linuxfb, minimal, minimalegl, vnc, xcb, eglfs, vkkhrdisplay, offscreen.

fish: Job 1, './result/bin/flameshot gui' terminated by signal SIGABRT (Abort)
```
