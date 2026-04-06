From: "ginsanches" <ginsanches@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ovito: crash on launching filechooser on gnome
Date: Mon, 06 Apr 2026 07:21:21 +0000
Message-ID: <507195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/507195
X-GitHub-Login: ginsanches
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

When the filechooser or colorpicker portal of gnome needs to be accessed, such as when loading a file, the program crashes entirely. When launched via the terminal, the issue disappears. This happens both on the stable and unstable version of ovito.

### Steps to reproduce

1. Use GNOME
2. Launch Ovito
3. Click on 'load file'

### Expected behaviour

The filechooser appears to load a file.

### Screenshots

_No response_

### Relevant log output

```console
Apr 06 09:09:56 nixos dbus-daemon[3032]: [session uid=1000 pid=3032] Activating service name='org.gnome.Settings.SearchProvider' requested by ':1.6' (uid=1000 pid=3145 comm="/nix/store/m24xyvj7ibcgcpqyhhdf4i5skmq0nqdd-gnome-")
Apr 06 09:09:56 nixos dbus-daemon[3032]: [session uid=1000 pid=3032] Activating service name='org.gnome.Nautilus' requested by ':1.6' (uid=1000 pid=3145 comm="/nix/store/m24xyvj7ibcgcpqyhhdf4i5skmq0nqdd-gnome-")
Apr 06 09:09:56 nixos dbus-daemon[3032]: [session uid=1000 pid=3032] Activating service name='org.gnome.seahorse.Application' requested by ':1.6' (uid=1000 pid=3145 comm="/nix/store/m24xyvj7ibcgcpqyhhdf4i5skmq0nqdd-gnome-")
Apr 06 09:09:56 nixos dbus-daemon[3032]: [session uid=1000 pid=3032] Successfully activated service 'org.gnome.seahorse.Application'
Apr 06 09:09:56 nixos dbus-daemon[3032]: [session uid=1000 pid=3032] Successfully activated service 'org.gnome.Settings.SearchProvider'
Apr 06 09:09:56 nixos org.gnome.Nautilus[6533]: Connecting to org.freedesktop.Tracker3.Miner.Files
Apr 06 09:09:56 nixos dbus-daemon[3032]: [session uid=1000 pid=3032] Successfully activated service 'org.gnome.Nautilus'
Apr 06 09:09:58 nixos dbus-daemon[3032]: [session uid=1000 pid=3032] Activating service name='org.gnome.seahorse.Application' requested by ':1.6' (uid=1000 pid=3145 comm="/nix/store/m24xyvj7ibcgcpqyhhdf4i5skmq0nqdd-gnome-")
Apr 06 09:09:58 nixos dbus-daemon[3032]: [session uid=1000 pid=3032] Successfully activated service 'org.gnome.seahorse.Application'
Apr 06 09:09:58 nixos systemd[3008]: Started Application launched by gnome-shell.
Apr 06 09:10:01 nixos ovito[6622]: Settings schema 'org.gtk.Settings.FileChooser' is not installed
Apr 06 09:10:01 nixos kernel: traps: .ovito-wrapped[6622] trap int3 ip:7f85d6f0e16f sp:7ffd645ad0f0 error:0 in libglib-2.0.so.0.8600.3[6f16f,7f85d6ec2000+aa000]
Apr 06 09:10:01 nixos systemd-coredump[6661]: Process 6622 (.ovito-wrapped) of user 1000 terminated abnormally with signal 5/TRAP, processing...
Apr 06 09:10:01 nixos systemd[1]: Started Process Core Dump (PID 6661/UID 0).
Apr 06 09:10:01 nixos systemd-timesyncd[725]: Contacted time server [2a05:1083:bef1:6fe6::123]:123 (2.nixos.pool.ntp.org).
Apr 06 09:10:02 nixos systemd-coredump[6662]: Process 6622 (.ovito-wrapped) of user 1000 dumped core.
```

### Additional context

The problem was fixed when the wrapGAppsHook3 was added to the native build inputs.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.77, NixOS, 25.11 (Xantusia), 25.11.20260324.1073dad`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - nixpkgs: `/nix/store/03d4shy8nbqgsrq7q3amqgc461lvds92-source`

### Notify maintainers

@twhitehead @CHN-beta @chillcicada 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/507195
