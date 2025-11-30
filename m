From: "wariuccio" <wariuccio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mqtt-exporter: ImportError: cannot import name 'main' from 'mqtt_exporter.main'
Date: Sun, 30 Nov 2025 10:53:09 +0000
Message-ID: <466532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/466532
X-GitHub-Login: wariuccio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

I updated to a recent NixOS unstable including the changes from https://github.com/NixOS/nixpkgs/pull/463694 and the service now fails to startup.

### Steps to reproduce

Update to a recent NixOS unstable and start the `prometheous-exporter` service. It will fail

### Expected behaviour

The service should startup normally

### Screenshots

_No response_

### Relevant log output

```console
Nov 29 23:32:02 oci-free systemd[1]: Started prometheus-mqtt-exporter.service.
Nov 29 23:32:03 oci-free mqtt-exporter[488195]: Traceback (most recent call last):
Nov 29 23:32:03 oci-free mqtt-exporter[488195]:   File "/nix/store/04r17l5zbycs8wjba93g6zyfr8clmbxc-mqtt-exporter-1.9.0/bin/.mqtt-exporter-wrapped", line 6, in >
Nov 29 23:32:03 oci-free mqtt-exporter[488195]:     from mqtt_exporter.main import main
Nov 29 23:32:03 oci-free mqtt-exporter[488195]: ImportError: cannot import name 'main' from 'mqtt_exporter.main' (/nix/store/04r17l5zbycs8wjba93g6zyfr8clmbxc-mq>
Nov 29 23:32:03 oci-free systemd[1]: prometheus-mqtt-exporter.service: Main process exited, code=exited, status=1/FAILURE
```

### Additional context

Looking at the diff https://github.com/kpetremann/mqtt-exporter/compare/v1.8.1-1...v1.9.0 I see that the main file has been moved around but I'm not sure how to fix the package

### System metadata

 - system: `"aarch64-linux"`
 - host os: `Linux 6.12.58, NixOS, 25.11 (Xantusia), 25.11.20251117.89c2b23-patched`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - nixpkgs: `/nix/store/9ryb7khndkrwgqsiq7hh17xh9ksmp4mq-nixpkgs-20251117.89c2b23-patched`

### Notify maintainers

@fabaff 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/466532
