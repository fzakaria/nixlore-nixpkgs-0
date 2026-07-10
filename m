From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] furmark: 2.3.0.0 -> 2.10.2
Date: Fri, 10 Jul 2026 12:00:19 +0000
Message-ID: <518580.c4935043669@nixpkgs.nixlore.dev>
In-Reply-To: <518580@nixpkgs.nixlore.dev>
References: <518580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518580#issuecomment-4935043669
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@PerchunPak finally fixed the issue with the help of Gemini!

https://share.gemini.google/Rqrgbv5dv9fm

> The crash happens specifically in the underlying GeeXLab rendering engine attempting to fetch DPI information through legacy X11 libraries when running under XWayland. Full Desktop Environments (like GNOME or KDE) automatically initialize an X resource database (`xrdb`) with dummy DPI values for backwards compatibility. Minimal Wayland compositors like Hyprland and Sway do not.
>
> When Furmark's test engine launches, it queries `libX11` for DPI data. Because the `xrdb` is unpopulated in Hyprland, it triggers a segmentation fault (`SIGSEGV`). The GUI remains open, but the crashed child process leaves its lockfile active, triggering the "Demo Furmark (GL) already running" error when you attempt to click the button again.
>
> The missing variable here is the X11 resource database initialization. Have you verified what your Wayland compositor passes to XWayland clients seeking legacy X11 DPI values?
>
> ### The Fix
>
> You must manually define the DPI resource for XWayland clients in your Hyprland environment.
>
> 1. Create or open your `~/.Xresources` file and add the target DPI:
> `Xft.dpi: 96`
> 2. Ensure you have the `xorg-xrdb` (or equivalent `xrdb`) package installed on your NixOS system.
> 3. Merge the database manually in your terminal to verify:
> `xrdb -merge ~/.Xresources`
> 4. Launch Furmark and run the benchmark.
>
> To make this persistent across reboots in Hyprland, add the `xrdb` command to your `hyprland.conf` configuration to execute on startup:
>
> `exec-once = xrdb -merge ~/.Xresources`
>
> This will satisfy the legacy X11 calls that Furmark is silently failing on and allow the benchmark window to render correctly under XWayland.
>

So the fix is adding this to ~/.Xresources.
```
Xft.dpi: 96
```
and manually running on compositor startup. You can put this in exec-once of Hyprland.
```
xrdb -merge ~/.Xresources
```
https://github.com/user-attachments/assets/fae927ab-c9b2-4389-8ac2-05204773bd17
