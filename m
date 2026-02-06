From: "zwizwa" <zwizwa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: build-fhsenv-bubblewrap: bad directory pattern match
Date: Fri, 06 Feb 2026 14:06:15 +0000
Message-ID: <487629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/487629
X-GitHub-Login: zwizwa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

I ran into this on an older nixos version nixos-24.05.6668.e8c38b73aeb2 but the bug is still present in current master git repo:

https://github.com/NixOS/nixpkgs/blob/f3e67a29bbf0686994d93ce1c7e1b64055c489cd/pkgs/build-support/build-fhsenv-bubblewrap/default.nix
line 239: `[[ ! "${ignored[@]}" =~ "$dir" ]]`

In my setup this matches incorrectly if `dir`="/s" because `ignored` contains /sbin



E.g.:
```
ignored=("/sbin")
[[ ! "${ignored[@]}" =~ "/s" ]] 
echo $?
=> 1
```


### Steps to reproduce

Attempt to run a bwrap script created by `pkgs.buildFHSEnv` with a mount point /s
The bwrap script will not bind-mount /s

### Expected behaviour

The directory /s should not be fitlered out.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.58-rt45, NixOS, 24.05 (Uakari), 24.05.6668.e8c38b73aeb2`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.8`
 - channels(root): `"nixos-24.05.6668.e8c38b73aeb2"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`


### Notify maintainers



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
GitHub: https://github.com/NixOS/nixpkgs/issues/487629
