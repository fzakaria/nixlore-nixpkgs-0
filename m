From: "bokicoder" <bokicoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/scx-loader: fix failure to run when `/etc` is immutable
Date: Sun, 14 Jun 2026 17:47:50 +0000
Message-ID: <531710.c4702549350@nixpkgs.nixlore.dev>
In-Reply-To: <531710@nixpkgs.nixlore.dev>
References: <531710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531710#issuecomment-4702549350
X-GitHub-Login: bokicoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
❯ scxctl get
Error: MethodError(OwnedErrorName("org.freedesktop.DBus.Error.NameHasNoOwner"), Some("Could not activate remote peer 'org.scx.Loader': startup job failed"), Msg { type: Error, serial: 4294967295, sender: UniqueName("org.freedesktop.DBus"), reply-serial: 5, body: Str, fds: [] })
```
```
Jun 14 17:29:48 systemd[1]: Starting DBUS on-demand loader of sched-ext schedulers...
Jun 14 17:29:48 NONE[1328]: scx_loader.service: Failed at step NAMESPACE spawning /nix/store/r6kzfydm6g7m3y752v8222cwvnxpkg2c-scx-loader-1.1.1/bin/scx_loader: No such file or directory
Jun 14 17:29:48 systemd[1]: scx_loader.service: Main process exited, code=exited, status=226/NAMESPACE
Jun 14 17:29:48 systemd[1]: scx_loader.service: Failed with result 'exit-code'.
Jun 14 17:29:48 systemd[1]: Failed to start DBUS on-demand loader of sched-ext schedulers.
```
It worked fine before I made `/etc` immutable, as it would create an empty scx_loader.toml file inside the `/etc` directory.
I decided to stick with the path `/etc/scx_loader.toml`, which is why this PR includes the corresponding changes.
