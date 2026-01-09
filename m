From: "robbins" <robbins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/prometheus: scrapeConfigs option generates same config twice in prometheus.yml
Date: Fri, 09 Jan 2026 16:29:37 +0000
Message-ID: <478460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/478460
X-GitHub-Login: robbins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

The prometheus.yml file has the same scrape_config job included twice.

```
cat /nix/store/6zwqyhdkhsl9k96912cgj371rbgzg70q-prometheus.yml-checkconfig-checked
alerting:
  alertmanagers: []
global: {}
remote_read: []
remote_write: []
rule_files:
- /nix/store/znjx4v7sn0z7zpxgvv1zmgy766p7p3pj-rules-checkrules-checked
scrape_configs:
- job_name: node
  static_configs:
  - labels: {}
    targets:
    - localhost:9100
- job_name: node
  static_configs:
  - labels: {}
    targets:
    - localhost:9100
```

```
Checking /nix/store/6zwqyhdkhsl9k96912cgj371rbgzg70q-prometheus.yml-checkconfig-checked
  FAILED: parsing YAML file /nix/store/6zwqyhdkhsl9k96912cgj371rbgzg70q-prometheus.yml-checkconfig-checked: found multiple scrape configs with job name "node"
```

### Steps to reproduce

Use the following Prometheus configuration code:
```
services.prometheus = {
    enable = true;
    port = 9001;
    exporters.collectd.enable = true;
    exporters.collectd.collectdBinary.enable = true;
          scrapeConfigs = [{
          job_name = "node";
          static_configs = [{
              targets = [ "localhost:9100" ];
          }];
      }];
  };
```

### Expected behaviour

The job_name: node element is only added once to the yml file

### Screenshots

_No response_

### Relevant log output

```console
building the system configuration...
error: builder for '/nix/store/vad6n3pn5fqfn1q00i2p4yjfs49l1zi1-prometheus.yml-checkconfig-checked.drv' failed with exit code 1;
       last 3 log lines:
       > Checking /nix/store/6zwqyhdkhsl9k96912cgj371rbgzg70q-prometheus.yml-checkconfig-checked
       >   FAILED: parsing YAML file /nix/store/6zwqyhdkhsl9k96912cgj371rbgzg70q-prometheus.yml-checkconfig-checked: found multiple scrape configs with job name "node"
       >
       For full logs, run:
         nix log /nix/store/vad6n3pn5fqfn1q00i2p4yjfs49l1zi1-prometheus.yml-checkconfig-checked.drv
error: 1 dependencies of derivation '/nix/store/0v98i2n5nrqjs4sc0rxrwdfawhcn7im6-unit-prometheus.service.drv' failed to build
error: 1 dependencies of derivation '/nix/store/cznzfqscg8nl178qnjynifkv41km288i-system-units.drv' failed to build
error: 1 dependencies of derivation '/nix/store/qqm0bf0aa20ar6zkcnwhzir337a4l46q-etc.drv' failed to build
error: 1 dependencies of derivation '/nix/store/0g6gb2wv7i2j2dz1gv6wvwsscmdwbkf2-nixos-system-bulldozer-GitRev.b80e4cf.Rel.26.05.drv' failed to build
```

### Additional context

I experienced this issue on both `nixos-unstable` checkouts, updating it didn't help:
```
    • Updated input 'nixos-unstable':
        'github:nixos/nixpkgs/4206c4cb56751df534751b058295ea61357bbbaa?narHash=sha256-VLFNc4egNjovYVxDGyBYTrvVCgDYgENp5bVi9fPTDYc%3D' (2025-06-21)
      → 'github:nixos/nixpkgs/5912c1772a44e31bf1c63c0390b90501e5026886?narHash=sha256-Mj3d3PfwltLmukFal5i3fFt27L6NiKXdBezC1EBuZs4%3D' (2026-01-07)
```

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.15.3, NixOS, 25.11 (Xantusia), 25.11.20250621.4206c4c`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - nixpkgs: `/nix/store/si3k775n94ax09w3cjgc5hr2vjs84v7m-source`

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
GitHub: https://github.com/NixOS/nixpkgs/issues/478460
