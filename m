From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: newsflash: images in rss entries are not displayed
Date: Tue, 09 Jun 2026 15:32:02 +0000
Message-ID: <529983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/529983
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Describe the bug

When selecting an rss entry with an image, the image is displayed as a placeholder:

https://github.com/user-attachments/assets/1ae3ca2b-799f-4d2e-9729-94d565b72b0b

I bisected the issue down to: first bad commit: [3a913a50eda4c69d54ad541eb44a33faab4f7fdd] newsflash: 5.0.0 -> 5.1.0

### Steps to reproduce

Note: when testing if the bug is still present, be extremely careful to wipe all the state of newsflash. I ended up using nixos-rebuild build-vm after removing ./nixos.qcow2 between each commit to be bisected.

- wipe all state of newsflash.
- open newsflash
- a window allows you to browse feeds: select xkcd
- select the first entry
- a placeholder is displayed instead of the comic

### Expected behaviour

the latest xkcd comic is displayed

### Screenshots

https://github.com/user-attachments/assets/aa3f89f4-aec0-4931-911e-edce59eca706

### Relevant log output
```console

```
### Additional context

- cannot reproduce with flatpak install
- bisected down to first bad commit: [3a913a50eda4c69d54ad541eb44a33faab4f7fdd] newsflash: 5.0.0 -> 5.1.0

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.0.10, NixOS, 26.05 (Yarara), 26.05beta1.705e9929918b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - channels(root): `"nixos-26.05, nixos-unstable"`
 - channels(symphorien): `"home-manager-23.11.tar.gz"`
 - nixpkgs: `/nix/store/xp5vxfv5q51y32kvm8fy7vcn9g6pjvrc-nixos-26.05/nixos`

### Notify maintainers

@kira-bruneau @Stunkymonkey @Aleksanaa @getchoo @michaelgrahamevans

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/529983
