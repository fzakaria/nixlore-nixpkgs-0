From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/dbus: dbus-broker makes system unbootable
Date: Tue, 05 May 2026 15:04:46 +0000
Message-ID: <516874.c4380529468@nixpkgs.nixlore.dev>
In-Reply-To: <516874@nixpkgs.nixlore.dev>
References: <516874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/516874#issuecomment-4380529468
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The actual problem is `/etc/machine-id`, not dbus-broker. From your log:

```
systemd[1]: Detected first boot.
systemd[1]: Cannot create '/etc/machine-id': File exists
```

That combination means `/etc/machine-id` is a dangling symlink, so systemd never initialises it. `dbus-broker` reads the machine id at startup and fails hard when it is missing, while `dbus-daemon` only reads it lazily, which is why your system kept booting before. It was already subtly broken on every boot though.

Given the bind mounts for `/etc/ssh`, `/etc/nixos`, `/home`, etc. in the log, I assume you symlink `/etc/machine-id` into persistent storage and the target does not exist. Either create the target once (`systemd-machine-id-setup --root=/persist`, adjust the path) or persist it as a bind mount like the other `/etc` entries.

Can you check `ls -l /etc/machine-id` and your config for a `machine-id` entry to confirm?
