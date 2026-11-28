From: "fxzzi" <fxzzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ananicy: remove mkForce requirement in config and cgroup management issue
Date: Sat, 28 Nov 2026 01:15:13 +0000
Message-ID: <586732.c7231532621@nixpkgs.nixlore.dev>
In-Reply-To: <586732@nixpkgs.nixlore.dev>
References: <586732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586732#issuecomment-7231532621
X-GitHub-Login: fxzzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not too sure about the `cgroup_realtime_workaround` option as a whole. CachyOS seems to have disabled this option by default due to issues: https://github.com/CachyOS/ananicy-rules/blob/a781d2c5d962c375ba189dec49f6e6633eaebc5a/ananicy.conf#L26

I've also disabled it on my system because it makes systemd lose track of my mpd process (see that tasks: 0 even though there is a process running)

```
❯ systemctl status --user mpd
● mpd.service - Music Player Daemon
     Loaded: loaded (/home/faaris/.config/systemd/user/mpd.service; enabled; preset: ignored)
     Active: active (running) since Sat 2026-11-28 01:08:26 GMT; 3min 41s ago
 Invocation: efaf1f1b28444bebb0457319015e35e6
   Main PID: 15385 (mpd)
      Tasks: 0 (limit: 37986)
     Memory: 25.4M (peak: 32.3M)
        CPU: 345ms
     CGroup: /user.slice/user-1000.slice/user@1000.service/app.slice/mpd.service
             ‣ 15385 /nix/store/v79d1nkf8yl9kimp648z7n60ssgjq4af-mpd-0.24.20/bin/mpd --systemd

Nov 28 01:08:26 kappa systemd[1543]: Started Music Player Daemon.
```

It was also causing problems when I had a rule setting Hyprland to SCHED_RR. it was causing `loginctl lock-session` to not do anything when ran through a keybind, and also made me unable to switch to any TTY whilst it was running.
