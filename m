From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] switch-to-configuration-ng: fix systemd reexec/reload
Date: Thu, 08 Jan 2026 13:41:24 +0000
Message-ID: <476759.c3723933456@nixpkgs.nixlore.dev>
In-Reply-To: <476759@nixpkgs.nixlore.dev>
References: <476759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476759#issuecomment-3723933456
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jmbaur I think it fixes the issues yeah, at least I haven't had activation fail ever since. I'm not seeing the logs I expected tho:

```
Jan 08 04:35:57 hera nixos-upgrade-start[216360]: [src/main.rs:1712:5] &systemd_is_reloading.borrow() = false
Jan 08 04:35:57 hera systemd[1]: Reload requested from client PID 216360 ('.switch-to-conf') (unit nixos-rebuild-switch-to-configuration.service)...
Jan 08 04:35:57 hera systemd[1]: Reloading...
Jan 08 04:35:57 hera systemd-fstab-generator[217093]: '//192.168.1.4/video' is not a device path, ignoring x-systemd.device-timeout= option.
Jan 08 04:36:07 hera systemd-fstab-generator[217093]: '192.168.1.4:/volume1/hera' is not a device path, ignoring x-systemd.device-timeout= option.
Jan 08 04:36:17 hera systemd[1]: Reloading finished in 20608 ms.
Jan 08 04:36:17 hera nixos[216360]: waiting for systemd reload to finish
Jan 08 04:36:17 hera nixos-upgrade-start[216360]: [src/main.rs:1173:17] &signal.active = true
Jan 08 04:36:17 hera nixos-upgrade-start[216360]: [src/main.rs:1173:17] &signal.active = false
Jan 08 04:36:17 hera nixos-upgrade-start[216360]: [src/main.rs:1722:5] "systemd has reloaded" = "systemd has reloaded"
Jan 08 04:36:17 hera nixos-upgrade-start[216360]: restarting sysinit-reactivation.target
Jan 08 04:36:17 hera systemd[1]: Stopped target Reactivate sysinit units.
Jan 08 04:36:17 hera systemd[1]: Stopping Reactivate sysinit units...
Jan 08 04:36:17 hera nixos[216360]: waiting for submitted jobs to finish, still have 1 job(s)
Jan 08 04:36:17 hera systemd[1]: Reached target Reactivate sysinit units.
```

I'd expect `&signal.active = true` to come much earlier. I even changed the logging to `dbg!` because I though `log::debug!` might be buffering the output, but got the same thing.

---

> I think it would be wise for us to employ the systemd default timeout for daemon reload/reexec ([which is twice that of the normal timeout](https://github.com/systemd/systemd/blob/5366dbdbd44ba4dc0c914dd4daa1a5297e0b2bde/src/basic/constants.h#L18)) here as well, to prevent the issue of a reload/reexec never finishing and us ending up looping forever. Does it sound cool if I include that here?

Yeah that seems like a good idea, please include it here.
