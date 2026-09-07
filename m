From: "haku" <haku@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/snapserver: Occasional Exception: no such user "snapserver"
Date: Mon, 07 Sep 2026 12:02:24 +0000
Message-ID: <560864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/560864
X-GitHub-Login: haku
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Describe the bug

Sometimes, especially after an update when lots of services restart at the same time, snapserver will fail to start with:

```
Sep 07 08:10:30 floppy systemd[1]: Starting Snapserver...
Sep 07 08:10:31 floppy snapserver[3471880]: (Snapserver) Version 0.35.0
...
Sep 07 08:10:31 floppy snapserver[3471880]: (Snapserver) daemonizing
Sep 07 08:10:31 floppy snapserver[3471880]: (Snapserver) Exception: no such user "snapserver"
```

This error message comes from here: https://github.com/snapcast/snapcast/blob/0ac550845781b41c4643895b79c8a08fb948009f/common/daemon.cpp#L78
Where snapserver is looking up the uid/gid for the "snapserver" user as defined here: https://github.com/snapcast/snapcast/blob/4fed179e177b251c67326e7b62a25c8d8fb2d1a9/server/server_settings.hpp#L46

It is actually somewhat coincidence that this works at all, since the service runs with `DynamicUser=true` and there is never actually a user `snapserver` defined.  Only a convention in systemd that names the dynamic user after the unit name which happens to also be snapserver.

This error message has been reported before in https://github.com/NixOS/nixpkgs/issues/202875 along with PR https://github.com/NixOS/nixpkgs/pull/335426.

But maybe nss-lookup.target is not starting fast enough when the system is under load, or is not getting the info about the new dynamic user faster enough, or something like that?

Given snapserver is running as a systemd unit, does it even need `--daemon` (and `Type=forking`)?  Could `--daemon` be removed and run as `Type=exec` instead to bypass this race condition?

### Steps to reproduce

Have snapserver on low power system that has quite a few services running, and they all restart at once after an automatic upgrade.

### Expected behaviour

Snapserver starts reliably even when the system us under high load.

### Screenshots

_No response_

### Relevant log output

```console
Sep 07 08:10:31 floppy snapserver[3471880]: (Snapserver) Version 0.35.0
Sep 07 08:10:31 floppy snapserver[3471880]: (Snapserver) Stream plugin directory: '"/usr/share/snapserver/plug-ins"', sandbox directory: '"/usr/share/snapserver/sandbox"'
Sep 07 08:10:31 floppy snapserver[3471880]: (Snapserver) Adding source: alsa://?name=Main&device=hw:0,1,0&idle_threshold=10000
Sep 07 08:10:31 floppy snapserver[3471880]: (Snapserver) Adding source: alsa://?name=Sleepy&device=hw:0,1,1&idle_threshold=10000
Sep 07 08:10:31 floppy snapserver[3471880]: (Snapserver) Adding source: alsa://?name=Travel&device=hw:0,1,2&idle_threshold=10000&codec=opus
Sep 07 08:10:31 floppy snapserver[3471880]: (Snapserver) Adding source: pipewire://?name=RTP&target=rtp-in&idle_threshold=10000&auto_connect=true
Sep 07 08:10:31 floppy snapserver[3471880]: (Snapserver) daemonizing
Sep 07 08:10:31 floppy snapserver[3471880]: (Snapserver) Exception: no such user "snapserver"
Sep 07 08:10:31 floppy snapserver[3471880]: (Snapserver) Snapserver terminated.
Sep 07 08:10:31 floppy systemd[1]: snapserver.service: Control process exited, code=exited, status=1/FAILURE
Sep 07 08:10:31 floppy systemd[1]: snapserver.service: Failed with result 'exit-code'.
Sep 07 08:10:31 floppy systemd[1]: Failed to start Snapserver.
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.43, NixOS, 26.05 (Yarara), 26.05.20260906.c257840`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - channels(root): `"nixos-25.11"`
 - nixpkgs: `/nix/store/b4g939801j1k7k49qlj2z0m90cg6f4qh-source`

### Notify maintainers

@tobim 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/560864
