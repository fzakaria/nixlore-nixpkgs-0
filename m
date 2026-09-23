From: "ccicnce113424" <ccicnce113424@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dbus: fix "ignoring duplicate name" errors
Date: Wed, 23 Sep 2026 11:36:30 +0000
Message-ID: <549241.c5794102043@nixpkgs.nixlore.dev>
In-Reply-To: <549241@nixpkgs.nixlore.dev>
References: <549241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549241#issuecomment-5794102043
X-GitHub-Login: ccicnce113424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After applying this PR, I found that I could no longer adjust the backlight brightness on my laptop's KDE Plasma desktop.

I ruled out a kernel-level issue first, and then found that Powerdevil was not functioning correctly. In particular, Powerdevil was not able to activate several of its D-Bus helper services. It turns out that Powerdevil is indeed not included in `services.dbus.packages`.

For example:

```console
$ systemctl --user status plasma-powerdevil.service
● plasma-powerdevil.service - Powerdevil
     Loaded: loaded (/run/current-system/sw/share/systemd/user/plasma-powerdevil.service; linked-runtime; preset: ignored)
     Active: active (running) since Wed 2026-09-23 19:26:32 CST; 21s ago
 Invocation: 9fea4fd035fe42fb85dca9f5ff7aa448
   Main PID: 2336 (.org_kde_powerd)
      Tasks: 10 (limit: 18145)
     Memory: 15.3M (peak: 17.2M)
        CPU: 330ms
     CGroup: /user.slice/user-1000.slice/user@1000.service/background.slice/plasma-powerdevil.service
             └─2336 /nix/store/ipyrv17svhvnm6ivxffbnlzawpk2pjy9-powerdevil-6.7.5/libexec/org_kde_powerdevil

Sep 23 19:26:32 ccic-laptop org_kde_powerdevil[2336]: org.kde.powerdevil.discretegpuhelper.hasdualgpu failed
Sep 23 19:26:32 ccic-laptop org_kde_powerdevil[2336]: org.kde.powerdevil.chargethresholdhelper.getthreshold failed "D-Bus backend error: Failed to start service org.kde.powerdevil.chargethresholdhelper: The name is not activatable"
Sep 23 19:26:32 ccic-laptop org_kde_powerdevil[2336]: org.kde.powerdevil.chargethresholdhelper.getconservationmode failed "D-Bus backend error: Failed to start service org.kde.powerdevil.chargethresholdhelper: The name is not activatable"
Sep 23 19:26:32 ccic-laptop org_kde_powerdevil[2336]: org.kde.powerdevil.backlighthelper.brightness failed
Sep 23 19:26:32 ccic-laptop systemd[2078]: Started Powerdevil.
Sep 23 19:26:32 ccic-laptop org_kde_powerdevil[2336]: Handle button events action could not check for screen configuration
Sep 23 19:26:32 ccic-laptop org_kde_powerdevil[2336]: org.kde.powerdevil.chargethresholdhelper.getthreshold failed "D-Bus backend error: Failed to start service org.kde.powerdevil.chargethresholdhelper: The name is not activatable"
Sep 23 19:26:32 ccic-laptop org_kde_powerdevil[2336]: org.kde.powerdevil.chargethresholdhelper.getconservationmode failed "D-Bus backend error: Failed to start service org.kde.powerdevil.chargethresholdhelper: The name is not activatable"
Sep 23 19:26:33 ccic-laptop org_kde_powerdevil[2336]: Failed to register with host portal QDBusError("org.freedesktop.portal.Error.Failed", "Could not register app ID: App info not found for 'org.kde.org_kde_powerdevil'")
Sep 23 19:26:33 ccic-laptop org_kde_powerdevil[2336]: Failed to register with host portal QDBusError("org.freedesktop.portal.Error.Failed", "Connection already associated with an application ID")
```
