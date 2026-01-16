From: "Fijxu" <Fijxu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/prometheus-varnish-exporter: Prometheus Varnish Exporter is using old `services.varnish.stateDir` option
Date: Fri, 16 Jan 2026 03:17:52 +0000
Message-ID: <480575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/480575
X-GitHub-Login: Fijxu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

The current varnish module deprecates the `stateDir` option which `services.prometheus.exporters.varnish` uses, throwing a `The `stateDir` option never was functional or useful. varnish uses compile-time settings.` error message when trying to enable the vanish prometheus exporter.

Varnish `stateDir` deprecation:

https://github.com/NixOS/nixpkgs/blob/2c3e5ec5df46d3aeee2a1da0bfedd74e21f4bf3a/nixos/modules/services/web-servers/varnish/default.nix#L133-L139

Varnish prometheus exporter use of `stateDir`:

https://github.com/NixOS/nixpkgs/blob/2c3e5ec5df46d3aeee2a1da0bfedd74e21f4bf3a/nixos/modules/services/monitoring/prometheus/exporters/varnish.nix#L60

### Steps to reproduce

Enable `services.prometheus.exporters.varnish`

```nix
{
  services.prometheus.exporters.varnish.enable = true;
}
```

### Expected behaviour

The prometheus exporter should be enabled and not prevent building

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.64, NixOS, 25.11 (Xantusia), 25.11.20260110.d030887`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - nixpkgs: `/nix/store/6jpqizx7l0z36vsz4zvmqyafbd77w0g8-source`

### Notify maintainers

@MostAwesomeDude 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/480575
