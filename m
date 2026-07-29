From: "twhitehead" <twhitehead@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: buildFHSEnv: enforces security in addition to just building FHS (upcoming fix in bubblewrapper)
Date: Wed, 29 Jul 2026 01:05:21 +0000
Message-ID: <546900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/546900
X-GitHub-Login: twhitehead
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Describe the bug

`buildFHSEnv` uses `bubblewrap`. As described in this bubblewrap [issue](https://github.com/containers/bubblewrap/issues/653) and associated [commit](https://github.com/containers/bubblewrap/commit/2f55bae38468d0c50cf5df87b1e481e882b63acb), bubblewrap traditionally provides a sandboxed environment. This means it errors on the side of caution and disables many features that could be a security risk (fails closed).

A commit was just added (June 2nd) to bubblewrap to add a `--not-a-security-boundary` option. Passing this causes it to create non-sandboxed environment. That is one that does not do additional security enforcement (fails open). Judging by the name, `buildFHSEnv` is really only intended to build a FHS environment, not to provide a security sandbox. It would therefore make sense to add the new `--not-a-security-boundary` option to the underlying bubblewrap invocation once it becomes available either by backporting the commit or by waiting for the next release.

This should address a variety of corner cases. The one I discovered and then dug into is currently the steam VR compositor won't run with realtime scheduling under NixOS because the bubblewrapper sandboxed environment disables honouring of `cap_sys_nice` set on the VR compositor launcher. This is likely happening in other programs, such as JACK, that require similar privileges.

### Steps to reproduce

Setup an example cap_sys_nice program
```
cp $(which chrt) .
sudo setcap cap_sys_nice=eip chrt
```
Run it outside of bubblewrapper
```
./chrt 99 echo hi
```
```
hi
```
Run it inside of bubblewrapper
```
bwrap --ro-bind / / --dev /dev --proc /proc --tmpfs /tmp ./chrt 99 echo hi
```
```
chrt: failed to set pid 0's policy: Operation not permitted
```

### Expected behaviour

The buildFHSEnv should just build a FHS environment. It should not artificially limit operations that the user should be able to do.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.16.8, NixOS, 25.05 (Warbler), 25.05.20250920.b2a3852`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.5`
 - nixpkgs: `/nix/store/gg9fmyvsizavv6x9srffip7kky023x07-source`

(yes this is an old release, but the solution was only added to the bleeding edge of bubblewrap in June, so it isn't in the newer releases either)

### Notify maintainers

Not clear to me who maintains `buildFHSEnv`, but @dotlambda seems to be the bubblewrapper maintainer.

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
GitHub: https://github.com/NixOS/nixpkgs/issues/546900
