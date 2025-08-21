From: "mikedlr" <mikedlr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: systemd/firefox: NixOS is bad at handling various memory overload situations; should be fixed in firefox, systemd and maybe other browsers; upstream bugs apply.
Date: Thu, 21 Aug 2025 14:31:54 +0000
Message-ID: <435587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/435587
X-GitHub-Login: mikedlr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

Sometimes the system locks up completely. Sometimes it locks up until the kernel oomkiller kills the process. If firefox is run in a memory limited container then, rather than just kill some tabs 

Underlying this is that Firefox does not currently understand the cgroups structure that Firefox relys on and on the other side, systemd does not understand the old prioritization configuration (/proc/self/oom_score_adj) that Firefox does know how to configure. 

### Steps to reproduce

0) install a reasonably default NixOS including systemd, firefox and some other memory hog application of your choice
1) start an IDE or other big app such as VSCodium
2) start Firefox 
3) over the course of an hour or two keep loading new tabs until Firefox noticeably slows down
4) start a batch process which rapidly uses large amounts of memory (nix-env -qa might be good as can be nixos-rebuild depending on config)

Results (any one of below)
1) batch process gets killed by one of the oomkillers
2) Firefox locks up and requires tabs to be killed to enable 
3) system locks up for a longish period until oomkiller kills some of the problem processes
4) system locks up for an indefinite period (up to at least 20hours) 

### Expected behaviour

system should gracefully handle out of memory situation, killing well chosen processes if needed

### Screenshots

_No response_

### Relevant log output

```console
Aug 20 13:44:01 kinga kernel: [1055041]     0 1055041  1280029  1262242  1262089      153         0 10272768        0           200 nix-env
Aug 20 13:44:01 kinga kernel: [1055128]  1000 1055128   628194     4225     3950      185        90   618496        0           100 Isolated Servic
Aug 20 13:44:01 kinga kernel: [1055244]  1000 1055244     6269     3479     3281      198         0    90112        0             0 atop
Aug 20 13:44:01 kinga kernel: oom-kill:constraint=CONSTRAINT_NONE,nodemask=(null),cpuset=systemd-oomd.service,mems_allowed=0,global_oom,task_memcg=/user.slice/user-1000.slice/user@1000.service/app.slice/app-org.gnome.Terminal.slice/vte-s>
Aug 20 13:44:01 kinga kernel: Out of memory: Killed process 1055041 (nix-env) total-vm:5120116kB, anon-rss:5048356kB, file-rss:612kB, shmem-rss:0kB, UID:0 pgtables:10032kB oom_score_adj:200
Aug 20 13:44:01 kinga kernel: oom_reaper: reaped process 1055041 (nix-env), now anon-rss:0kB, file-rss:612kB, shmem-rss:0kB
Aug 20 13:42:44 kinga systemd[1]: NetworkManager-dispatcher.service: start operation timed out. Terminating.
Aug 20 13:44:01 kinga systemd-journald[749]: Under memory pressure, flushing caches.
Aug 20 13:42:54 kinga systemd[1]: NetworkManager-dispatcher.service: Failed with result 'timeout'.
Aug 20 13:43:02 kinga systemd[1]: Failed to start Network Manager Script Dispatcher Service.
Aug 20 13:43:04 kinga systemd[1]: NetworkManager-dispatcher.service: Consumed 52.725s CPU time, 4.9M memory peak, 104.6M read from disk.
Aug 20 13:44:00 kinga systemd[1]: user@1000.service: A process of this unit has been killed by the OOM killer.
Aug 20 13:44:00 kinga systemd[1867]: vte-spawn-7403c86c-1657-4191-8a61-4bfb75a6d91e.scope: A process of this unit has been killed by the OOM killer.
Aug 20 13:44:00 kinga systemd[1867]: vte-spawn-7403c86c-1657-4191-8a61-4bfb75a6d91e.scope: Failed to kill control group /user.slice/user-1000.slice/user@1000.service/app.slice/app-org.gnome.Terminal.slice/vte-spawn-7403c86c-1657-4191-8a6>
Aug 20 13:44:00 kinga systemd[1867]: vte-spawn-7403c86c-1657-4191-8a61-4bfb75a6d91e.scope: Killing process 20293 (bash) with signal SIGKILL.
Aug 20 13:44:00 kinga systemd[1867]: vte-spawn-7403c86c-1657-4191-8a61-4bfb75a6d91e.scope: Killing process 21865 (sudo) with signal SIGKILL.
Aug 20 13:44:00 kinga systemd[1867]: vte-spawn-7403c86c-1657-4191-8a61-4bfb75a6d91e.scope: Killing process 21874 (sudo) with signal SIGKILL.
Aug 20 13:44:00 kinga systemd[1867]: vte-spawn-7403c86c-1657-4191-8a61-4bfb75a6d91e.scope: Killing process 21875 (bash) with signal SIGKILL.
Aug 20 13:44:00 kinga systemd[1867]: vte-spawn-7403c86c-1657-4191-8a61-4bfb75a6d91e.scope: Killing process 114554 (emacs) with signal SIGKILL.
Aug 20 13:44:00 kinga systemd[1867]: vte-spawn-7403c86c-1657-4191-8a61-4bfb75a6d91e.scope: Killing process 114562 (dbus-launch) with signal SIGKILL.
Aug 20 13:44:00 kinga systemd[1867]: vte-spawn-7403c86c-1657-4191-8a61-4bfb75a6d91e.scope: Killing process 114563 (dbus-daemon) with signal SIGKILL.
Aug 20 13:44:00 kinga systemd[1867]: vte-spawn-7403c86c-1657-4191-8a61-4bfb75a6d91e.scope: Killing process 158858 (.xdg-desktop-po) with signal SIGKILL.
Aug 20 13:44:00 kinga systemd[1867]: vte-spawn-7403c86c-1657-4191-8a61-4bfb75a6d91e.scope: Killing process 158865 (.xdg-permission) with signal SIGKILL.
Aug 20 13:44:00 kinga systemd[1867]: vte-spawn-7403c86c-1657-4191-8a61-4bfb75a6d91e.scope: Killing process 158871 (.xdg-document-p) with signal SIGKILL.
Aug 20 13:44:00 kinga systemd[1867]: vte-spawn-7403c86c-1657-4191-8a61-4bfb75a6d91e.scope: Killing process 158878 (fusermount3) with signal SIGKILL.
Aug 20 13:44:00 kinga systemd[1867]: vte-spawn-7403c86c-1657-4191-8a61-4bfb75a6d91e.scope: Killing process 158883 (.xdg-desktop-po) with signal SIGKILL.
Aug 20 13:44:00 kinga systemd[1867]: vte-spawn-7403c86c-1657-4191-8a61-4bfb75a6d91e.scope: Killing process 158888 (.gvfsd-wrapped) with signal SIGKILL.
Aug 20 13:44:00 kinga systemd[1867]: vte-spawn-7403c86c-1657-4191-8a61-4bfb75a6d91e.scope: Killing process 158894 (.gvfsd-fuse-wra) with signal SIGKILL.
Aug 20 13:44:00 kinga systemd[1867]: vte-spawn-7403c86c-1657-4191-8a61-4bfb75a6d91e.scope: Killing process 158909 (.xdg-desktop-po) with signal SIGKILL.
Aug 20 13:44:00 kinga systemd[1867]: vte-spawn-7403c86c-1657-4191-8a61-4bfb75a6d91e.scope: Killing process 1055041 (nix-env) with signal SIGKILL.
Aug 20 13:44:00 kinga systemd[1867]: vte-spawn-7403c86c-1657-4191-8a61-4bfb75a6d91e.scope: Failed to kill control group /user.slice/user-1000.slice/user@1000.service/app.slice/app-org.gnome.Terminal.slice/vte-spawn-7403c86c-1657-4191-8a6>
Aug 20 13:44:00 kinga systemd[1867]: vte-spawn-7403c86c-1657-4191-8a61-4bfb75a6d91e.scope: Failed with result 'oom-kill'.
Aug 20 13:44:00 kinga systemd[1867]: vte-spawn-7403c86c-1657-4191-8a61-4bfb75a6d91e.scope: Consumed 20min 19.536s CPU time, 4.9G memory peak.
```

### Additional context

Specific valuable better behavior would be
* target background Firefox tabs which don't majorly impact user experience

The final fix probably involves both configuring systemd so that Firefox it is able to manage it's own cgroups and to get a fix for Firefox so that it applies the correct rules to those cgroups. 

A key part of this bug is that the current version of Firefox is not yet fully aware of how to interoperate with the current version of systemd-oomd. 

There are bugs open in upstream
* [systemd feature request to work with firefox](https://github.com/systemd/systemd/issues/38670) - note multiple linked other bugs including my own generated on NixOS
* [Firefox feature request to work better with systemd](https://bugzilla.mozilla.org/show_bug.cgi?id=1984223)

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.41, NixOS, 25.11 (Xantusia), 25.11pre844474.fbcf476f790d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - channels(root): `"home-manager, nixos"`
 - nixpkgs: `/nix/store/vplppc314kw26jgf4abhxns52j4j2dxf-nixos/nixos`

### Notify maintainers

@flokli 
@kloenk
@lovesegfault 
@mweinelt
---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/435587
