From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/autossh: stopping the module is treated as an error
Date: Sat, 15 Nov 2025 14:09:46 +0000
Message-ID: <461931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/461931
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

When the autossh service is stopped/restarted, it looks like systemd sends it a signal 15, autossh responds by that by exiting with exit code '1', and systemd interprets that as a failure:

```
Nov 15 14:57:05 bastion autossh[853]: received signal to exit (15)
Nov 15 14:57:05 bastion systemd[1]: Stopping AutoSSH session (hetzner2)...
Nov 15 14:57:05 bastion systemd[1]: autossh-hetzner2.service: Main process exited, code=exited, sta>
Nov 15 14:57:05 bastion systemd[1]: autossh-hetzner2.service: Failed with result 'exit-code'.
Nov 15 14:57:05 bastion systemd[1]: Stopped AutoSSH session (hetzner2).
```

That doesn't seem right. Should we convince autossh to return 0 in this case, or adapt our systemd module to accept '1' as a successful exit code in this case?

(I had a situation where a machine became unaccessible because systemd didn't start the service again, though I'm not sure that was caused by this issue)

### Steps to reproduce

* start the autossh service
* observe `journalctl -u autossh.service -f`
* `systemctl stop autossh`
* see it treat the 'successful' stop as a failure


### Expected behaviour

don't treat a successful stop as a failure

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"aarch64-linux"`
 - host os: `Linux 6.12.57, NixOS, 25.05 (Warbler), 25.05.20251110.c244830`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.5`
 - channels(root): `"nixos-25.11pre891611.b6a8526db03f"`
 - nixpkgs: `not found`

### Notify maintainers

@pSub 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/461931
