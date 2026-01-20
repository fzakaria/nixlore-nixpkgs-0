From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: joe: Only uses the store joerc
Date: Tue, 20 Jan 2026 06:05:06 +0000
Message-ID: <481854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/481854
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

Even if setting `environment.etc."joe/joerc".text = "..."` or `environment.etc."joe/joerc".source="path-to-preferred-joerc"`, the `joe` editor from nixpkgs will only support running from ~/.joerc or the store's `/etc/joe/joerc`, like so:

```
strace -e openat joe 2>&1 | grep joerc
openat(AT_FDCWD, "/home/hunter/.joerc", O_RDONLY) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/076sizkn90n5c4kpyq2nqwdhpa3jl2xm-joe-4.6/etc/joe/joerc", O_RDONLY) = 3
```

### Steps to reproduce

1. Add `joe` to the system environment
2. Add a statement such as `environment.etc"joe/joerc".text="..."` to `configuration.nix` and rebuild
3. `sudo joe`
4. Notice that the store joerc is still used

### Expected behaviour

Should be able to source a customizable joerc file with environment.etc

### Screenshots

_No response_

### Relevant log output

```
strace -e openat joe 2>&1 | grep joerc
openat(AT_FDCWD, "/home/hunter/.joerc", O_RDONLY) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/076sizkn90n5c4kpyq2nqwdhpa3jl2xm-joe-4.6/etc/joe/joerc", O_RDONLY) = 3
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.5, NixOS, 25.11 (Xantusia), 25.11.4137.72ac591e7370`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - nixpkgs: `/nix/store/5amjhn2ryjqgf0f7lqrf5p8frn9jlh5p-nixos-25.11.4137.72ac591e7370/nixos`


### Notify maintainers

No maintainers found (I would be interested in fixing something like this myself, but I just started using Nix / NixOS recently and am still learning)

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
GitHub: https://github.com/NixOS/nixpkgs/issues/481854
