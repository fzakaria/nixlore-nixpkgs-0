From: "Peronia" <Peronia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nzbget: configuration not respected
Date: Fri, 28 Nov 2025 08:54:05 +0000
Message-ID: <465880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/465880
X-GitHub-Login: Peronia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

When I have something like
```nix
services.nzbget.settings = {
  UnrarCmd = "unrar x -ai";
};
```
and then build and look it up in the web gui, it isn't set. This affects all options like newsservers and so on.
The option `WebDir` for example is set correclty to some nix store path and visible in the web gui.

### Steps to reproduce

Create a nzb setting via nix and controll it after build in the web gui.

### Expected behaviour

The option should be respected and displayd in the web gui

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

As an idea, the prcoessing of nested attribute sets are not implemented in the package, this fails:
```nix
services.nzbget.settings = {
  Server1 = {
    Name = "news.top";
    Host = "news.news.top";
  };
};
```
Also the secretmanagement (for newserervers and so on) are not very nice (or not available). Here are room for improvements.
Also the extensionhandling of nzbget, how does it work? Since the extensions must also be downloaded by nzbget, not only set via the settings.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.14.11-4-pve, NixOS, 26.05 (Yarara), 26.05.20251127.2fad6ea`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - channels(root): `"nixos"`
 - nixpkgs: `not found`

### Notify maintainers

@pSub @devusb 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/465880
