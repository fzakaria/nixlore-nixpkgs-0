From: "debtquity" <debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/transmission: should create placeholder `queue.json`
Date: Sun, 11 Oct 2026 01:03:26 +0000
Message-ID: <572648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/572648
X-GitHub-Login: debtquity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

With `services.transmission.enable = true`, I observe the following on service startup:

```
# systemctl status transmission.service
...
Oct 10 19:07:19 vainglory transmission-daemon[1906353]: [2026-10-10T19:07:18.947-0500] ERR utils.cc:140 Couldn't read '/var/lib/transmission/.config/transmission-daemon/queue.json': No such file or directory (2) (utils.cc:140)
```

### Steps to reproduce

```
services.transmission.enable = true
```

### Expected behaviour

No errors on service startup

### Screenshots

_No response_

### Relevant log output

```console
Oct 10 19:07:19 vainglory transmission-daemon[1906353]: [2026-10-10T19:07:18.947-0500] ERR utils.cc:140 Couldn't read '/var/lib/transmission/.config/transmission-daemon/queue.json': No such file or directory (2) (utils.cc:140)
```

### Additional context

Doesn't appear to impact actual functionality or startup of service, but maybe there's an opportunity for managing torrent queue with transmission NixOS module.

Dropping this here as I may implement later.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.48, NixOS, 26.11 (Zokor), 26.11.20260902.0e7b0cc`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - nixpkgs: `/nix/store/dzkyvk3v70rj5kbb3d1vlwpcy25s4qxl-source`

### Notify maintainers

@nyanloutre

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
GitHub: https://github.com/NixOS/nixpkgs/issues/572648
