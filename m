From: "leiserfg" <leiserfg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: qtquickeffectmaker.: Does not find default nodes
Date: Mon, 04 Aug 2025 07:23:14 +0000
Message-ID: <430844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/430844
X-GitHub-Login: leiserfg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

The app has some builtin nodes at  (in my current nixos version) `/nix/store/a01v70xzwpqi8pw2f232hvjc8d6siqsa-qtquickeffectmaker-6.9.1/lib/qt-6/qml/QtQuickEffectMaker/defaultnodes/` but the program does not find them.

### Steps to reproduce

- Install `kdePackages.qtquickeffectmaker`
- Run `qqem` in a terminal
- Try to add a node.

In the logs one can see that its trying to read `/defaultnodes`  

I think it has to do with these lines https://github.com/qt/qtquickeffectmaker/blob/e2e823ff7d9ed98f6a2c0d006f26cdfc33715bfb/tools/qqem/applicationsettings.cpp#L169C1-L172C44, so I could patch them with `$out/something...` but I'm not sure if the same root problem is affecting another qt apps. 


### Expected behaviour

The nodes load

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 system: `"x86_64-linux"`
 - host os: `Linux 6.15.7, NixOS, 25.11 (Xantusia), 25.11.20250723.fc02ee7`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - nixpkgs: `/nix/store/8797hshpb8qqgfqnyqm8af2rd17lhrva-source`

### Notify maintainers

@NickCao 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/430844
