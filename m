From: "mrdev023" <mrdev023@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/prometheus-exporters/fail2ban: Port is not changed
Date: Sun, 12 Jul 2026 13:24:47 +0000
Message-ID: <541038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/541038
X-GitHub-Login: mrdev023
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

When i set `services.prometheus.exporters.fail2ban.port = 9103;`. The new port is not used

### Steps to reproduce

- Change `services.prometheus.exporters.fail2ban.port = 9103;`

### Expected behaviour

Use the port 9103

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

I think i'ts because the generated ExecStart is 

```bash
ExecStart=/nix/store/ivvbmp2jb146m1nic1zg7anbzyl3plfj-prometheus-fail2ban-exporter-0.10.3/bin/fail2ban-prometheus-exporter \
  --collector.f2b.exit-on-socket-connection-error \
  
  --web.listen-address="0.0.0.0:9103" \
  --collector.f2b.socket=/run/fail2ban/fail2ban.sock
```

We have spacing between --collector and --web.listen-address.

Workaround:

```nix
  systemd.services.prometheus-fail2ban-exporter.serviceConfig.ExecStart = lib.mkForce ''
    ${pkgs.prometheus-fail2ban-exporter}/bin/fail2ban-prometheus-exporter \
      --web.listen-address="0.0.0.0:9103" \
      --collector.f2b.socket=/run/fail2ban/fail2ban.sock
  '';
```

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.38, NixOS, 26.11 (Zokor), 26.11.20260708.0bb7ec5`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - nixpkgs: `/nix/store/gdsajkamj68va7gl12sdqj4q562jg6rm-source`

### Notify maintainers

@bartoostveen 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/541038
