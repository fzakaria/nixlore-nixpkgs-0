From: "viapix" <viapix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/modules/services/networking/netbird.nix: Unable to use NetBird SSH to NixOS clients
Date: Wed, 01 Apr 2026 23:02:12 +0000
Message-ID: <505846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/505846
X-GitHub-Login: viapix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

Getting the following error when trying to SSH to a NixOS client running NetBird 0.67.0:

```bash
> netbird ssh server@sv-nixos-test
User switching failed - login command not available
```

On my setup, connecting to a Debian client running NetBird works as expected, with no issue.

### Steps to reproduce

Minimum configuration for the SSH target:

```nix
services.netbird = {
      enable = true;
      clients.default.hardened = false;
}
```

1. Start NetBird on the NixOS client manually using `netbird up --allow-server-ssh` (and `--disable-ssh-auth` for faster testing)
2. From another client with NetBird installed, `ssh netbird` to that NixOS target client. 

Tested using a Debian and NixOS source client, both return the same error.

### Expected behaviour

SSH should be successful.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

In the NetBird server code, the error is emitted from [here](https://github.com/netbirdio/netbird/blob/e5914e4e8b0ae030701529eb4f492d49eb10534b/client/ssh/server/userswitching_unix.go#L80) when it tries to run `exec.LookPath("login")`. From my understanding of the [Go `exec` package](https://pkg.go.dev/os/exec), it searches for this command in the immediate directory the program runs in. I'm not sure where that would be for this NetBird wrapper.

There are [some other Unix commands](https://github.com/search?q=repo%3Anetbirdio%2Fnetbird%20exec.LookPath&type=code) I found are called in the same way in code: `setsid`, `su`, `getent`, `iptables-save`, `iptables`, `ssh`, and `ssh-keygen`. I'm not sure if these work or not.

Happy to collect more information if needed.

### System metadata

Run on the NixOS SSH target:
```bash
 - system: `"x86_64-linux"`
 - host os: `Linux 6.14.8-2-pve, NixOS, 26.05 (Yarara), 26.05pre969196.46db2e09e1d3`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.3`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/275yhci54xzfhis2rrkaqsqpa5bjkprb-nixos/nixos`
 ```

### Notify maintainers

@nazarewk 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/505846
