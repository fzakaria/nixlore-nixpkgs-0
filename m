From: "Skullheadx" <Skullheadx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/x11: xautolock service fails to launch
Date: Sat, 29 Aug 2026 08:12:25 +0000
Message-ID: <557627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/557627
X-GitHub-Login: Skullheadx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

When using the `services.xserver.xautolock.locker`, and `services.xserver.xautolock.notifier` with the example config `"${pkgs.libnotify}/bin/notify-send 'Locking in 10 seconds'"`, the script is improperly expanded in the systemd service execstart which causes it to be unable to start the script. For example, my personal lock script becomes `ExecStart=/nix/store/fx8pbb9yr0115kfz6iavsq6jj9nkii3c-xautolock-2.2-7-ga23dd5c/bin/xautolock -noclose -time 15 -locker '/nix/store/7pg5byky8z439lwacz4padl5p81wx0cp-betterlockscreen-4.4.0/bin/betterlockscreen -l dimblur' -notify 10 -notifier '/nix/store/pma8p3yv2ahnfhs71mfx36id341nk1j3-libnotify-0.8.8/bin/notify-send'Locking in 10 seconds''` which results in a usage error. The proper expansion is with `-notifier '/nix/store/pma8p3yv2ahnfhs71mfx36id341nk1j3-libnotify-0.8.8/bin/notify-send 'Locking in 10 seconds'"`

### Steps to reproduce

1. use x11, and install libnotify, betterlockscreen, and i3lock-color
3. set   security.pam.services.betterlockscreen = {};
4. enable services.xserver.xautolock and the notifier.
5. set notifier to the example "${pkgs.libnotify}/bin/notify-send 'Locking in 10 seconds'"
6. rebuild switch, then check `systemctl --user cat xautolock.service` to see the resulting shell. If it fails, you will see in `systemctl --user status xautolock.service`

### Expected behaviour

It's supposed to expand properly and start the service with the notifier script.

### Screenshots

_No response_

### Relevant log output
```console
[andrew@nepsis:~]% systemctl --user cat xautolock.service --no-pager
# /etc/systemd/user/xautolock.service -> /nix/store/aldlrfbjb7c9fyvqdjfj286zydybr8rf-unit-xautolock.service/xautolock.service
[Unit]
Description=xautolock service
PartOf=graphical-session.target
[Service]
Environment="LOCALE_ARCHIVE=/nix/store/50zr450v108c4fsq952jcbk5r902c56z-glibc-locales-2.42-67/lib/locale/locale-archive"
Environment="PATH=/nix/store/97d5ygrvqj55f4nx1x34wfdcc7qn11c0-coreutils-9.11/bin:/nix/store/ibg16grw5is7i7ilnflc5xmj6fwksqkl-findutils-4.11.0/bin:/nix/store/4dgym2zhac9vy0vrih4gsplh0wpfl13m-gnugrep-3.12/bin:/nix/store/rxd8p6g4k4s0sx4q1szmzvp9rsmhmfys-gnused-4.10/bin:/nix/store/mc901k2s1n3v1disrj0356l7lwz7l6vg-systemd-261.1/bin:/nix/store/97d5ygrvqj55f4nx1x34wfdcc7qn11c0-coreutils-9.11/sbin:/nix/store/ibg16grw5is7i7ilnflc5xmj6fwksqkl-findutils-4.11.0/sbin:/nix/store/4dgym2zhac9vy0vrih4gsplh0wpfl13m-gnugrep-3.12/sbin:/nix/store/rxd8p6g4k4s0sx4q1szmzvp9rsmhmfys-gnused-4.10/sbin:/nix/store/mc901k2s1n3v1disrj0356l7lwz7l6vg-systemd-261.1/sbin"
Environment="TZDIR=/nix/store/vlgjd2179ahfh509p1aid8fl22bw8ri3-tzdata-2026c/share/zoneinfo"
ExecStart=/nix/store/fx8pbb9yr0115kfz6iavsq6jj9nkii3c-xautolock-2.2-7-ga23dd5c/bin/xautolock -noclose -time 15 -locker '/nix/store/7pg5byky8z439lwacz4padl5p81wx0cp-betterlockscreen-4.4.0/bin/betterlockscreen -l dimblur' -notify 10 -notifier '/nix/store/pma8p3yv2ahnfhs71mfx36id341nk1j3-libnotify-0.8.8/bin/notify-send'Locking in 10 seconds''
Restart=always
[Install]
WantedBy=graphical-session.target
[andrew@nepsis:~]% /nix/store/fx8pbb9yr0115kfz6iavsq6jj9nkii3c-xautolock-2.2-7-ga23dd5c/bin/xautolock -noclose -time 15 -locker '/nix/store/7pg5byky8z439lwacz4padl5p81wx0cp-betterlockscreen-4.4.0/bin/betterlockscreen -l dimblur' -notify 10 -notifier '/nix/store/pma8p3yv2ahnfhs71mfx36id341nk1j3-libnotify-0.8.8/bin/notify-send'Locking in 10 seconds''
Usage : xautolock [-help][-version][-time mins][-locker locker]
                  [-killtime mins][-killer killer]
                  [-notify margin][-notifier notifier][-bell percent]
                  [-corners xxxx][-cornerdelay secs]
                  [-cornerredelay secs][-cornersize pixels]
                  [-nocloseout][-nocloseerr][-noclose]
                  [-enable][-disable][-toggle][-exit][-secure]
                  [-locknow][-unlocknow][-nowlocker locker]
                  [-restart][-resetsaver][-detectsleep][-lockaftersleep]
 -help               : print this message and exit.
 -version            : print version number and exit.
 -time mins          : time before locking the screen [1 <= mins <= 60].
 -locker locker      : program used to lock.
 -nowlocker locker   : program used to lock immediately.
 -killtime killmins  : time after locking at which to run
                       the killer [10 <= killmins <= 120].
 -killer killer      : program used to kill.
 -notify margin      : notify this many seconds before locking.
 -notifier notifier  : program used to notify.
 -bell percent       : loudness of notification beeps.
 -corners xxxx       : corner actions (0, +, -) in this order:
                       topleft topright bottomleft bottomright
 -cornerdelay secs   : time to lock screen in a +' corner.
 -cornerredelay secs : time to relock screen in a +' corner.
 -cornersize pixels  : size of corner areas.
 -nocloseout         : do not close stdout.
 -nocloseerr         : do not close stderr.
 -noclose            : close neither stdout nor stderr.
 -enable             : enable a running xautolock.
 -disable            : disable a running xautolock.
 -toggle             : toggle a running xautolock.
 -locknow            : tell a running xautolock to lock.
 -unlocknow          : tell a running xautolock to unlock.
 -restart            : tell a running xautolock to restart.
 -exit               : kill a running xautolock.
 -secure             : ignore enable, disable, toggle, locknow
                       unlocknow, and restart messages.
 -resetsaver         : reset the screensaver when starting the locker.
 -detectsleep        : reset timers when awaking from sleep.
 -lockaftersleep     : lock immediately after waking up from sleep.
Defaults :
  time          : 10 minutes
  locker        : xlock
  nowlocker     : xlock
  killtime      : 20 minutes
  killer        : none
  notify        : don't notify
  notifier      : none
  bell          : 40%
  corners       : 0000
  cornerdelay   : 5 seconds
  cornerredelay : 5 seconds
  cornersize    : 10 pixels
Version : 2.2
```
### Additional context

I made a workaround by making the notifier call a shell script.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.1.8, NixOS, 26.11 (Zokor), 26.11.20260813.d0356a3`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - channels(root): `"nixos-25.05"`
 - nixpkgs: `/nix/store/rikkb43w4b0829ja5080cpq3110vmph1-source`

### Notify maintainers

@peti

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/557627
