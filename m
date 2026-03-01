From: "manuel-plavsic" <manuel-plavsic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linux: Fibocom 350-GL modem issues
Date: Sun, 01 Mar 2026 23:56:51 +0000
Message-ID: <493446.c3981338766@nixpkgs.nixlore.dev>
In-Reply-To: <493446@nixpkgs.nixlore.dev>
References: <493446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/493446#issuecomment-3981338766
X-GitHub-Login: manuel-plavsic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I now also get why we thought that managing ModemManager helped. I added the two services `ModemManager-stop-before-sleep` and `ModemManager-restart-after-resume` to my config at the same time as `NetworkManager-radio-wwan-initial-setup`. You think the ModemManager sleep hooks did the trick, but it was the Radio WWAN initial setup all along (since suspend worked reliably before we turned on the modem - that was because the Radio WWAN initial setup set the power state to low). Classic debugging moment 😂.

Btw, the `off` state is not supported by our modem (see below), so let's ignore my previous comments about it.

```
mmcli -m 0 --set-power-state-off
error: couldn't set new power state in the modem: 'GDBus.Error:org.freedesktop.ModemManager1.Error.Core.Unsupported: Unsupported: Requested power transition is not supported by this modem'
```
