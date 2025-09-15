From: "ZoomRmc" <ZoomRmc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/legit: requires git in PATH for serving bare repos
Date: Mon, 15 Sep 2025 10:59:26 +0000
Message-ID: <443125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/443125
X-GitHub-Login: ZoomRmc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

nixos/legit service requires `git` in PATH for serving bare repos.

Currently, the service reports the error:
```
git: failed to start git-upload-pack (info/refs): exec: "git": executable file not found in $PATH
http: superfluous response.WriteHeader call from git.icyphox.sh/legit/routes.(*deps).InfoRefs (git.go:28)
```



### Steps to reproduce

`git init --bare REPO`
push  to REPO
`git clone REPO`
`journalctl -u legit`

### Expected behaviour

git clone not failing

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

Workaround:
```
    systemd.services.legit = {
        path = with pkgs; [
            git
        ];
    };
```

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.17.0-rc3, NixOS, 25.11 (Xantusia), 25.11pre859555.ab0f3607a6c7`
 - multi-user?: `yes`

### Notify maintainers

@ratsclub 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/443125
