From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/wireless: add enableHardening option
Date: Sat, 31 Jan 2026 00:18:35 +0000
Message-ID: <484382.c3826653888@nixpkgs.nixlore.dev>
In-Reply-To: <484382@nixpkgs.nixlore.dev>
References: <484382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484382#issuecomment-3826653888
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> is not allowed to own the service "fi.w1.wpa_supplicant1" due to security policies in the configuration file

There's something strange going on here: the dbus interface is tested in `nixosTest.wpa_supplicant.basic` and the test is passing with `enableHardening = false`. The policy being referred by the error message is this bit:
```xml
<policy user="wpa_supplicant">
    <allow own="fi.w1.wpa_supplicant1"/>
</policy>
```
It looks like you're running not running wpa_supplicant with the right user, or did not apply unprivileged patch.
Can you share your configuration for testing?

> Here is my own commit which properly disables the hardening changes and makes things work again: https://github.com/tazjin/nixpkgs/commit/4f1847795d007ba73059f4e9c08706526fae9249

Well, this is problematic: the unprivileged patch moves the location of the socket dir, so `enableHardening = false` will break `wpa_cli` and `wpa_gui`. That's why I wasn't doing it.
