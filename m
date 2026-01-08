From: "eightballocto" <eightballocto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/ensure-printers: service fails during boot when host machine relies on wireless connectivity
Date: Thu, 08 Jan 2026 19:28:30 +0000
Message-ID: <478174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/478174
X-GitHub-Login: eightballocto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

Related to [#78535](https://github.com/NixOS/nixpkgs/issues/78535).

During boot, `ensure-printers` will fail if there is a declared printer using IPP, particularly if the host machine uses wireless to connect to the local network, or if the IPP printer is down (i.e. off, unplugged, etc). This does **not** occur for printers using other protocols like JetDirect or LPD (Bonjour/Avahi uncertain). 

I'm running an extremely bare-bones setup so it's difficult to extract much information beyond observations on my end.

### Steps to reproduce

There are two possible ways to observe this failure.

### Method 1: Host is wirelessly connected to network
(Note: in the observed case, `wpa-supplicant` was used.)
1. Boot the host machine
2. Wait for `systemd-boot` to do its thing
3. Failure of `ensure-printers` can usually be observed unless the `quiet` parameter is being used for boot.
    I. In which case, log in and check with `systemctl status ensure-printers` and you will see something like "Host is down" for the failure reason.

### Method 2: Printer-side network service is unavailable
Follow the steps described in **Method 1**, except the IPP printer needs to be made unavailable, usually powered off. A similar result can be observed. 

_Running_ `nixos-rebuild` _can also produce the failure, but this is arguably intended behavior._

### Expected behaviour

(Opinion) The service shouldn't be failing as described above. At worst, there should be a warning and exclusion of that device.

### Screenshots

N/A

### Relevant log output

From `systemctl status ensure-printers` after boot:

```console
× ensure-printers.service - Ensure NixOS-configured CUPS printers
     Loaded: loaded (/etc/systemd/system/ensure-printers.service; enabled; preset: ignored)
     Active: failed (Result: exit-code) since Thu 2026-01-08 13:41:12 CST; 4min 35s ago
 Invocation: 1ece19884bcb49b1b162603a632496f2
    Process: 798 ExecStart=/nix/store/adv67zdk4ypb3yhyss17m1j5szjn4bk6-unit-script-ensure-printers-start/bin/ensure-printers-start (code=exited, status=1/FAILURE)
   Main PID: 798 (code=exited, status=1/FAILURE)
         IP: 0B in, 0B out
         IO: 48K read, 0B written
   Mem peak: 3.2M
        CPU: 127ms

Jan 08 13:41:11 lotus-printserver systemd[1]: Starting Ensure NixOS-configured CUPS printers...
Jan 08 13:41:11 lotus-printserver ensure-printers-start[802]: lpadmin: Printer drivers are deprecated and will stop working in a future version of CUPS.
Jan 08 13:41:12 lotus-printserver ensure-printers-start[806]: lpadmin: Printer drivers are deprecated and will stop working in a future version of CUPS.
Jan 08 13:41:12 lotus-printserver ensure-printers-start[808]: lpadmin: Unable to connect to 192.168.50.53:631: Host is down
Jan 08 13:41:12 lotus-printserver systemd[1]: ensure-printers.service: Main process exited, code=exited, status=1/FAILURE
Jan 08 13:41:12 lotus-printserver systemd[1]: ensure-printers.service: Failed with result 'exit-code'.
Jan 08 13:41:12 lotus-printserver systemd[1]: Failed to start Ensure NixOS-configured CUPS printers.
```
### Additional context

Personally, I believe it's inappropriate to run a service that queries network hardware before a network connection is known to be established, especially on a machine that relies on a wireless connection to the network. This service should be, in some way, shape, or form, staggered until later stages (or maybe add an option for this case?)

### System metadata

- system: `"x86-64-linux"`
- host os: `Linux 6.18.3, NixOS, 25.11 (Xantusia), 25.11.20260105.3c9db02`
- multi-user?: `yes`
- version: `nix-env (Nix) 2.31.2`
- channels(root): `"nixos-25.11"`
- nixpkgs: `/nix/store/05zq22ry219543phf7q87d883kx16ry7-source`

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
GitHub: https://github.com/NixOS/nixpkgs/issues/478174
