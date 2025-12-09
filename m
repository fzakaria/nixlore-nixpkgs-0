From: "Dietr1ch" <Dietr1ch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: dnscrypt-proxy: Add `-check` test before building module
Date: Tue, 09 Dec 2025 18:57:45 +0000
Message-ID: <469372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/469372
X-GitHub-Login: Dietr1ch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

It's possible to build the `service.dnsproxy` in a way that it won't pass the binary's own check, which will result in broken DNS.

### Steps to reproduce

Update nixpkgs, rebuild system, reboot.

I guess my setup is particularly vulnerable to the DNS breaking as I forbid the local network's DNS and only allow requests to my local `AdGuardHome` -> `dnscrypt-proxy` chain.

### Expected behaviour

Building the new system should fail with a broken dnscrypt test

### Screenshots

_No response_

### Relevant log output

Systemd unit,

```console
× dnscrypt-proxy.service - DNSCrypt-proxy client
     Loaded: loaded (/etc/systemd/system/dnscrypt-proxy.service; enabled; preset: ignored)
     Active: failed (Result: exit-code) since Tue 2025-12-09 10:44:14 PST; 14min ago
   Duration: 61ms
 Invocation: 5aebee1dc5e64771afbbcd7875f417b2
    Process: 1633 ExecStart=/nix/store/0c66zm-dnscrypt-proxy-2.1.14/bin/dnscrypt-proxy -config /nix/store/w3klj3-dnscrypt-proxy.toml (code=exited, status=255/EXCEPTION)
   Main PID: 1633 (code=exited, status=255/EXCEPTION)
         IP: 0B in, 0B out
         IO: 0B read, 0B written
   Mem peak: 9.4M
        CPU: 43ms

Dec 09 10:44:14 systemd[1]: dnscrypt-proxy.service: Scheduled restart job, restart counter is at 5.
Dec 09 10:44:14 systemd[1]: dnscrypt-proxy.service: Start request repeated too quickly.
Dec 09 10:44:14 systemd[1]: dnscrypt-proxy.service: Failed with result 'exit-code'.
Dec 09 10:44:14 systemd[1]: Failed to start DNSCrypt-proxy client.
```

Config check (ran manually)

```fish
sudo /nix/store/0c66zm-dnscrypt-proxy-2.1.14/bin/dnscrypt-proxy -check -config /nix/store/w3klj3-dnscrypt-proxy.toml
```

```console
[2025-12-09 10:59:43] [NOTICE] Using default Weighted Power of Two (WP2) load balancing strategy
[2025-12-09 10:59:43] [FATAL] None of the servers listed in the server_names list were found in the configured sources.
```

### Additional context

My newly built system was failing to resolve names, which I debugged to be `dnscrypt-proxy.service`'s fault.

I noticed that this test fails,

```fish
dnscrypt -check -config /nix/store/AAAAAAAA-dnscrypt-proxy.toml
```

And its kind of disappointing that it isn't tested while building the system.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.0, NixOS, 26.05 (Yarara), 26.05.20251208.addf7cf`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2+1`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/98mad1s6hrryyflb6qf6hd4xyb8r7cy4-source`

### Notify maintainers

-@atemu
- @waynr 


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
GitHub: https://github.com/NixOS/nixpkgs/issues/469372
