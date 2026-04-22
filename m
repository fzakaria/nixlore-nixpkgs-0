From: "emilioziniades" <emilioziniades@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: teams-for-linux: Appears as electron after launch
Date: Wed, 22 Apr 2026 16:02:30 +0000
Message-ID: <512444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/512444
X-GitHub-Login: emilioziniades
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

I am using Gnome with wayland on NixOS. After launching teams-for-linux, the incorrect icon is used for Teams in the system tray, and the application is named 'electron'.

This is sort of related to #505078, but it's slightly different because it's not a version mismatch. Both nixpkgs and upstream use electron v41. Rather, I believe it is because upstream is missing `desktopName` in its `package.json`. 

Unlike the obsidian case, where upstream refused to fix (and rightly so because it was a packaging issue), here the solution might be to fix it upstream.

Alternatively we could go the route of #505535 and patch the package.json when we package the application.



### Steps to reproduce

`nix run nixpkgs#teams-for-linux`. Observe the icon and app name in the system tray.

### Expected behaviour

there should be the teams logo and the application should be named 'Teams for Linux'.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.22, NixOS, 26.05 (Yarara), 26.05.20260414.4bd9165`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.6`
 - nixpkgs: `/nix/store/0d1kf07ph2ply64i1y247f9q2an9cw00-source`



### Notify maintainers

@muscaln 
@qjoly 
@chvp 
@khaneliman 
@HarisDotParis 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/512444
