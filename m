From: "dennisoderwald" <dennisoderwald@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: incus: VM agent isn't currently running (>= 6.17) [incus-agent is not longer available]
Date: Thu, 30 Oct 2025 15:29:58 +0000
Message-ID: <457018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/457018
X-GitHub-Login: dennisoderwald
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

I noticed on several hosts (running independently with different NixOS configurations) that the incus-agent is lost when updating from 6.14 to 6.17 using “nix flake update.” After the update, it is no longer possible to access *newly created* VMs via the incus-agent. Instances that already exist will continue to function.

At first, I assumed it was a mistake in Incus, so it was discussed (https://github.com/lxc/incus/issues/2533#issuecomment-3385415726)

I also looked at the changes in Nixpkgs relating to Incus, and one change already affects incus-agent—could this (https://github.com/NixOS/nixpkgs/pull/446389) have something to do with it?

### Steps to reproduce

Update to the latest NixOS version of Incus (unstable), start a VM, and try to access it via the incus-agent.

```
incus launch images:ubuntu/noble/default ubuntu-noble --vm
incus exec ubuntu-noble bash
```

Output: Error: VM agent isn't currently running

Regardless of which operating system/image you try to start...

The developer of Incus has explained how the incus-agent works, see https://github.com/lxc/incus/issues/2533#issuecomment-3468549863.

### Expected behaviour

incus-agent is up & running and can be used to enter shells

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.49, NixOS, 25.05 (Warbler), 25.05pre-git`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.5`
 - nixpkgs: `not found`

### Notify maintainers

@aanderse @adamcstephens @jnsgruk @megheaiulian @mkg20001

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
GitHub: https://github.com/NixOS/nixpkgs/issues/457018
