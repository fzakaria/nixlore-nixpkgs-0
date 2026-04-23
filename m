From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flameshot: 13.3.0 -> 14.0rc1
Date: Thu, 23 Apr 2026 12:31:07 +0000
Message-ID: <507424.c4304361179@nixpkgs.nixlore.dev>
In-Reply-To: <507424@nixpkgs.nixlore.dev>
References: <507424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507424#issuecomment-4304361179
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This broke screenshotting for me on X11. On my main machine I get:
```console
~ ❯ flameshot gui
flameshot: error: Screenshot portal timed out after 30 seconds
flameshot: error: Unable to capture screen
flameshot: info: Screenshot aborted.
```

However on a VM where I bisected the problem to this commit I get (before waking up dunst with `notify-send`, otherwise the above error):
```console
~ ❯ flameshot gui
flameshot: warning: No DBus System Notification service found
flameshot: error: Could not locate the `org.freedesktop.portal.Desktop` service
flameshot: error: Unable to capture screen
flameshot: info: Screenshot aborted.
```

In the release notes there are a couple of related changes which I'll try soon:
> Capture Active Monitor (X11 & Windows)
> When this is enabled Flameshot will skip the monitor selection dialog entirely and will automatically capture whichever monitor your cursor is on. Enable it in Settings → General → "Capture active monitor (skip monitor selection)".

> D-Bus Capture Method (Linux)
> A new captureScreen() D-Bus method lets scripts and external applications trigger Flameshot's GUI capture programmatically, making automation and integration even more easier on Linux.

> D-Bus hang fix: Flameshot no longer hangs on systems without a org.freedesktop.Notifications service registered. (Fixes https://github.com/flameshot-org/flameshot/issues/4353)
