From: "jonhoo" <jonhoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: exactaudiocopy: metadata plugins do not work without .NET 4.8
Date: Tue, 15 Sep 2026 13:44:17 +0000
Message-ID: <563588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/563588
X-GitHub-Login: jonhoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

As per <https://aur.archlinux.org/packages/exact-audio-copy#comment-1024970> and <https://appdb.winehq.org/objectManager.php?sClass=version&iId=42275#testdata>, the EAC metadata plugins (like CTDB) do not work unless `dotnet48` is added to the Wineprefix that EAC runs from. You can see [the Arch Linux AUR do this through `winetricks` here](https://aur.archlinux.org/cgit/aur.git/tree/PKGBUILD?h=exact-audio-copy&id=ff7d11d8c4fc9545af38305ea3547d0ac967bac8#n41). Also note that `WINEDLLOVERRIDES="mscoree="` then needs to only be set for the `winetricks` and _not_ for the execution of Wine itself as per [this AUR comment](https://aur.archlinux.org/packages/exact-audio-copy#comment-1083406).

### Steps to reproduce

1. Launch EAC
2. Observe that when trying to get metadata for a disk, you do not have CTDB as a selectable source

### Expected behaviour

CTDB shows up in the metadata provider list

### System metadata
```
 - system: `"x86_64-linux"`
 - host os: `Linux 7.2.2-arch1-1, Arch Linux, noversion, rolling`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.35.2`
 - channels(root): `"nixos-26.05-26.05, nixpkgs"`
 - nixpkgs: `/nix/store/7020iwpdax51d25nd0nkzlqaklql63bq-nixpkgs/nixpkgs`
```
### Additional context

Not getting metadata isn't just an issue for populating artist/track title, but also for getting CTDB verification lines in the log.

I don't think this is testable/observable without having a CD in a drive 🤔 Maybe by opening the Metadata options menu and seeing whether it's even possible to select any of the other metadata providers than the built-in one?

I'm not quite sure whether there's any precedence in nixpkgs to have a package install things from winetricks into a Wineprefix, but a quick search did show me

https://github.com/NixOS/nixpkgs/blob/9f9d9282b80095a12a89a718b8db22d870d4698d/pkgs/by-name/vt/vtfedit/vtfedit.bash#L18

which does pretty much exactly what the AUR package does.

### Notify maintainers

@brendanreis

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
GitHub: https://github.com/NixOS/nixpkgs/issues/563588
