From: "jarppiko" <jarppiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/crowdsec-firewall-bouncer: startup at boot fails due to missing `After` systemd directive
Date: Fri, 02 Jan 2026 15:07:20 +0000
Message-ID: <476253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/476253
X-GitHub-Login: jarppiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

`crowdsec-firewall-bouncer` fails to start properly at boot since it depends on the firewall (`e.g. nftables.service`) service being active, but the Systemd unit does not define `After=nftables.service` directive.  

The relevant line in `nixos/modules/services/security/crowdsec-firewall-bouncer.nix` : 

https://github.com/NixOS/nixpkgs/blob/16c7794d0a28b5a37904d55bcca36003b9109aaa/nixos/modules/services/security/crowdsec-firewall-bouncer.nix#L313

Also, `crowdsec-firewall-bouncer` does not define `PartOf=nftables.service` that makes it to restart if `nftables.service` is restarted. I hope it is OK to bundle these two issues into one ticket. 

Naturally the fix should cover all firewall subsystems (`nftables`, `ipset`, `iptables`)

### Steps to reproduce

1. Configure a working `crowdsec` + `crowdsec-firewall-bouncer` system 
2. Reboot 
3. Run `systemctl status crowdsec-firewall-bouncer`

It is essential for the firewall service (e.g. `nftables.service`) to be active when starting `crowdsec-firewall-bouncer.service`, otherwise the startup will fail. You may have to repeat this few times since the unit starting order is not defined at the moment. In some systems, the firewall service may start before `crowdsec-firewall-bouncer.service` by coincidence, but that is not guaranteed.    

### Expected behaviour

crowdsec-firewall-bouncer.service should start successfully at boot time (and be restarted if a firewall service is being restarted)

### Screenshots

_No response_

### Relevant log output

#### Current behavior at boot

`journalctl -u crowdsec-firewall-bouncer.service`

```
-- Boot a3af20d364b14f6d881d46e9c37f58f3 --
Jan 01 16:47:38 tupajumi systemd[1]: Starting CrowdSec Firewall Bouncer...
Jan 01 16:47:39 tupajumi cs-firewall-bouncer[1665]: time="2026-01-01T16:47:39+02:00" level=info msg="Starting crowdsec-firewall-bouncer v0.0.34"
Jan 01 16:47:39 tupajumi cs-firewall-bouncer[1665]: time="2026-01-01T16:47:39+02:00" level=info msg="backend type: nftables"
Jan 01 16:47:39 tupajumi cs-firewall-bouncer[1665]: time="2026-01-01T16:47:39+02:00" level=info msg="IPV6 is disabled"
Jan 01 16:47:39 tupajumi cs-firewall-bouncer[1665]: time="2026-01-01T16:47:39+02:00" level=fatal msg="nftables: could not find table 'filter'"
Jan 01 16:47:39 tupajumi systemd[1]: crowdsec-firewall-bouncer.service: Control process exited, code=exited, status=1/FAILURE
Jan 01 16:47:39 tupajumi systemd[1]: crowdsec-firewall-bouncer.service: Failed with result 'exit-code'.
Jan 01 16:47:39 tupajumi systemd[1]: Failed to start CrowdSec Firewall Bouncer.
Jan 01 16:47:39 tupajumi systemd[1]: crowdsec-firewall-bouncer.service: Consumed 192ms CPU time, 21.6M memory peak, 22.7M read from disk.
```

#### After manual `systemctl restart crowdsec-firewall-bouncer.service`

`journalctl -u crowdsec-firewall-bouncer.service`

```
Jan 01 19:20:00 tupajumi systemd[1]: Starting CrowdSec Firewall Bouncer...
Jan 01 19:20:00 tupajumi cs-firewall-bouncer[45901]: time="2026-01-01T19:20:00+02:00" level=info msg="Starting crowdsec-firewall-bouncer v0.0.34"
Jan 01 19:20:00 tupajumi cs-firewall-bouncer[45901]: time="2026-01-01T19:20:00+02:00" level=info msg="backend type: nftables"
Jan 01 19:20:00 tupajumi cs-firewall-bouncer[45901]: time="2026-01-01T19:20:00+02:00" level=info msg="IPV6 is disabled"
Jan 01 19:20:00 tupajumi cs-firewall-bouncer[45901]: time="2026-01-01T19:20:00+02:00" level=info msg="nftables initiated"
Jan 01 19:20:00 tupajumi cs-firewall-bouncer[45901]: time="2026-01-01T19:20:00+02:00" level=info msg="Using API key auth"
Jan 01 19:20:00 tupajumi cs-firewall-bouncer[45901]: time="2026-01-01T19:20:00+02:00" level=info msg="config is valid"
Jan 01 19:20:00 tupajumi cs-firewall-bouncer[45901]: time="2026-01-01T19:20:00+02:00" level=info msg="Shutting down backend"
Jan 01 19:20:00 tupajumi cs-firewall-bouncer[45901]: time="2026-01-01T19:20:00+02:00" level=info msg="flushing 'crowdsec-blocklist' set in 'filter' table"
Jan 01 19:20:00 tupajumi cs-firewall-bouncer[46166]: time="2026-01-01T19:20:00+02:00" level=info msg="Starting crowdsec-firewall-bouncer v0.0.34"
Jan 01 19:20:00 tupajumi cs-firewall-bouncer[46166]: time="2026-01-01T19:20:00+02:00" level=info msg="backend type: nftables"
Jan 01 19:20:00 tupajumi cs-firewall-bouncer[46166]: time="2026-01-01T19:20:00+02:00" level=info msg="IPV6 is disabled"
Jan 01 19:20:00 tupajumi cs-firewall-bouncer[46166]: time="2026-01-01T19:20:00+02:00" level=info msg="nftables initiated"
Jan 01 19:20:00 tupajumi cs-firewall-bouncer[46166]: time="2026-01-01T19:20:00+02:00" level=info msg="Using API key auth"
Jan 01 19:20:00 tupajumi cs-firewall-bouncer[46166]: time="2026-01-01T19:20:00+02:00" level=info msg="Processing new and deleted decisions . . ."
Jan 01 19:20:00 tupajumi systemd[1]: Started CrowdSec Firewall Bouncer.
```

#### After adding relevant Systemd service config manually

Required config for `nftables`:

```nix
systemd.services.crowdsec-firewall-bouncer = lib.mkIf config.services.crowdsec-firewall-bouncer.enable {
    partOf = [ "nftables.service" ];
    after = [ "nftables.service" ];
  };
```

`journalctl -u crowdsec-firewall-bouncer.service`

```
-- Boot 48fcd163582a458fa9c0a0439f2d14c5 --
Jan 01 20:04:11 tupajumi systemd[1]: Starting CrowdSec Firewall Bouncer...
Jan 01 20:04:11 tupajumi cs-firewall-bouncer[2310]: time="2026-01-01T20:04:11+02:00" level=info msg="Starting crowdsec-firewall-bouncer v0.0.34"
Jan 01 20:04:11 tupajumi cs-firewall-bouncer[2310]: time="2026-01-01T20:04:11+02:00" level=info msg="backend type: nftables"
Jan 01 20:04:11 tupajumi cs-firewall-bouncer[2310]: time="2026-01-01T20:04:11+02:00" level=info msg="IPV6 is disabled"
Jan 01 20:04:11 tupajumi cs-firewall-bouncer[2310]: time="2026-01-01T20:04:11+02:00" level=info msg="nftables initiated"
Jan 01 20:04:11 tupajumi cs-firewall-bouncer[2310]: time="2026-01-01T20:04:11+02:00" level=info msg="Using API key auth"
Jan 01 20:04:11 tupajumi cs-firewall-bouncer[2310]: time="2026-01-01T20:04:11+02:00" level=info msg="config is valid"
Jan 01 20:04:11 tupajumi cs-firewall-bouncer[2310]: time="2026-01-01T20:04:11+02:00" level=info msg="Shutting down backend"
Jan 01 20:04:11 tupajumi cs-firewall-bouncer[2310]: time="2026-01-01T20:04:11+02:00" level=info msg="flushing 'crowdsec-blocklist' set in 'filter' table"
Jan 01 20:04:11 tupajumi cs-firewall-bouncer[2651]: time="2026-01-01T20:04:11+02:00" level=info msg="Starting crowdsec-firewall-bouncer v0.0.34"
Jan 01 20:04:11 tupajumi cs-firewall-bouncer[2651]: time="2026-01-01T20:04:11+02:00" level=info msg="backend type: nftables"
Jan 01 20:04:11 tupajumi cs-firewall-bouncer[2651]: time="2026-01-01T20:04:11+02:00" level=info msg="IPV6 is disabled"
Jan 01 20:04:11 tupajumi cs-firewall-bouncer[2651]: time="2026-01-01T20:04:11+02:00" level=info msg="nftables initiated"
Jan 01 20:04:11 tupajumi cs-firewall-bouncer[2651]: time="2026-01-01T20:04:11+02:00" level=info msg="Using API key auth"
Jan 01 20:04:11 tupajumi systemd[1]: Started CrowdSec Firewall Bouncer.
```

### Additional context

_No response_

### System metadata

```
this path will be fetched (0.02 MiB download, 0.06 MiB unpacked):
  /nix/store/s3w5m3spa1g71hx0yb82lvk6394j3w5j-stdenv-linux
copying path '/nix/store/s3w5m3spa1g71hx0yb82lvk6394j3w5j-stdenv-linux' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.2, NixOS, 25.11 (Xantusia), 25.11.2793.89dbf01df72e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - channels(root): `"home-manager-25.11.tar.gz, nixos-25.11, nixos-unstable"`
 - nixpkgs: `/nix/store/sac0rlr0ca9774bik89x3scbf7xrvqyd-nixos-25.11/nixos`
```

### Notify maintainers

Hola @nicomem 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/476253
