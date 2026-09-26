From: "nicomem" <nicomem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/grist: gVisor error when using grist
Date: Sat, 26 Sep 2026 10:13:41 +0000
Message-ID: <567132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/567132
X-GitHub-Login: nicomem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

The grist service is unusable due to an exception whenever the gVisor sandbox is called.

### Steps to reproduce

```nix
services.grist = {
    enable = true;
};
```

Go to the grist URL.
In the 2nd step of the initial setup, gVisor has the following error: `Error: [Sandbox] [Sandbox] PipeFromSandbox is closed: Exception: gvisor runsc problem: ["runsc", "-root", "/tmp/runsc", "-rootless", "-network", "none", "run", "_tmp_tmp9_wved5b"]`.

If I ignore this error, the rest of the setup works fine.
However, after I create an empty document, if I try to type anything in a cell, I get the same error.

I tried:
- Setting `SYS_PTRACE` capability as per [the official docs](the https://support.getgrist.com/self-managed/#ptrace-not-available)
- Removing all the systemd sandboxing between `ProtectHome` and `PrivateMounts`, along with the `DynamicUser`

But that did not work.
After these tests, the systemd service contains the following:
```
# /etc/systemd/system/grist-core.service -> /nix/store/1x08fvkr4dh9gkq9qfb4h85m4a6wad5q-unit-grist-core.service/grist-core.service
[Unit]
After=network.target
Description=Grist Core
Wants=network.target

[Service]
Environment="APP_HOME_URL=https://grist.t.nicomem.com:9001"
Environment="GRIST_DATA_DIR=/var/lib/grist-core/docs"
Environment="GRIST_HOST=127.0.0.1"
Environment="GRIST_INST_DIR=/var/lib/grist-core"
Environment="GRIST_SANDBOX_FLAVOR=gvisor"
Environment="GRIST_USER_ROOT=/var/lib/grist-core"
Environment="GVISOR_AVAILABLE=1"
Environment="GVISOR_FLAGS=-rootless"
Environment="LOCALE_ARCHIVE=/nix/store/hvznc01w42na6hiad627833ci4dhjvnc-glibc-locales-2.42-84/lib/locale/locale-archive"
Environment="NODE_PATH=[...]"
Environment="PATH=[...]"
Environment="PORT=58979"
Environment="TYPEORM_DATABASE=/var/lib/grist-core/db.sqlite"
Environment="TYPEORM_TYPE=sqlite"
Environment="TZDIR=/nix/store/fh8svr4ds87z84iarfnxrlfpjlbmc816-tzdata-2026c/share/zoneinfo"
AmbientCapabilities=SYS_PTRACE
CapabilityBoundingSet=SYS_PTRACE
Delegate=yes
ExecStart=/nix/store/v6wsd9nyglmwh32yn7w8z11dq9cksg4m-nodejs-24.20.0/bin/node /nix/store/df3zr73q1wxpnk4l4yq3bzydd2csk5rl-grist-core-1.7.19/grist-core/_build/stubs/app/server/server.js
Restart=always
StateDirectory=grist-core
WorkingDirectory=/var/lib/grist-core

[Install]
WantedBy=multi-user.target
```

### Expected behaviour

No gVisor exception when using grist

### Screenshots

_No response_

### Relevant log output

```console
journalctl grist logs:

2026-09-26 09:20:56.274 - error: ActiveDoc ActiveDoc background initialization failed Error: ActiveDoc initialization failed: Error: [Sandbox] PipeToSandbox is closed: Exception: gvisor runsc problem: ["runsc", "-root", "/tmp/runsc", "-rootless", "-network", "none", "run", "_tmp_tmpt_qnz2h8"]
     at ActiveDoc._finishInitialization (/nix/store/df3zr73q1wxpnk4l4yq3bzydd2csk5rl-grist-core-1.7.19/grist-core/_build/app/server/lib/ActiveDoc.js:2623:23) org=docs, email=you@example.com, userId=5, altSessionId=uaYt25TtPBgyuGq6eTTRYo, age=0, clientId=e46279dfcca0fefc, counter=25, access=owners, docId=1JRkE5szEN9FRsxyyeEBac
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.52, NixOS, 26.11 (Zokor), 26.11.20260926.36bebc5`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - nixpkgs: `/nix/store/jghbyrlclxakfi2y41lsphqlzbp95qsd-source`

### Notify maintainers

@sinavir 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/567132
