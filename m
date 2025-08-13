From: "schuelermine" <schuelermine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/gamemode: gamemode cannot set ioprio or something
Date: Wed, 13 Aug 2025 23:25:12 +0000
Message-ID: <433514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/433514
X-GitHub-Login: schuelermine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

The gamemode daemon is unable to set some settings.

### Steps to reproduce

Enable gamemode with `programs.gamemode.enable = true;`

### Expected behaviour

not that

### Screenshots

_No response_

### Relevant log output

```console
Aug 14 00:41:31 postsupernova pkexec[5328]: anselmschueler: Error executing command as another user: Not authorized [USER=root] [TTY=unknown] [CWD=/home/anselmschueler] [COMMAND=/nix/store/hzymfyl9kgvblqxf5fzh18hwvcwh4gak-gamemode-1.8.2/libexec/procsysctl split_lock_mitigate 1]
Aug 14 00:41:31 postsupernova gamemoded[5328]: Error executing command as another user: Not authorized
Aug 14 00:41:31 postsupernova gamemoded[5328]: This incident has been reported.
Aug 14 00:41:31 postsupernova gamemoded[2519]: ERROR: External process failed with exit code 127
Aug 14 00:41:31 postsupernova gamemoded[2519]: ERROR: Output was:
Aug 14 00:41:31 postsupernova gamemoded[2519]: ERROR: Failed to update split_lock_mitigate
Aug 14 00:41:31 postsupernova gamemoded[2519]: ERROR: Could not inspect tasks for client [4444]! Skipping ioprio optimisation.
Aug 14 00:41:31 postsupernova gamemoded[2519]: ERROR: Unable to find executable for PID 4444: No such file or directory
Aug 14 00:41:47 postsupernova pkexec[5440]: anselmschueler: Error executing command as another user: Not authorized [USER=root] [TTY=unknown] [CWD=/home/anselmschueler] [COMMAND=/nix/store/hzymfyl9kgvblqxf5fzh18hwvcwh4gak-gamemode-1.8.2/libexec/cpugovctl set performance]
Aug 14 00:41:47 postsupernova gamemoded[5440]: Error executing command as another user: Not authorized
Aug 14 00:41:47 postsupernova gamemoded[5440]: This incident has been reported.
Aug 14 00:41:47 postsupernova gamemoded[2519]: ERROR: External process failed with exit code 127
Aug 14 00:41:47 postsupernova gamemoded[2519]: ERROR: Output was:
Aug 14 00:41:47 postsupernova gamemoded[2519]: ERROR: Failed to update cpu governor policy
Aug 14 00:41:47 postsupernova pkexec[5446]: anselmschueler: Error executing command as another user: Not authorized [USER=root] [TTY=unknown] [CWD=/home/anselmschueler] [COMMAND=/nix/store/hzymfyl9kgvblqxf5fzh18hwvcwh4gak-gamemode-1.8.2/libexec/procsysctl split_lock_mitigate 0]
Aug 14 00:41:47 postsupernova gamemoded[5446]: Error executing command as another user: Not authorized
Aug 14 00:41:47 postsupernova gamemoded[5446]: This incident has been reported.
Aug 14 00:41:47 postsupernova gamemoded[2519]: ERROR: External process failed with exit code 127
Aug 14 00:41:47 postsupernova gamemoded[2519]: ERROR: Output was:
Aug 14 00:41:47 postsupernova gamemoded[2519]: ERROR: Failed to update split_lock_mitigate
Aug 14 00:41:47 postsupernova gamemoded[2519]: ERROR: Skipping ioprio on client [5439,5439]: ioprio was (0) but we expected (4)
Aug 14 00:41:47 postsupernova pkexec[5454]: anselmschueler: Error executing command as another user: Not authorized [USER=root] [TTY=unknown] [CWD=/home/anselmschueler] [COMMAND=/nix/store/hzymfyl9kgvblqxf5fzh18hwvcwh4gak-gamemode-1.8.2/libexec/procsysctl split_lock_mitigate 1]
Aug 14 00:41:47 postsupernova gamemoded[5454]: Error executing command as another user: Not authorized
Aug 14 00:41:47 postsupernova gamemoded[5454]: This incident has been reported.
Aug 14 00:41:47 postsupernova gamemoded[2519]: ERROR: External process failed with exit code 127
Aug 14 00:41:47 postsupernova gamemoded[2519]: ERROR: Output was:
Aug 14 00:41:47 postsupernova gamemoded[2519]: ERROR: Failed to update split_lock_mitigate
Aug 14 00:41:54 postsupernova pkexec[5496]: anselmschueler: Error executing command as another user: Not authorized [USER=root] [TTY=unknown] [CWD=/home/anselmschueler] [COMMAND=/nix/store/hzymfyl9kgvblqxf5fzh18hwvcwh4gak-gamemode-1.8.2/libexec/cpugovctl set performance]
Aug 14 00:41:55 postsupernova pkexec[5501]: anselmschueler: Error executing command as another user: Not authorized [USER=root] [TTY=unknown] [CWD=/home/anselmschueler] [COMMAND=/nix/store/hzymfyl9kgvblqxf5fzh18hwvcwh4gak-gamemode-1.8.2/libexec/procsysctl split_lock_mitigate 0]
Aug 14 00:41:55 postsupernova gamemoded[5496]: Error executing command as another user: Not authorized
Aug 14 00:41:55 postsupernova gamemoded[5496]: This incident has been reported.
Aug 14 00:41:55 postsupernova gamemoded[2519]: ERROR: External process failed with exit code 127
Aug 14 00:41:55 postsupernova gamemoded[2519]: ERROR: Output was:
Aug 14 00:41:55 postsupernova gamemoded[2519]: ERROR: Failed to update cpu governor policy
Aug 14 00:41:55 postsupernova gamemoded[5501]: Error executing command as another user: Not authorized
Aug 14 00:41:55 postsupernova gamemoded[5501]: This incident has been reported.
Aug 14 00:41:55 postsupernova gamemoded[2519]: ERROR: External process failed with exit code 127
Aug 14 00:41:55 postsupernova gamemoded[2519]: ERROR: Output was:
Aug 14 00:41:55 postsupernova gamemoded[2519]: ERROR: Failed to update split_lock_mitigate
Aug 14 00:41:55 postsupernova gamemoded[2519]: ERROR: Skipping ioprio on client [5495,5495]: ioprio was (0) but we expected (4)
Aug 14 00:41:55 postsupernova gamemoded[2519]: ERROR: Skipping ioprio on client [5510,5510]: ioprio was (0) but we expected (4)
Aug 14 00:41:55 postsupernova gamemoded[2519]: ERROR: Skipping ioprio on client [5516,5516]: ioprio was (0) but we expected (4)
Aug 14 00:41:55 postsupernova gamemoded[2519]: ERROR: Addition requested for already known client 5516 [/nix/store/wlm18vp9fn2n1fprh7hcn86d146sx0xl-flatpak-1.16.1/bin/flatpak].
Aug 14 00:41:55 postsupernova gamemoded[2519]:     -- This may happen due to using exec or shell wrappers. You may want to
Aug 14 00:41:55 postsupernova gamemoded[2519]:     -- blacklist this client so GameMode can see its final name here.
Aug 14 00:41:55 postsupernova gamemoded[2519]: ERROR: Skipping ioprio on client [5517,5517]: ioprio was (0) but we expected (4)
Aug 14 00:41:55 postsupernova gamemoded[2519]: ERROR: Skipping ioprio on client [5518,5518]: ioprio was (0) but we expected (4)
Aug 14 00:41:55 postsupernova gamemoded[2519]: ERROR: Addition requested for already known client 5518 [/nix/store/lb33m49aslmvkx5l4xrkiy7m6nbh2kqf-bash-interactive-5.3p0/bin/bash].
Aug 14 00:41:55 postsupernova gamemoded[2519]: ERROR: Skipping ioprio on client [5519,5519]: ioprio was (0) but we expected (4)
Aug 14 00:41:55 postsupernova gamemoded[2519]: ERROR: Addition requested for already known client 5519 [/nix/store/lb33m49aslmvkx5l4xrkiy7m6nbh2kqf-bash-interactive-5.3p0/bin/bash].
Aug 14 00:41:55 postsupernova gamemoded[2519]: ERROR: Skipping ioprio on client [5520,5520]: ioprio was (0) but we expected (4)
Aug 14 00:41:55 postsupernova gamemoded[2519]: ERROR: Skipping ioprio on client [5521,5521]: ioprio was (0) but we expected (4)
Aug 14 00:41:55 postsupernova gamemoded[2519]: ERROR: Skipping ioprio on client [5522,5522]: ioprio was (0) but we expected (4)
Aug 14 00:41:58 postsupernova gamemoded[2519]: ERROR: Could not inspect tasks for client [5510]! Skipping ioprio optimisation.
Aug 14 00:41:58 postsupernova gamemoded[2519]: ERROR: Unable to find executable for PID 5510: No such file or directory
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.16.0, NixOS, 25.11 (Xantusia), 25.11.20250812.005433b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - channels(root): `"nixos-24.11"`
 - nixpkgs: `/nix/store/2fyl9bwhakvmp7gykgv3dhnpvwp9j8mn-source`

### Notify maintainers

@kira-bruneau 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/433514
