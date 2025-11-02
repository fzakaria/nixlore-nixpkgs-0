From: "Life-Not-Found" <Life-Not-Found@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/jellyseerr: fails to start if configDir is changed
Date: Sun, 02 Nov 2025 09:16:46 +0000
Message-ID: <457739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/457739
X-GitHub-Login: Life-Not-Found
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

Jellyseer.service fails to start if services.jellyseerr.configDir is set to anything but "/var/lib/jellyseerr/config".

```
services.jellyseerr = {
      enable = true;
      openFirewall = true;
      configDir = "/data/jellyseerr/config";
};
```

### Steps to reproduce

1. Set services.jellyseerr.configDir = "/data/jellyseerr/config";
2. Rebuild system
3. systemctl status jellyseerr.service

### Expected behaviour

jellyseerr.service starts with configured configDir

### Screenshots

_No response_

### Relevant log output

```console
× jellyseerr.service - Jellyseerr, a requests manager for Jellyfin
     Loaded: loaded (/etc/systemd/system/jellyseerr.service; enabled; preset: ignored)
     Active: failed (Result: exit-code) since Sun 2025-11-02 17:09:04 AWST; 43s ago
   Duration: 40ms
 Invocation: 2c70dec562a24e7aa66412de81418e00
    Process: 33636 ExecStart=/nix/store/3725jkk91mbhcj0ak6x5m63kg4hlf7n4-jellyseerr-2.7.3/bin/jellyseerr (code=exited, status=1/FAILURE)
   Main PID: 33636 (code=exited, status=1/FAILURE)
         IP: 0B in, 0B out
         IO: 0B read, 0B written
   Mem peak: 17.8M
        CPU: 59ms

Nov 02 17:09:04 GLaDOS systemd[1]: jellyseerr.service: Scheduled restart job, restart counter is at 5.
Nov 02 17:09:04 GLaDOS systemd[1]: jellyseerr.service: Start request repeated too quickly.
Nov 02 17:09:04 GLaDOS systemd[1]: jellyseerr.service: Failed with result 'exit-code'.
Nov 02 17:09:04 GLaDOS systemd[1]: Failed to start Jellyseerr, a requests manager for Jellyfin.
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.17.5, NixOS, 25.11 (Xantusia), 25.11.20251031.2fb006b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - nixpkgs: `/nix/store/xjjq52iwslhz6lbc621a31v0nfdhr5ks-source`

### Notify maintainers


@camillemndn 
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
GitHub: https://github.com/NixOS/nixpkgs/issues/457739
