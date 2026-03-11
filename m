From: "jcfj" <jcfj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: coredns
Date: Wed, 11 Mar 2026 08:21:24 +0000
Message-ID: <498770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/498770
X-GitHub-Login: jcfj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

```shell
nom build github:NixOS/nixpkgs/8da79c289ee165139257335eab0733d98c4ad458#coredns
```
Seems to be a flaky failure. It took me 6-7 tried on one machine to get it to build.

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/323869138

### Relevant log output

```console
--- FAIL: TestReloadUnreadyPlugin (0.00s)
    reload_test.go:373: Get "http://127.0.0.1:53185/ready": dial tcp 127.0.0.1:53185: connect: connection reset by peer
```

### Additional context

Disable the failing tests:
```bash
substituteInPlace test/reload_test.go \
	--replace-fail "TestReloadUnreadyPlugin" "SkipReloadUnreadyPlugin"
substituteInPlace test/view_test.go \
	--replace-fail "TestView" "SkipView"
```
I'm worried though that there's quite a few failing tests without any explanation as to why they fail… not so good.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.0-43-amd64, NixOS, 26.05 (Yarara), j_1380b43_20260305060559`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.3`
 - nixpkgs: `/nix/store/j885vgipmxdx5v68fyn8a4a1s2qb8z5h-source`

### Notify maintainers

@DeltaEvo @djds @johanot @rtreffer @rushmorem

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [ ] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/498770
