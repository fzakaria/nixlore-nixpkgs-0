From: "kajusnau" <kajusnau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/cosmic: add missing dependencies
Date: Tue, 07 Oct 2025 10:08:05 +0000
Message-ID: <449426.c3376119194@nixpkgs.nixlore.dev>
In-Reply-To: <449426@nixpkgs.nixlore.dev>
References: <449426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449426#issuecomment-3376119194
X-GitHub-Login: kajusnau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**networkmanagerapplet** package installs its own autostart entry at `etc/xdg/autostart/nm-applet.desktop`, which will then be linked if [xdg.autostart.enable](https://search.nixos.org/options?channel=unstable&show=xdg.autostart.enable&query=xdg.autostart) is set to true (the default)

This is slightly problematic - COSMIC already provides its own network applet by default, meaning two network applets will be running at the same time.

We could address this by explicitly disabling the **nm-applet** autostart service via
```
"app-nm\\x2dapplet@autostart" = {
  enable = false;
};
```
but this approach is a little hacky

Another alternative is to patch **networkmanagerapplet** by adding `NotShowIn=COSMIC` to the `nm-applet.desktop`, but I'm not fully certain how this works.

I'm open to ideas and discussion here 🙂
