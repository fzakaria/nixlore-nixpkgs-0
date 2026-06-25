From: "omarjatoi" <omarjatoi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] google-cloud-sdk: use vendored protobuf extensions only
Date: Thu, 25 Jun 2026 18:09:24 +0000
Message-ID: <535344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535344
X-GitHub-Login: omarjatoi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Summary

`google-cloud-sdk` crashes with:
```
A Message class can only inherit from Message, not (<class 'cloudsdk.google.protobuf.message.Message'>,)
```
`google-cloud-sdk` vendors protobuf as `cloudsdk.google.protobuf`, but its vendored runtime could still import external `google._upb`. `PYTHONPATH` in the wrapper includes `protobuf` via `grpcio`, making external `google._upb` importable. This can mix vendored protobuf classes with the external protobuf runtime, causing the crash.

## Repro steps
```sh
$ nix build .#google-cloud-sdk
$ PROTOCOL_BUFFERS_PYTHON_IMPLEMENTATION=upb ./result/bin/gcloud kms asymmetric-sign --help
ERROR: gcloud crashed (TypeError): A Message class can only inherit from Message, not (<class 'cloudsdk.google.protobuf.message.Message'>,)
```
`gcloud storage` also has the same issue:
```
$ PROTOCOL_BUFFERS_PYTHON_IMPLEMENTATION=upb ./result/bin/gcloud storage ls --help
ERROR: gcloud crashed (CommandLoadFailure): Problem loading gcloud.storage.ls: A Message class can only inherit from Message, not (<class 'cloudsdk.google.protobuf.message.Message'>,).
```
The patch in this PR fixes the issue.

## Things done

This patch makes the vendored protobuf runtime look for C extensions only in the matching vendored namespace, so it falls back to its pure-Python vendored protobuf when no vendored extension exists. It also adds install checks for affected `gcloud` command paths.

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/535344
base-commit: 2fdabb0decf106b30caff5382f30190e1709ef0b
