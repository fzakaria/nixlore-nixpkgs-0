From: "dmkhitaryan" <dmkhitaryan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flameshot: 13.3.0 -> 14.0rc1
Date: Thu, 23 Apr 2026 13:01:01 +0000
Message-ID: <507424.c4304558389@nixpkgs.nixlore.dev>
In-Reply-To: <507424@nixpkgs.nixlore.dev>
References: <507424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507424#issuecomment-4304558389
X-GitHub-Login: dmkhitaryan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This broke screenshotting for me on X11. On my main machine I get:
> 
> ```
> ~ ❯ flameshot gui
> flameshot: error: Screenshot portal timed out after 30 seconds
> flameshot: error: Unable to capture screen
> flameshot: info: Screenshot aborted.
> ```
> 
> However on a VM where I bisected the problem to this commit I get (before waking up dunst with `notify-send`, otherwise the above error):
> 
> ```
> ~ ❯ flameshot gui
> flameshot: warning: No DBus System Notification service found
> flameshot: error: Could not locate the `org.freedesktop.portal.Desktop` service
> flameshot: error: Unable to capture screen
> flameshot: info: Screenshot aborted.
> ```
> 
> In the release notes there are a couple of related changes which I'll try soon:
> 
> > Capture Active Monitor (X11 & Windows)
> > When this is enabled Flameshot will skip the monitor selection dialog entirely and will automatically capture whichever monitor your cursor is on. Enable it in Settings → General → "Capture active monitor (skip monitor selection)".
> 
> > D-Bus Capture Method (Linux)
> > A new captureScreen() D-Bus method lets scripts and external applications trigger Flameshot's GUI capture programmatically, making automation and integration even more easier on Linux.
> 
> > D-Bus hang fix: Flameshot no longer hangs on systems without a org.freedesktop.Notifications service registered. (Fixes [flameshot-org/flameshot#4353](https://github.com/flameshot-org/flameshot/issues/4353))

Oh shoot, that's not good. To be honest, I assumed this worked fine, given the lack of issues opened about this in the flameshot repo. To be clear, is this the case with "Legacy X11 screenshot" enabled?

> Legacy X11 Screenshot Fallback
> For users on minimal window managers (i3, xmonad, etc.) without xdg-desktop-portal, there is now a Settings → General → "Use legacy X11 screenshot method" option that bypasses the portal. This is marked as deprecated but ensures Flameshot works in more environments.
