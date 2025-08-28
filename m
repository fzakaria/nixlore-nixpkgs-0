From: "digitalrane" <digitalrane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: xen: xenstored won't start due to unpatched shebangs in Xen scripts
Date: Thu, 28 Aug 2025 10:37:53 +0000
Message-ID: <437878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/437878
X-GitHub-Login: digitalrane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

25.11

### Describe the bug

I've reproduced this and have a fix I'm currently testing, and will have a PR shortly.

As a flow-on from enabling strictDeps in the Xen package (which is a good thing) it's been noticed that `xenstored` doesn't start anymore (which is a bad thing). This has been traced back to the system unit's reliance on the packaged script `etc/xen/launch-xenstore` not being able to be run. On closer inspection, the shebang in these scripts is not being patched so they can't be run.

This is due to a missing `bash` build input, as these scripts require the target system's `bash` store path to be in `HOST_PATH` during the fixup phase, when `bash` is not specified as a build input it is not in `HOST_PATH` so new shebangs can't be calculated.


### Steps to reproduce

Install the `xen` package, and try to start the `xenstored` systemd unit in a dom0 Xen VM. Observe failure to launch.

### Expected behaviour

In a Xen dom0, running NixOS, the `xenstored` service should start without any errors.

### Screenshots

N/A

### Relevant log output

```console
N/A
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.42, NixOS, 25.11 (Xantusia), 25.11.20250827.fea7ed5`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - nixpkgs: `/nix/store/jw7yggvh0yn97wgdkvxp5kzj29kb5d5b-source`


### Notify maintainers

@NixOS/xen-project 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/437878
