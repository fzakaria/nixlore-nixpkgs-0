From: "nyabinary" <nyabinary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/turn-rs: service can start before configured listen addresses are available
Date: Mon, 07 Sep 2026 20:47:29 +0000
Message-ID: <561026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/561026
X-GitHub-Login: nyabinary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

`services.turn-rs` can be started before the network is online. When
`server.interfaces.*.listen` is configured with a concrete address that is
assigned during network configuration (for example an IPv4 address obtained
through DHCP), `turn-rs` fails during boot with:

```bash     
Error: Cannot assign requested address (os error 99) 
```

Restarting `turn-rs.service` after the interface/address has been configured
succeeds.

### Steps to reproduce

1. Configure NixOS to use ``systemd-networkd``, with the server's IPv4 address assigned through DHCP.
2. Enable services.turn-rs and configure it to bind directly to that IPv4 address.
3. Rebuild the system and reboot.
4. After boot, check ``turn-rs.service``.
5. The service fails with ``Cannot assign requested address (os error 99)``.
6. Wait until networking has finished configuring the interface, then manually restart ``turn-rs.service``.
7. The service starts successfully without any configuration changes.

### Expected behaviour

`turn-rs.service` should start successfully during boot when configured with a valid local address that is provided by the configured networking stack.

A valid `services.turn-rs` configuration should not race network address assignment and remain failed for the rest of the boot with `EADDRNOTAVAIL` (`os error 99`).

The module should ensure that services binding to network-assigned addresses are started when those addresses are available, or otherwise provide appropriate recovery/restart behavior

### Screenshots

_No response_

### Relevant log output

```console
× turn-rs.service - Turn-rs Server Daemon
     Loaded: loaded (/etc/systemd/system/turn-rs.service; enabled; preset: ignored)
     Active: failed (Result: exit-code) since Mon 2026-09-07 20:10:20 UTC; 26min ago
   Duration: 19ms
 Invocation: bcad5bdf642440089a40449339862fa6
    Process: 701 ExecStartPre=/nix/store/qdiiqpagi6gxb7vkq6glchwm58x49qdc-unit-script-turn-rs-pre-start/bin/turn-rs-pre-start (code=exited, status=0/SUCCE>
    Process: 739 ExecStart=/nix/store/ga3abh3gkldng8sdk7ksilxfb48vb4b0-turn-rs-4.1.5/bin/turn-server --config=/run/turn-rs/config.toml (code=exited, statu>
   Main PID: 739 (code=exited, status=1/FAILURE)
         IP: 0B in, 0B out
         IO: 5.7M read, 0B written
   Mem peak: 66.6M
        CPU: 54ms

Sep 07 20:10:20 nixos systemd[1]: Starting Turn-rs Server Daemon...
Sep 07 20:10:20 nixos systemd[1]: Started Turn-rs Server Daemon.
Sep 07 20:10:20 nixos turn-server[739]: Error: Cannot assign requested address (os error 99)
Sep 07 20:10:20 nixos systemd[1]: turn-rs.service: Main process exited, code=exited, status=1/FAILURE
Sep 07 20:10:20 nixos systemd[1]: turn-rs.service: Failed with result 'exit-code'.
Sep 07 20:10:20 nixos systemd[1]: turn-rs.service: Consumed 54ms CPU time over 46ms wall clock time, 66.6M memory peak, 5.7M read from disk.
```

### Additional context

I think this was caused because after 25.05 ``multi-user.target`` is no longer ordered after ``network-online.target`` by default.
https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.2.3, NixOS, 26.11 (Zokor), 26.11.20260907.dc5d91f`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.35.2`
 - nixpkgs: `/nix/store/10yxbp5nmxrsyrx5wk5vpy6wyd4qjd16-source`


### Notify maintainers


@Bot-wxt1221 @NetaliDev 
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
GitHub: https://github.com/NixOS/nixpkgs/issues/561026
