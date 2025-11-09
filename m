From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: logrotate
Date: Sun, 09 Nov 2025 16:26:20 +0000
Message-ID: <460096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/460096
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

`nix-build -A logrotate` at nixpkgs `cdfa60cc7448c7943dd3feb0ab18e342d569c7a4`.

### Can Hydra reproduce this build failure?

Please select the Hydra Status.

### Link to Hydra build job

_No response_

### Relevant log output

```console
FAIL: test-0063.sh
==================

Running test 63
reading config file test-config.63
Creating stub state file: state
acquired lock on state file state
Reading state from file: state
Allocating hash table for state file, size 64 entries

Handling 1 logs

rotating pattern: /build/source/test/test-0063/test*.log forced from command line empty log files are rotated, (1 rotations), old logs are removed
considering log /build/source/test/test-0063/test.log
Creating new state
  Now: 2025-11-09 16:21
  Last rotated at 2025-11-09 16:00
  log needs rotating
rotating log /build/source/test/test-0063/test.log, log->rotateCount is 1
dateext suffix '-20251109'
glob pattern '-[0-9][0-9][0-9][0-9][0-9][0-9][0-9][0-9]'
renaming /build/source/test/test-0063/test.log.1 to /build/source/test/test-0063/test.log.2 (rotatecount 1, logstart 1, i 1), 
old log /build/source/test/test-0063/test.log.1 does not exist
log /build/source/test/test-0063/test.log.2 doesn't exist -- won't try to dispose of it
copying /build/source/test/test-0063/test.log to /build/source/test/test-0063/test.log.1
truncating /build/source/test/test-0063/test.log
Bad size of sparse logs
test.log: 129
test.log.1: 1
FAIL test-0063.sh (exit status: 3)
```

### Additional context

The build consistently succeeds on my desktop, but consistently fails on my server (see below).

Related: https://github.com/NixOS/nixpkgs/pull/458969





### System metadata

Desktop (succeeds):

```
nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.17.7, NixOS, 25.11 (Xantusia), 25.11.20251103.69981fe`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - channels(frijters): `""`
 - channels(root): `""`
 - nixpkgs: `/nix/store/jmlsm43az2kajp4p3jcnws6fbs4rh5l1-source`
```

Server (fails):

```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.57, NixOS, 25.11 (Xantusia), 25.11.20251105.ae814fd`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/mdf5s0a86b7lnh38b71mkgzz5ca9f8gm-source`
```

### Notify maintainers

@infinisil 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/460096
