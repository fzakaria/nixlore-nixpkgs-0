From: "cathaysia" <cathaysia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: kitty: kitty 0.47.1 config watcher exhausts inotify watches when configuration is managed by Home Manager
Date: Sun, 12 Jul 2026 03:35:32 +0000
Message-ID: <540939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/540939
X-GitHub-Login: cathaysia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

### Issue body

## Description

After upgrading to Kitty 0.47.1 from Nixpkgs, I noticed that GNOME Files (Nautilus) took approximately five seconds to
open. Other applications that rely on filesystem monitoring also started failing.

The problem turned out not to be Nautilus itself. Kitty’s configuration reload helper, kitten __watch_conf__, was
consuming almost the entire per-user inotify watch allowance by recursively monitoring a large portion of /nix/store.

## Environment

- Host distribution: Fedora Linux 44 Workstation
- Kernel: 7.0.14-201.fc44.x86_64
- Desktop: GNOME Shell 50.3
- Kitty: 0.47.1, installed through Nix/Home Manager
- Configuration management: Home Manager
- fs.inotify.max_user_watches: 124160
- fs.inotify.max_user_instances: 128
- fs.inotify.max_queued_events: 16384

Kitty executable:

/nix/store/pdhdg4bm1l14alah1ay4rwd3g7f6l0pd-kitty-0.47.1/bin/kitty

## Symptoms

The initial visible symptom was that Nautilus took around five seconds to open.

At the same time, the user journal showed repeated failures from applications that attempted to create filesystem
watchers:

espanso: unable to start file watcher:
Io(Os { code: 28, kind: StorageFull, message: "No space left on device" })

Systemd’s user manager also failed to create inotify watches for service cgroups:

Failed to add control inotify watch descriptor for control group:
No space left on device

Failed to add memory inotify watch descriptor for control group:
No space left on device

The filesystem itself was not full:

Filesystem       Size  Used  Avail  Use%
/dev/nvme0n1p6   627G  183G   443G   30%

Therefore, ENOSPC referred to exhausted inotify resources rather than disk space.

Espanso entered a restart loop because it could no longer create a file watcher. At one point:

NRestarts=149
ExecMainStatus=101

## Investigation

I first checked which processes had the largest number of ordinary open file descriptors.

The largest consumers were:

PID     COMM          OPEN_FDS
7133    brave         580
7218    brave         253
3592    gnome-shell   232
3382    dbus-broker   215
3228    systemd       167

These values were not particularly unusual and did not explain why the inotify limit had been exhausted.

I then counted inotify watches by parsing the per-FD information under /proc/<pid>/fdinfo:

awk '/^inotify / { n++ } END { print n+0 }' \
  /proc/<pid>/fdinfo/*

This revealed the actual cause:

PID      COMM     WATCHES    INOTIFY_FDS
27298    kitten   123652     1
5368     gsd-xsettings 47    1
4029     xdg-desktop-portal 46 1
6029     xdg-desktop-portal 46 1

Totals at that moment were:

TOTAL watches=124008
LIMIT watches=124160

Thus, Kitty’s helper alone was using:

123652 / 124160 = approximately 99.6%

Only about 152 watches remained available for every other process in the user session.

An earlier instance of the same helper showed a similar result:

PID      COMM     WATCHES    INOTIFY_FDS
11820    kitten   123680     1

## Why this is not visible in lsof

lsof -p <pid> does not display 123,000 open files because the helper does not have 123,000 separate file descriptors.

It has one inotify file descriptor:

kitten
└── one anon_inode:inotify FD
  ├── watch 1
  ├── watch 2
  ├── ...
  └── watch 123652

The inotify watches can be counted with:

grep -h '^inotify ' /proc/27298/fdinfo/* | wc -l

The number of inotify FDs can be checked separately:

find /proc/27298/fd \
  -maxdepth 1 \
  -type l \
  -lname 'anon_inode:inotify'

In this case, the process had only one inotify FD containing more than 123,000 registered watches.

## Offending process

The command line was:

/nix/store/pdhdg4bm1l14alah1ay4rwd3g7f6l0pd-kitty-0.47.1/bin/kitten
__watch_conf__
11804
100
/etc/xdg/kitty/kitty.conf
/home/loongtao/.config/kitty/kitty.conf

The process ancestry was:

systemd --user
└── gnome-shell
  └── kitty
      └── kitten __watch_conf__

The helper was started as part of Kitty’s automatic configuration reload functionality.

## Home Manager configuration layout

My Kitty configuration is managed by Home Manager and is therefore represented by a chain of symbolic links into the
Nix store.

The user-facing link is:

~/.config/kitty/kitty.conf
-> /nix/store/mpcnmfdr9klarzi5imhq0sddy6jf4rxc-home-manager-files/.config/kitty/kitty.conf

The fully resolved target is:

/nix/store/1d0p2g7pd2zpiv18c4hfhcjlg5q8xy76-hm_kittykitty.conf

The configuration also includes a theme from the Nix store:

include /nix/store/l3c4sx1rbgdw1irshh2f334jqj7c4g3a-kitty-themes-0-unstable-2026-03-31/share/kitty-themes/themes/
tokyo_night_storm.conf

There are no broad globinclude directives in my configuration.

## Evidence that /nix/store is being recursively watched

Within approximately four seconds of starting Kitty, the journal contained many messages like these:

kitty.desktop[11820]: inotify watch limit reached at /nix/store/bzaiwbfwgmrx04rm96vb4j0v2n90270z-dbus-1.16.2-dev

kitty.desktop[11820]: inotify watch limit reached at /nix/store/l3c4sx1rbgdw1irshh2f334jqj7c4g3a-kitty-themes-0-
unstable-2026-03-31

kitty.desktop[11820]: inotify watch limit reached at /nix/store/yf0cb8akmrk01jnd50x9p89znac0aqdl-vscode-extension-
charliermarsh-ruff-2026.56.0

kitty.desktop[11820]: inotify watch limit reached at /nix/store/yg8v8aap26967f28xmqgvl29ksp6mgn1-nix-2.33.0

kitty.desktop[11820]: inotify watch limit reached at /nix/store/zzrv2kz5gv9mch8kwqcbifsz5lmv5rnv-kmod-31

These paths are unrelated to Kitty’s configuration. They cover arbitrary packages throughout the Nix store, including
compilers, libraries, fonts, VS Code extensions, system utilities, and other applications.

This strongly suggests that the configuration watcher is recursively traversing /nix/store, possibly because it
follows the Home Manager symlink chain or derives an overly broad directory to watch from the resolved configuration
paths.

## Timeline

The relevant startup sequence was:

11:17:04.770  Kitty application scope started
11:17:05.158  Kitty child process started
11:17:09.078  First "inotify watch limit reached" messages

Therefore, Kitty consumed essentially the entire inotify allowance within approximately four seconds of starting.

The helper remained alive afterward and retained around 123,000 watches.

Restarting Kitty produced a new kitten __watch_conf__ PID with the same behavior, so this was reproducible within the
same session.

## Current conclusion

The immediate cause of the desktop-wide failures is:

1. Kitty 0.47.1 starts kitten __watch_conf__ for automatic configuration reload.
2. The Kitty configuration is managed through Home Manager symlinks into /nix/store.
3. The helper appears to recursively monitor a very large portion of /nix/store.
4. It registers approximately 123,000 inotify watches.
5. This consumes about 99.6% of the system’s per-user inotify watch limit.
6. Other applications can no longer create filesystem watchers.
7. Nautilus becomes slow, while applications such as Espanso fail and enter restart loops.

Increasing fs.inotify.max_user_watches would only mask the problem. A configuration reload helper should not need to
watch most of /nix/store in order to monitor one configuration file and its explicitly included theme.

The likely permanent solutions would be one of:

- Ensure the Kitty configuration watcher watches only the configuration files and their immediate parent directories.
- Avoid recursively following Home Manager/Nix store symlinks.
- Avoid recursively watching the common ancestor of resolved Nix store paths.
- Disable automatic configuration reload as a workaround.
- Patch or update Kitty if this is already fixed upstream.

I am reporting this in Nixpkgs because the behavior appears to be triggered specifically by the combination of Kitty
0.47.1 and Home Manager’s symlink-based configuration layout. It may ultimately need to be fixed upstream in Kitty,
but it has severe session-wide consequences for Nix/Home Manager users.

### Steps to reproduce

1

### Expected behaviour

1

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata

fedora 44

### Notify maintainers

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/540939
