From: "agvantibo-again" <agvantibo-again@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nix-serve-ng: fails to launch with core dump
Date: Thu, 31 Jul 2025 09:21:53 +0000
Message-ID: <429791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/429791
X-GitHub-Login: agvantibo-again
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

Service fails to start and dumps core

### Steps to reproduce

Add to your system configuration: 

```nix
services.nix-serve = {
  enable = true;
  package = pkgs.nix-serve-ng;
  port = 5005;
  secretKeyFile = "/var/lib/nixos/magician-cache-key.sec";
};
```

After a rebuild the server consistently fails to launch.

### Expected behaviour

The server starts up and is responsive to network queries

### Screenshots

_No response_

### Relevant log output

```console
Jul 31 12:12:34 magician systemd[1]: Started nix-serve binary cache server.
░░ Subject: A start job for unit nix-serve.service has finished successfully
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ 
░░ A start job for unit nix-serve.service has finished successfully.
░░ 
░░ The job identifier is 61825.
Jul 31 12:12:34 magician nix-serve-start[1100421]: terminate called after throwing an instance of 'nix::Error'
Jul 31 12:12:34 magician nix-serve-start[1100421]:   what():  error: cannot determine user's home directory
Jul 31 12:12:34 magician systemd[1]: nix-serve.service: Main process exited, code=dumped, status=6/ABRT
░░ Subject: Unit process exited
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ 
░░ An ExecStart= process belonging to unit nix-serve.service has exited.
░░ 
░░ The process' exit code is 'dumped' and its exit status is 6.
Jul 31 12:12:34 magician systemd[1]: nix-serve.service: Failed with result 'core-dump'.
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.15.6-zen1, NixOS, 25.11 (Xantusia), 25.11.20250728.dc96378`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - channels(root): `"nixos-25.05"`
 - nixpkgs: `/nix/store/fy1zkcaf993w05ylfqx93b27am49i27b-source`


### Notify maintainers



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
GitHub: https://github.com/NixOS/nixpkgs/issues/429791
