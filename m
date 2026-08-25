From: "trchen1033" <trchen1033@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/etc: All null bytes for regular files in etc overlay
Date: Tue, 25 Aug 2026 22:44:03 +0000
Message-ID: <556559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/556559
X-GitHub-Login: trchen1033
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Describe the bug

With `system.etc.overlay.enable = true`, the generated erofs image have all null bytes in all regular files.

I think this is because the generated etc-dump files did not use the store path file contents if the target were a regular file, e.g.:
```
/ssh/authorized_keys.d/root 85 100444 1 0 0 0 1.0 ssh/authorized_keys.d/root - -
```
Shouldn't [this line](https://github.com/NixOS/nixpkgs/blob/b306331c3f796ca752aa1dffadef62c8e5fb1b46/nixos/modules/system/etc/build-composefs-dump.py#L279) be `payload=source` too?

This bug is probably harder to reproduce in unstable, as a recent optimization embeds small files (< 4KB) to the etc-dump file.

### Steps to reproduce

Create a minimal nixos configuration, e.g.:
```
{
  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.05";
  outputs = {self, nixpkgs}: {
    packages.x86_64-linux.default = import (nixpkgs + "/nixos") {
      system = "x86_64-linux";
      configuration = {
        system.etc.overlay.enable = true;
        users.users.root.openssh.authorizedKeys.keys = [ "ssh-ed25519 xxxxxxxxxxxxxxxxx" ];
      };
    };
  };
}
```
```
nix build .#default.config.system.build.etcMetadataImage
```
Then loopback mount and inspect the erofs image. `ssh/authorized_keys.d/root` would be all null.

### Expected behaviour

Generated erofs image should have correct file data.

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata
```
 - system: `"x86_64-linux"`
 - host os: `Linux 7.0.11-gentoo-dist, Gentoo, 2.18, nobuild`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Determinate Nix 3.22.0) 2.35.1`
 - nixpkgs: `/nix/store/xabzwxx7wyg5q55l9g7s6bxp76dqha1k-nixpkgs/nixpkgs`
```
### Notify maintainers

@nikstur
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
GitHub: https://github.com/NixOS/nixpkgs/issues/556559
