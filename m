From: "rossmeier" <rossmeier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: esphome: double-escape for PROTOCOL_BUFFERS_PYTHON_IMPLEMENTATION
Date: Sat, 24 Oct 2026 10:53:25 +0000
Message-ID: <578278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/578278
X-GitHub-Login: rossmeier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

Running certain commands (in my case `esphome logs` or `esphome upload` with encryption enabled), fails with the following error:
```
ValueError: PROTOCOL_BUFFERS_PYTHON_IMPLEMENTATION 'python' is not supported. Please set to 'python', 'cpp' or 'upb'.
```
I traced the cryptic error back to pkgs/by-name/es/esphome/package.nix:137, where there is a double escape `"'python'"` that seems to confuse protobuf. Changig to only `"python"` fixes the issue. The bug seems to have been added in d5fa13f7d404c5fe399d0760ad0270011cdfe55d

### Steps to reproduce

`nix run nixpkgs#esphome logs device.yaml` with a device that has encryption enabled

### Minimal reproducer
```nix
`nix run nixpkgs#esphome logs device.yaml`
```
### Expected behaviour

logs show

### Screenshots

_No response_

### Relevant log output
```console
File "/nix/store/dszzi3qdr4nd8v1yckzkm9ydbhh91c70-python3.14-aioesphomeapi-46.6.0/lib/python3.14/site-packages/aioesphomeapi/__init__.py", line 2, in <module>
    from .api_pb2 import (  # type: ignore[attr-defined]
    ...<2 lines>...
    )
  File "/nix/store/dszzi3qdr4nd8v1yckzkm9ydbhh91c70-python3.14-aioesphomeapi-46.6.0/lib/python3.14/site-packages/aioesphomeapi/api_pb2.py", line 8, in <module>
    from google.protobuf import descriptor as _descriptor
  File "/nix/store/0zxmqm8gd5l067lrgx1kpfck61mqp30d-python3.14-protobuf-7.36.2/lib/python3.14/site-packages/google/protobuf/descriptor.py", line 20, in <module>
    from google.protobuf.internal import api_implementation
  File "/nix/store/0zxmqm8gd5l067lrgx1kpfck61mqp30d-python3.14-protobuf-7.36.2/lib/python3.14/site-packages/google/protobuf/internal/api_implementation.py", line 68, in <module>
    raise ValueError(
    ...<3 lines>...
    )
ValueError: PROTOCOL_BUFFERS_PYTHON_IMPLEMENTATION 'python' is not supported. Please set to 'python', 'cpp' or 'upb'.
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.2.11-arch1-1, Arch Linux, noversion, rolling`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.35.3`
 - nixpkgs: `/nix/store/srljl99w00cwj93c6hkv6pvg94y0kzmj-nixpkgs/nixpkgs`

### Notify maintainers

@mweinelt @picnoir @thanegill @karlbeecken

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
GitHub: https://github.com/NixOS/nixpkgs/issues/578278
