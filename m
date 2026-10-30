From: "highghlow" <highghlow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: amf-headers
Date: Fri, 30 Oct 2026 19:28:22 +0000
Message-ID: <581100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/581100
X-GitHub-Login: highghlow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

Try to build amf-headers on the specified release without the nix cache

### Can Hydra reproduce this build failure?

No, Hydra cannot reproduce this build failure.

### Link to Hydra build job

_No response_

### Relevant log output

```console
$ nix-shell -p amf-headers --option substitute false --keep-failed
these 2 derivations will be built:
  /nix/store/sak4if1lyky0rj82mbm1bj732bql5gqw-source.drv
  /nix/store/k52j8yi99nl2m6nbc6bw5na4kxm8r495-amf-headers-1.5.3.drv
building '/nix/store/sak4if1lyky0rj82mbm1bj732bql5gqw-source.drv'...
structuredAttrs is enabled
exporting https://github.com/GPUOpen-LibrariesAndSDKs/AMF.git (rev refs/tags/v1.5.3) into /nix/store/91rqhn5vazjcnck4jqjnvwcn94alyzik-source
Initialized empty Git repository in /nix/store/91rqhn5vazjcnck4jqjnvwcn94alyzik-source/.git/
remote: Enumerating objects: 260, done.
remote: Counting objects: 100% (260/260), done.
remote: Compressing objects: 100% (171/171), done.
remote: Total 260 (delta 41), reused 210 (delta 27), pack-reused 0 (from 0)
Receiving objects: 100% (260/260), 92.45 KiB | 1.25 MiB/s, done.
Resolving deltas: 100% (41/41), done.
From https://github.com/GPUOpen-LibrariesAndSDKs/AMF
 * tag               v1.5.3     -> FETCH_HEAD
remote: Enumerating objects: 59, done.
remote: Counting objects: 100% (59/59), done.
remote: Compressing objects: 100% (53/53), done.
remote: Total 59 (delta 38), reused 13 (delta 6), pack-reused 0 (from 0)
Receiving objects: 100% (59/59), 109.29 KiB | 1.08 MiB/s, done.
Resolving deltas: 100% (38/38), done.
Switched to a new branch 'fetchgit'
refer to FETCH_HEAD as its original name refs/tags/v1.5.3
removing `.git'...
note: keeping build directory "/nix/var/nix/builds/nix-1068898-1346301345/build"
error: hash mismatch in fixed-output derivation '/nix/store/sak4if1lyky0rj82mbm1bj732bql5gqw-source.drv':
         specified: sha256-DykkYTMfCkXUmq3kM/z0jA6027yAlezsc4KBcKGvlOc=
            got:    sha256-A2zO8XE8ndMzjSlbM1QWOvrhFOzfO6x9JTjMVtW2h/g=
error: Cannot build '/nix/store/k52j8yi99nl2m6nbc6bw5na4kxm8r495-amf-headers-1.5.3.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/jsq6x848pw5zzpm6yxw6cm0lwxdkynnv-amf-headers-1.5.3
```

### Additional context

Due to the recent barage of critical vulnerabilities everywhere, I got a little spooked and even thought that this might be a deliberate MITM, but I've checked, and it seems that it isn't. I guess it has something to do with the sparse checkout.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.57, NixOS, 26.11 (Zokor), 26.11.20261023.3ec6363`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.9`
 - nixpkgs: `/nix/store/6nwzgfvznah5rg192x0hnl5ykchdgi59-source`

### Notify maintainers

@devusb 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/581100
