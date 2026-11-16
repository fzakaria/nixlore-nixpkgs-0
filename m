From: "coyotoid" <coyotoid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/slskd: fails to start after dotnet upgrade 8.0.31 -> 8.0.33
Date: Mon, 16 Nov 2026 02:57:18 +0000
Message-ID: <588861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/588861
X-GitHub-Login: coyotoid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Describe the bug

After updating nixpkgs, slskd exits right after starting:

```
I/O exception attempting to acquire the application singleton mutex; this can happen when running in a restricted environment (such as a read-only filesystem or container). Exception: The system cannot open the device or file specified. : '42335EE2DA436D3907CE87E372511838B58E284E8225E9722251DCDC3BDB8FEA'
slskd.service: Deactivated successfully.
```

### Steps to reproduce

- Enable `services.slskd` on a nixpkgs revision where slskd uses Dotnet 8.0.33
- `systemctl start slskd`
- The service exits with the error above within less than a second

### Expected behaviour

The service starts

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

`strace` of the service shows the runtime trying to create its shared-memory directory in the service user's home:

```
newfstatat(AT_FDCWD, "/var/empty/.dotnet", ..., AT_SYMLINK_NOFOLLOW) = -1 ENOENT
mkdir("/var/empty/.dotnet", 0700) = -1 EROFS (Read-only file system)
```

Setting `XDG_RUNTIME_DIR` directly in the service's configuration seems to fix the problem in my tests:

```
systemd.services.slskd.serviceConfig = {
  RuntimeDirectory = "slskd";
  Environment = [ "XDG_RUNTIME_DIR=/run/slskd" ];
};
```


### System metadata

```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.57, NixOS, 26.05 (Yarara), 26.05.14234.f1e5c356f35d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.9`
 - nixpkgs: `/nix/store/5f5ryalpzh11s3wr8xfcaf4gkqdvsmax-2bi6cv1d9rd2izzbm9g3i0y3ywwc46b7-source`
```

### Notify maintainers

@ppom0 
@melvyn2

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
GitHub: https://github.com/NixOS/nixpkgs/issues/588861
