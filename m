From: "Ramblurr" <Ramblurr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: authentik: `No module named 'cachetools'`
Date: Mon, 02 Feb 2026 15:14:37 +0000
Message-ID: <486306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/486306
X-GitHub-Login: Ramblurr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

the `ak worker`  process can not start because of a missing dependency: `cachetools`

### Steps to reproduce

1. run `ak worker` with a valid config

### Expected behaviour

it should start

### Screenshots

_No response_

### Relevant log output
```console
Feb 02 16:09:29 dewey ak[258400]:   File "/nix/store/8lanw020mp5l9ci1ypf2ijc67q2bgm2l-python3-3.13.11-env/lib/python3.13/site-packages/authentik/enterprise/providers/google_workspace/models.py", line 22, in <module>
Feb 02 16:09:29 dewey ak[258400]:     from authentik.lib.sync.outgoing.base import BaseOutgoingSyncClient
Feb 02 16:09:29 dewey ak[258400]:   File "/nix/store/8lanw020mp5l9ci1ypf2ijc67q2bgm2l-python3-3.13.11-env/lib/python3.13/site-packages/authentik/lib/sync/outgoing/base.py", line 15, in <module>
Feb 02 16:09:29 dewey ak[258400]:     from authentik.lib.sync.mapper import PropertyMappingManager
Feb 02 16:09:29 dewey ak[258400]:   File "/nix/store/8lanw020mp5l9ci1ypf2ijc67q2bgm2l-python3-3.13.11-env/lib/python3.13/site-packages/authentik/lib/sync/mapper.py", line 6, in <module>
Feb 02 16:09:29 dewey ak[258400]:     from authentik.core.expression.evaluator import PropertyMappingEvaluator
Feb 02 16:09:29 dewey ak[258400]:   File "/nix/store/8lanw020mp5l9ci1ypf2ijc67q2bgm2l-python3-3.13.11-env/lib/python3.13/site-packages/authentik/core/expression/evaluator.py", line 13, in <module>
Feb 02 16:09:29 dewey ak[258400]:     from authentik.lib.expression.evaluator import BaseEvaluator
Feb 02 16:09:29 dewey ak[258400]:   File "/nix/store/8lanw020mp5l9ci1ypf2ijc67q2bgm2l-python3-3.13.11-env/lib/python3.13/site-packages/authentik/lib/expression/evaluator.py", line 11, in <module>
Feb 02 16:09:29 dewey ak[258400]:     from cachetools import TLRUCache, cached
Feb 02 16:09:29 dewey ak[258400]: ModuleNotFoundError: No module named 'cachetools'
Feb 02 16:09:29 dewey systemd[1]: authentik-worker.service: Main process exited, code=exited, status=1/FAILURE
```
### Additional context

- The nixpkgs rev 5d6ee06cff0719872b3688ae19213004895f6f03 is broken
- The nixpkgs rev 5e35f8875cfa5871cf7af29575dd9186b615a314 works

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.60, NixOS, 26.05 (Yarara), 26.05pre-git`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.3`
 - nixpkgs: `/nix/store/9ddbmv9s0h6092m1fi85rv2vv32165lp-source`

### Notify maintainers

@jvanbruegge  @rissson @dotlambda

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
GitHub: https://github.com/NixOS/nixpkgs/issues/486306
