From: "cronyakatsuki" <cronyakatsuki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python3.13-aiocache-0.12.3: pytestCheckPhase stuck at Could not connect to Valkey at /build/run/redis.sock
Date: Thu, 05 Feb 2026 12:17:09 +0000
Message-ID: <487212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/487212
X-GitHub-Login: cronyakatsuki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

When building a new update of nixpkgs on my system, the dependency that's pulled by immich called `python3.13-aiocache-0.12.3` get's stuck at pytestCheckPhase with error
```shell
aiocache-aarch64-linux> Could not connect to Valkey at /build/run/redis.sock: No such file or directory
```

When running build with `nh os test --dry -H host` this is the output:
```shell
aiocache-aarch64-linux> Executing pythonImportsCheckPhase
aiocache-aarch64-linux> Check whether the following modules can be imported: aiocache
aiocache-aarch64-linux> Running phase: pytestCheckPhase
aiocache-aarch64-linux> Executing pytestCheckPhase
aiocache-aarch64-linux> starting memcached
aiocache-aarch64-linux> waiting for memcached to be ready
aiocache-aarch64-linux> starting redis
aiocache-aarch64-linux> waiting for redis to be ready
aiocache-aarch64-linux> Could not connect to Valkey at /build/run/redis.sock: No such file or directory
aiocache-aarch64-linux> Could not connect to Valkey at /build/run/redis.sock: No such file or directory
aiocache-aarch64-linux> Could not connect to Valkey at /build/run/redis.sock: No such file or directory
aiocache-aarch64-linux> Could not connect to Valkey at /build/run/redis.sock: No such file or directory
aiocache-aarch64-linux> Could not connect to Valkey at /build/run/redis.sock: No such file or directory
aiocache-aarch64-linux> Could not connect to Valkey at /build/run/redis.sock: No such file or directory
aiocache-aarch64-linux> Could not connect to Valkey at /build/run/redis.sock: No such file or directory
aiocache-aarch64-linux> Could not connect to Valkey at /build/run/redis.sock: No such file or directory
aiocache-aarch64-linux> Could not connect to Valkey at /build/run/redis.sock: No such file or directory
aiocache-aarch64-linux> Could not connect to Valkey at /build/run/redis.sock: No such file or directory
aiocache-aarch64-linux> Could not connect to Valkey at /build/run/redis.sock: No such file or directory
aiocache-aarch64-linux> Could not connect to Valkey at /build/run/redis.sock: No such file or directory
aiocache-aarch64-linux> Could not connect to Valkey at /build/run/redis.sock: No such file or directory
aiocache-aarch64-linux> Could not connect to Valkey at /build/run/redis.sock: No such file or directory
aiocache-aarch64-linux> Could not connect to Valkey at /build/run/redis.sock: No such file or directory
aiocache-aarch64-linux> Could not connect to Valkey at /build/run/redis.sock: No such file or directory
aiocache-aarch64-linux> Could not connect to Valkey at /build/run/redis.sock: No such file or directory
aiocache-aarch64-linux> Could not connect to Valkey at /build/run/redis.sock: No such file or directory
aiocache-aarch64-linux> Could not connect to Valkey at /build/run/redis.sock: No such file or directory
┏━ Dependency Graph:
┃                ┌─ ⏵ python3.13-aiocache-0.12.3-aarch64-linux (pytestCheckPhase) ⏱ 35s
┃             ┌─ ⏸ immich-machine-learning-2.5.2-aarch64-linux
┃          ┌─ ⏸ unit-immich-machine-learning.service-aarch64-linux
┃       ┌─ ⏸ system-units-aarch64-linux
┃    ┌─ ⏸ etc-aarch64-linux
┃ ┌─ ⏸ activate-aarch64-linux
┃ ⏸ nixos-system-freyja-26.05.20260204.00c21e4-aarch64-linux
┣━━━ Builds
┗━ ∑ ⏵ 1 │ ✔ 0 │ ⏸ 6 │ ⏱ 40s^C
```

### Steps to reproduce

Enable immich with the new nixpkgs version, don't know if building with aarch64 matters or not.

### Expected behaviour

The package doesn't get stuck at the pytestCheckPhase

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.8-cachyos-lto, NixOS, 26.05 (Yarara), 26.05.20260204.00c21e4`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.3`
 - nixpkgs: `/nix/store/yspm41avnsc4gr8cjamkv0cf10i3spsi-source`

### Notify maintainers


@fabaff 
---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/487212
