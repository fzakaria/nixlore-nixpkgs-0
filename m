From: "AlecVercruysse" <AlecVercruysse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/syncthing: apostrophes in ignorePatterns are unescaped
Date: Thu, 20 Aug 2026 17:18:52 +0000
Message-ID: <554744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/554744
X-GitHub-Login: AlecVercruysse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Describe the bug

An entry in `services.syncthing.settings.folders.<name>.ignorePatterns` that contains an apostrophe causes syncthing-init to fail and the ignorePatterns to not be applied.

### Steps to reproduce

An example configuration that would break syncthing-init is:
```nix
...
  folders."/path/to/folder" = {
     ...
     ignorePatterns = [
       "// this comment's apostrophe will cause the issue"
       ".venv"
        ...
     ];
   };
...
```
After rebuild,
```text
[alecfv@syncthing:~]$ systemctl status syncthing-init
...
Aug 20 17:01:22 syncthing m2ymax5m7k0h544ab73r6zjc6rvd0z82-merge-syncthing-config[582]: /nix/store/m2ymax5m7k0h544ab73r6zjc6rvd0z82-merge-syncthing-config: line 103: unexpected EOF while looking for matching `"'
Aug 20 17:01:22 syncthing systemd[1]: syncthing-init.service: Main process exited, code=exited, status=2/INVALIDARGUMENT
Aug 20 17:01:22 syncthing systemd[1]: syncthing-init.service: Failed with result 'exit-code'.
```
### Expected behaviour

`syncthing-init` should exit 0 and the ignorePatterns should be written to `/path/to/folder/.stignore`

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

In the same vein as  #496052, except the escape issue is in ignorePatterns themselves, not the folder name.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.39, NixOS, 26.05 (Yarara), 26.05.20260803.531670d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - nixpkgs: `/nix/store/z1a3fald7xg6h2bdijis1j7viwybvmqb-source`

### Notify maintainers

@doronbehar @Seudonym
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
GitHub: https://github.com/NixOS/nixpkgs/issues/554744
