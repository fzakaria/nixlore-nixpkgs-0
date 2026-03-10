From: "SkyllarRisen" <SkyllarRisen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/podman: Rootless podman containers take upwards of a minute to start/restart when using quadlets
Date: Tue, 10 Mar 2026 12:05:53 +0000
Message-ID: <498524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/498524
X-GitHub-Login: SkyllarRisen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

When using quadlets, my containers take more than a minute to start/restart. This didnt happen for containers created with podman run. After some debugging i figured out this is due to the quadlet generator adding 
```
Wants=podman-user-wait-network-online.service
After=podman-user-wait-network-online.service
```
to the generated systemd service. However, this service was timing out.

```
Mär 10 12:21:52 sysbox bash[3236]: inactive
Mär 10 12:21:52 sysbox bash[3238]: inactive
Mär 10 12:21:53 sysbox bash[3240]: inactive
Mär 10 12:21:53 sysbox bash[3242]: inactive
Mär 10 12:21:55 sysbox bash[3250]: inactive
Mär 10 12:21:56 sysbox systemd[751]: podman-user-wait-network-online.service: start operation timed out. Terminating.
Mär 10 12:21:56 sysbox systemd[751]: podman-user-wait-network-online.service: Main process exited, code=killed, status=15/TERM
Mär 10 12:21:56 sysbox systemd[751]: podman-user-wait-network-online.service: Failed with result 'timeout'.
Mär 10 12:21:56 sysbox systemd[751]: Failed to start Wait for system level network-online.target as user..
Mär 10 12:21:56 sysbox systemd[751]: podman-user-wait-network-online.service: Consumed 2.684s CPU time, 2.2M memory peak.
```


After some debugging this seems to be because the network-online.target isnt starting.
It appears that after this [pull request](https://github.com/NixOS/nixpkgs/pull/258680) was merged, no service actually pulls in network-online.target, so it is never started.
Manually starting it fixes the issue until next reboot.

My current workaround is adding a oneshot service like this:
```
systemd.services."wait-for-network-marker" = {
    description = "Dummy service to pull in network-online.target";
    wantedBy = [ "default.target" ];
    wants = [ "network-online.target" ];
    serviceConfig.Type = "oneshot";
    script = "true";
};
```

### Steps to reproduce

1. Add a container using quadlets
2. podman restart CONTAINER_NAME
3. watch podman ps
Optional: 
4. systemctl --user status podman-user-wait-network-online
5. sudo systemctl status network-online.target

### Expected behaviour

Restarting containers created with quadlets should be as fast as restarting containers created with podman run.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

$ nix-shell -p nix-info --run "nix-info -m"
this path will be fetched (0.02 MiB download, 0.06 MiB unpacked):
  /nix/store/43dbh9z6v997g6njz4yqmcrj26zic9ds-stdenv-linux
copying path '/nix/store/43dbh9z6v997g6njz4yqmcrj26zic9ds-stdenv-linux' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.75, NixOS, 25.11 (Xantusia), 25.11.20260306.71caefc`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - channels(root): `"nixos-25.05"`
 - nixpkgs: `/nix/store/arylzmnn080w2i8hi0x45pgkd3mmp53r-source`


### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/498524
