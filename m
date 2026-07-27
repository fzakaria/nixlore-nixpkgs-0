From: "Reputable2772" <Reputable2772@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: tmux: systemd user daemon enters 100% CPU infinite loop when opening multiple panes over headless SSH
Date: Mon, 27 Jul 2026 13:28:49 +0000
Message-ID: <546302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/546302
X-GitHub-Login: Reputable2772
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

Compiling tmux with `withSystemd = true`, causes systemd to pin a CPU core on a remote headless ssh server at 100% usage.

Recompiling with `withSystemd = false` doesn't cause this issue.

### Steps to reproduce

1. SSH into an Oracle ARM Amphere A1 VM (4OCPU, 16GB)
2. Open a new tmux session with `tmux -u new`
3. In the first pane, open `top` or `btm` for monitoring the CPU.
4. Open a second pane using `Ctrl+B, C`.
5. Watch the CPU spike up to 100% on any one core.

### Expected behaviour

CPU spike should not occur when second tmux pane is created.

### Screenshots

_No response_

### Relevant log output

```console
On running systemd user daemon with `systemd.user.settings.Manager.LogLevel = "debug"` (with help of HM), these are the logs obtained. These logs are infinitely repeated.

systemd[748]: Modification times have changed, need to update cache.                                                                                  
systemd[748]: session-5.scope: Failed to load configuration: No such file or directory                                                                
systemd[748]: Sent message type=signal sender=n/a destination=n/a path=/org/freedesktop/systemd1/unit/session_2d5_2escope interface=org.freedesktop.  
  DBus.Properties member=PropertiesChanged cookie=466463 reply_cookie=0 signature=sa{sv}as error-name=n/a error-message=n/a                                                             
systemd[748]: Modification times have changed, need to update cache.                                                                                  
systemd[748]: session-5.scope: Failed to load configuration: No such file or directory                                                                
systemd[748]: Modification times have changed, need to update cache.                                                                                  
systemd[748]: session-5.scope: Failed to load configuration: No such file or directory
```

### Additional context

`systemctl` and other tools are not able to communicate with the user systemd daemon when the CPU core is pinned.

The issue is not reproducible after restarting `user@ID.service`. (Applicable for that single boot only, issue is back to normal at next boot) 

### System metadata

 - system: `"aarch64-linux"`
 - host os: `Linux 6.18.39, NixOS, 26.11 (Zokor), 26.11.20260723.e2587ca`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.95.2
System type: aarch64-linux
Additional system types: 
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/selfhosted/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/selfhosted/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/selfhosted/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/selfhosted/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/4k46d9dgjxjn8db8286g3vxir98ng44z-lix-2.95.2/share`
 - channels(root): `"nixos-25.11"`
 - nixpkgs: `/nix/store/llgwlxshmy0ifvxh7f8wq53vk5x7vd13-source`


tmux version: tmux 3.7b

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
GitHub: https://github.com/NixOS/nixpkgs/issues/546302
