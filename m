From: "Robotix-00" <Robotix-00@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/crowdsec: cat command not found
Date: Thu, 05 Feb 2026 21:04:42 +0000
Message-ID: <487419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/487419
X-GitHub-Login: Robotix-00
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

When trying to read the console token from `services.crowdsec.settings.console.tokenFile` the crowdsec-setup script tries to invoke cat, which is not present in the PATH of the service and thus errors out.

This appears to be an accident, as other coreutils are invoked using `lib.getExe'` in the same module.

### Steps to reproduce

set services.crowdsec.enable = true
also set services.crowdsec.settings to a sane defaults.
notably, set services.crowdsec.settings.console.tokenFile to a non-null path.

### Expected behaviour

proper execution of cat command on token_file

### Screenshots

_No response_

### Relevant log output

```console
crowdsec-setup[11244]: Nothing to do, the hub index is up to date.
crowdsec-setup[11317]: /nix/store/k657s8ivywva1rhf8mvnlv3m39d59frl-crowdsec-setup/bin/crowdsec-setup: line 14: cat: command not found
crowdsec-setup[11318]: level=info msg="attempt 1 out of 2"
crowdsec-setup[11318]: level=info msg="attempt 2 out of 2"
```

### Additional context

appears to be related to #446764

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.66, NixOS, 25.11 (Xantusia), 25.11.20260120.3ceaaa8`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - nixpkgs: `/nix/store/x2r24fmnvsmcb8sz2fqszbnp72v14hs2-source`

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
GitHub: https://github.com/NixOS/nixpkgs/issues/487419
