From: "IntangibleW" <IntangibleW@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: fwupd: Network failed due to incorrect Gio.NetworkMonitor implementation
Date: Sun, 26 Oct 2025 17:08:24 +0000
Message-ID: <455936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/455936
X-GitHub-Login: IntangibleW
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

I use KDE plasma desktop and have proxy environment variable.
"fwupdmgr refresh" will report error: "Failed to download metadata for lvfs: network is unreachable: host is unreachable"

Further information can be observed in [this NixOS Discourse post](https://discourse.nixos.org/t/fwupd-failed-to-get-updates/71352).

### Steps to reproduce

Use `fwupdmgr` to excute commands like "refresh" "get-updates" that requires network.
It should report error above.

### Expected behaviour

No network issue.

### Screenshots

_No response_

### Relevant log output

```console
# fwupdmgr refresh -v --force
(fwupdmgr:3463): GLib-GIO-DEBUG: 15:25:10.745: _g_io_module_get_default: Found default implementation dummy (GDummyProxyResolver) for ‘gio-proxy-resolver’
(fwupdmgr:3463): Fwupd-DEBUG: 15:25:10.997: Emitting ::status-changed() [idle]
Updating lvfs
Fwupd-INFO: 15:25:11.000: downloading https://cdn.fwupd.org/downloads/firmware.xml.zst.jcat
(fwupdmgr:3463): GLib-GIO-DEBUG: 15:25:11.000: Failed to initialize portal (GNetworkMonitorPortal) for gio-network-monitor: Not using portals
(fwupdmgr:3463): GLib-GIO-DEBUG: 15:25:11.000: _g_io_module_get_default: Found default implementation networkmanager (GNetworkMonitorNM) for ‘gio-network-monitor’
(fwupdmgr:3463): Fwupd-DEBUG: 15:25:11.012: Emitting ::status-changed() [downloading]
Downloading...              [          |                            ]Fwupd-INFO: 15:25:11.394: download progress: 17%
Downloading...              [******                                 ]Fwupd-INFO: 15:25:11.394: download progress: 54%
Downloading...              [*********************                  ]Fwupd-INFO: 15:25:11.396: download progress: 72%
Downloading...              [****************************           ]Fwupd-INFO: 15:25:11.398: download progress: 90%
Downloading...              [***********************************    ]Fwupd-INFO: 15:25:11.399: download progress: 100%
Downloading...              [***************************************](fwupdmgr:3463): Fwupd-DEBUG: 15:25:11.399: Emitting ::status-changed() [idle]
Fwupd-INFO: 15:25:11.399: status-code was 200
Fwupd-INFO: 15:25:11.399: changing metadata URI from https://cdn.fwupd.org/downloads/firmware.xml.zst to https://cdn.fwupd.org/downloads/firmware-08350-stable.xml.zst
Fwupd-INFO: 15:25:11.400: downloading https://localhost:27500/firmware-08350-stable.xml.zst?sha256=c86e908a32947782fc46cde734743e09443338670cdedab522b0e91121506f62
(fwupdmgr:3463): Fwupd-DEBUG: 15:25:11.400: Emitting ::status-changed() [downloading]
(fwupdmgr:3463): Fwupd-DEBUG: 15:25:11.400: Emitting ::status-changed() [idle]
Fwupd-INFO: 15:25:11.400: failed to download https://localhost:27500/firmware-08350-stable.xml.zst?sha256=c86e908a32947782fc46cde734743e09443338670cdedab522b0e91121506f62: failed to download file: Failed to connect to localhost port 27500 after 0 ms: Could not connect to server, trying next URI…
Fwupd-INFO: 15:25:11.400: downloading https://cdn.fwupd.org/downloads/firmware-08350-stable.xml.zst

Failed to download metadata for lvfs: network is unreachable: host is unreachable
```

### Additional context

Can you add some patches to `fwupd` package?
For me, I prefer add `glib-networking` to this package if Gio library is unpresent.

### System metadata

```  
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.55, NixOS, 25.11 (Xantusia), 25.11.20251025.6a08e6b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - nixpkgs: `/nix/store/jd3y5kfy3ywv9lc229nz8vxqbrcyv93d-source`
```

### Notify maintainers

@r-vdp @JohnAZoidberg 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/455936
