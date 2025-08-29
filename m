From: "rajil" <rajil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: fw_fanctrl fails to install due to jsonschema
Date: Fri, 29 Aug 2025 21:44:59 +0000
Message-ID: <438395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/438395
X-GitHub-Login: rajil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

Here is the log,

```
… while calling the 'head' builtin
         at /nix/store/4hm8lf740i8qvyg5pzdqfm0rpshwb7vn-source/lib/attrsets.nix:1544:13:
         1543|           if length values == 1 || pred here (elemAt values 1) (head values) then
         1544|             head values
             |             ^
         1545|           else

       … while evaluating the attribute 'value'
         at /nix/store/4hm8lf740i8qvyg5pzdqfm0rpshwb7vn-source/lib/modules.nix:1118:7:
         1117|     // {
         1118|       value = addErrorContext "while evaluating the option `${showOption loc}':" value;
             |       ^
         1119|       inherit (res.defsFinal') highestPrio;

       … while evaluating the option `system.build.toplevel':

       … while evaluating definitions from `/nix/store/4hm8lf740i8qvyg5pzdqfm0rpshwb7vn-source/nixos/modules/system/activation/top-level.nix':

       … while evaluating the option `warnings':

       … while evaluating definitions from `/nix/store/4hm8lf740i8qvyg5pzdqfm0rpshwb7vn-source/nixos/modules/system/boot/systemd.nix':

       … while evaluating the option `systemd.services.fw-fanctrl.serviceConfig':

       … while evaluating definitions from `/nix/store/4hm8lf740i8qvyg5pzdqfm0rpshwb7vn-source/nixos/modules/hardware/fw-fanctrl.nix':

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: builder for '/nix/store/whdhk0adqgfms4xf74kpxm8310byywb0-python3.13-fw-fanctrl-1.0.3.drv' failed with exit code 1;
       last 25 log lines:
       > adding 'fw_fanctrl/exception/SocketAlreadyRunningException.py'
       > adding 'fw_fanctrl/exception/SocketCallException.py'
       > adding 'fw_fanctrl/exception/UnimplementedException.py'
       > adding 'fw_fanctrl/exception/UnknownCommandException.py'
       > adding 'fw_fanctrl/exception/__init__.py'
       > adding 'fw_fanctrl/hardwareController/EctoolHardwareController.py'
       > adding 'fw_fanctrl/hardwareController/HardwareController.py'
       > adding 'fw_fanctrl/hardwareController/__init__.py'
       > adding 'fw_fanctrl/socketController/SocketController.py'
       > adding 'fw_fanctrl/socketController/UnixSocketController.py'
       > adding 'fw_fanctrl/socketController/__init__.py'
       > adding 'fw_fanctrl-1.0.3.dist-info/licenses/LICENSE'
       > adding 'fw_fanctrl-1.0.3.dist-info/METADATA'
       > adding 'fw_fanctrl-1.0.3.dist-info/WHEEL'
       > adding 'fw_fanctrl-1.0.3.dist-info/entry_points.txt'
       > adding 'fw_fanctrl-1.0.3.dist-info/top_level.txt'
       > adding 'fw_fanctrl-1.0.3.dist-info/RECORD'
       > removing build/bdist.linux-x86_64/wheel
       > Successfully built fw_fanctrl-1.0.3-py3-none-any.whl
       > Finished creating a wheel...
       > Finished executing pypaBuildPhase
       > Running phase: pythonRuntimeDepsCheckHook
       > Executing pythonRuntimeDepsCheck
       > Checking runtime dependencies for fw_fanctrl-1.0.3-py3-none-any.whl
       >   - jsonschema~=4.23.0 not satisfied by version 4.25.0
       For full logs, run:
         nix log /nix/store/whdhk0adqgfms4xf74kpxm8310byywb0-python3.13-fw-fanctrl-1.0.3.drv
```

### Steps to reproduce

System update

### Expected behaviour

System was supposed to build

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

```
nix-shell -p nix-info --run "nix-info -m"
warning: Nix search path entry '/nix/var/nix/profiles/per-user/root/channels' does not exist, ignoring
 - system: `"x86_64-linux"`
 - host os: `Linux 6.15.10, NixOS, 25.11 (Xantusia), 25.11.20250819.2007595`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - nixpkgs: `/nix/store/pxnx7dbr0pz3qpgw2r315wdbb00afdw7-source`
```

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
GitHub: https://github.com/NixOS/nixpkgs/issues/438395
