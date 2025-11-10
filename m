From: "unode" <unode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ansible-lint: build_failure: outdated dependency - ansible-compat>=25.8.0 not satisfied by version 25.1.5
Date: Mon, 10 Nov 2025 18:51:17 +0000
Message-ID: <460422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/460422
X-GitHub-Login: unode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

`ansible-lint` fails to build due to mismatched dependency versions.

### Steps to reproduce

```
# nix-shell -p ansible-lint
(...)
adding 'ansible_lint-25.8.2.dist-info/entry_points.txt'
adding 'ansible_lint-25.8.2.dist-info/top_level.txt'
adding 'ansible_lint-25.8.2.dist-info/RECORD'
removing build/bdist.linux-x86_64/wheel
Successfully built ansible_lint-25.8.2-py3-none-any.whl
Finished creating a wheel...
/build/ansible_lint-25.8.2/dist /build/ansible_lint-25.8.2
Unpacking to: unpacked/ansible_lint-25.8.2...OK
Repacking wheel as ./ansible_lint-25.8.2-py3-none-any.whl...OK
/build/ansible_lint-25.8.2
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for ansible_lint-25.8.2-py3-none-any.whl
  - ansible-compat>=25.8.0 not satisfied by version 25.1.5
error: builder for '/nix/store/mh5046nnvnr5313z5zhpv0s82glc7zf5-ansible-lint-25.8.2.drv' failed with exit code 1
```

### Expected behaviour

ansible-lint should build/install

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

#460133 was merged yesterday and dependencies seem to be missing from the backport - @robsliwi 

Using a freshly updated nixos-25.05 tree git tree.

### System metadata

# nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.16.7, NixOS, 25.05 (Warbler), 25.05.git.af15b55990bb`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.5`
 - nixpkgs: `/var/nixpkgs-channels/nixos-25.05`

### Notify maintainers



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
GitHub: https://github.com/NixOS/nixpkgs/issues/460422
