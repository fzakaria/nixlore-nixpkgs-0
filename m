From: "fabiancholewinski1234" <fabiancholewinski1234@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/modules/system/boot/systemd.nix: `systemd.mounts`: Unit names not properly derived
Date: Fri, 01 May 2026 01:56:43 +0000
Message-ID: <515270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/515270
X-GitHub-Login: fabiancholewinski1234
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

Nix does not derive the proper unit name for mounts. While I report it only for mounts, it properly applies to all units with a path as name.  For mounts systemd refuses to use these units:

```
systemd[1]: mnt-.-foo.mount: Where= setting doesn't match unit name. Refusing.
```

### Steps to reproduce

This config

```nix
systemd.mounts = [
  {
    where = "/mnt/./foo";
    what = "/dev/sda1";
  }
];
```

generates file `mnt-.-foo.mount` with contents:

```nix
[Unit]

[Mount]
What=/dev/sda1
Where=/mnt/./foo
```

systemd complains
```
systemd[1]: mnt-.-foo.mount: Where= setting doesn't match unit name. Refusing.
```

Indeed:
```
$ systemd-escape --path --suffix=mount /mnt/./foo
mnt-foo.mount
```


### Expected behaviour

Generate unit file with the correct name, `mnt-foo.mount` in the example above.

### Screenshots

N/A

### Relevant log output

```console
see above
```

### Additional context

Nix's properly does not normalize the path before generating the mount point, i.e. `/foo/./bar` -> `/foo/bar`.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.81, NixOS, 25.11 (Xantusia), 25.11.20260413.7e495b7`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.4`
 - nixpkgs: `/nix/store/74cc2id747d3rgf9hg4d6ip1xqf6p88h-source`

### Notify maintainers

@flokli @nikstur @ElvishJerricco @LordGrimmauld @aanderse @arianvp

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/515270
