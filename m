From: "arjan-s" <arjan-s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: openvpn: fails to use systemd-ask-password
Date: Mon, 02 Nov 2026 12:00:50 +0000
Message-ID: <582202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/582202
X-GitHub-Login: arjan-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

After https://github.com/NixOS/nixpkgs/pull/569812 was merged, OpenVPN fails to detect systemd installed. Since I'm using a Yubikey with PKCS#11 for OpenVPN, I need `systemd-ask-password` to be able to pass in the Yubikey PIN. Before the mentioned PR, this was working well for a long time.

### Steps to reproduce

Start OpenVPN using systemd in a way that needs a PIN or passphrase. OpenVPN will fail to detect systemd and exit with a fatal error.

### Minimal reproducer

```nix

```

### Expected behaviour

OpenVPN detects systemd and use it to request the passphrase.

### Screenshots

_No response_

### Relevant log output

```console
nov 02 11:35:15 laptop openvpn[53682]: neither stdin nor stderr are a tty device and you have neither a controlling tty nor systemd - can't ask for 'Enter Yubukey Password:'.  If you used --daemon, you need to use --askpass to make passphrase-protected keys work, and you can not use --auth-nocache.
nov 02 11:35:15 laptop openvpn[53682]: Exiting due to fatal error
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.3.0, NixOS, 26.11 (Zokor), 26.11pre1105037.1c89083e451e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.9`
 - nixpkgs: `/nix/store/ddk5h4pwxbw264n4ph8wn1gy31dm24f0-source`

### Notify maintainers

@peterhoeg

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/582202
