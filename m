From: "Scandiravian" <Scandiravian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python313Packages.python-etcd
Date: Wed, 14 Jan 2026 15:34:10 +0000
Message-ID: <480064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/480064
X-GitHub-Login: Scandiravian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

1. Use the latest nixos-unstable branch 
2. Run `nix build nixpkgs#python313Packages.python-etcd`

### Can Hydra reproduce this build failure?

Hydra is currently rebuilding this package.

### Link to Hydra build job

https://hydra.nixos.org/build/319088851

### Relevant log output

```console
error: builder for '/nix/store/fvz7r3115s34xlv4xmbvrmgnl2pz7ynq-python3.13-python-etcd-0.5.0-unstable-2023-10-31.drv' failed with exit code 1;
       last 25 log lines:
       > FAILED src/etcd/tests/unit/test_request.py::TestClientApiInterface::test_update - AttributeError: Mock object has no attribute 'getheader'
       > FAILED src/etcd/tests/unit/test_request.py::TestClientApiInterface::test_watch - AttributeError: Mock object has no attribute 'getheader'
       > FAILED src/etcd/tests/unit/test_request.py::TestClientApiInterface::test_watch_index - AttributeError: Mock object has no attribute 'getheader'
       > FAILED src/etcd/tests/unit/test_request.py::TestClientRequest::test_compare_and_swap - AttributeError: Mock object has no attribute 'getheader'
       > FAILED src/etcd/tests/unit/test_request.py::TestClientRequest::test_compare_and_swap_failure - AttributeError: Mock object has no attribute 'getheader'
       > FAILED src/etcd/tests/unit/test_request.py::TestClientRequest::test_delete - AttributeError: Mock object has no attribute 'getheader'
       > FAILED src/etcd/tests/unit/test_request.py::TestClientRequest::test_get_dir - AttributeError: Mock object has no attribute 'getheader'
       > FAILED src/etcd/tests/unit/test_request.py::TestClientRequest::test_leader - AttributeError: Mock object has no attribute 'getheader'
       > FAILED src/etcd/tests/unit/test_request.py::TestClientRequest::test_leader_stats - AttributeError: Mock object has no attribute 'getheader'
       > FAILED src/etcd/tests/unit/test_request.py::TestClientRequest::test_machines - AttributeError: Mock object has no attribute 'getheader'
       > FAILED src/etcd/tests/unit/test_request.py::TestClientRequest::test_members - AttributeError: Mock object has no attribute 'getheader'
       > FAILED src/etcd/tests/unit/test_request.py::TestClientRequest::test_newkey - AttributeError: Mock object has no attribute 'getheader'
       > FAILED src/etcd/tests/unit/test_request.py::TestClientRequest::test_not_found_response - AttributeError: Mock object has no attribute 'getheader'
       > FAILED src/etcd/tests/unit/test_request.py::TestClientRequest::test_pop - AttributeError: Mock object has no attribute 'getheader'
       > FAILED src/etcd/tests/unit/test_request.py::TestClientRequest::test_read - AttributeError: Mock object has no attribute 'getheader'
       > FAILED src/etcd/tests/unit/test_request.py::TestClientRequest::test_read_cluster_id_changed - AttributeError: Mock object has no attribute 'getheader'
       > FAILED src/etcd/tests/unit/test_request.py::TestClientRequest::test_refresh - AttributeError: Mock object has no attribute 'getheader'
       > FAILED src/etcd/tests/unit/test_request.py::TestClientRequest::test_self_stats - AttributeError: Mock object has no attribute 'getheader'
       > FAILED src/etcd/tests/unit/test_request.py::TestClientRequest::test_set_append - AttributeError: Mock object has no attribute 'getheader'
       > FAILED src/etcd/tests/unit/test_request.py::TestClientRequest::test_set_plain - AttributeError: Mock object has no attribute 'getheader'
       > FAILED src/etcd/tests/unit/test_request.py::TestClientRequest::test_update - AttributeError: Mock object has no attribute 'getheader'
       > FAILED src/etcd/tests/unit/test_request.py::TestClientRequest::test_update_fails - AttributeError: Mock object has no attribute 'getheader'
       > FAILED src/etcd/tests/unit/test_request.py::TestClientRequest::test_watch - AttributeError: Mock object has no attribute 'getheader'
       > FAILED src/etcd/tests/unit/test_request.py::TestClientRequest::test_watch_index - AttributeError: Mock object has no attribute 'getheader'
       > ====== 77 failed, 70 passed, 1 skipped, 31 warnings in 121.93s (0:02:01) =======
       For full logs, run 'nix log /nix/store/fvz7r3115s34xlv4xmbvrmgnl2pz7ynq-python3.13-python-etcd-0.5.0-unstable-2023-10-31.drv'.
```

### Additional context

I noticed this when trying to build Patroni and I've tried to build a couple of different versions:

- ❌ **nixos-unstable python313** -> Log from that is above
- ❌ **nixos-unstable python314** -> Same error as above
- ✔️  **nixos-25.11 python313** -> Builds 
- ❌  **nixos-25.11 python314** -> Fails with a different error (I can open a new issue for that if needed)

The Hydra job for `python-etcd` on nixos-unstable python314 has finished and failed ([link](https://hydra.nixos.org/build/319126745)), so I suspect that the one for python313 will fail as well

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.2, NixOS, 26.05 (Yarara), 26.05.20251225.3e2499d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.93.3

### Notify maintainers

The package has no maintainer, but maybe the members of deshaw (@de11n, @DESPsyched, @invokes-su) are relevant as maintainers of Patroni, which I think is the only consumer of `python-etcd` in nixpkgs.

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/480064
