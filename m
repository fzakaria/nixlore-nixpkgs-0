From: "chrispouliot" <chrispouliot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gnome-contacts: avatars fail to load unless glycin-loaders is installed
Date: Mon, 06 Jul 2026 20:02:18 +0000
Message-ID: <539061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/539061
X-GitHub-Login: chrispouliot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

## Description

GNOME Contacts fails to render contact avatars on NixOS unless `glycin-loaders`
is installed separately.

The avatars are present in Evolution Data Server and exposed through folks. In
my case CardDAV contact photos were cached by EDS as local `file://` photo files,
and folks exposes them as avatars. However, GNOME Contacts failed to render them
because glycin had no image loaders configured.

Installing `pkgs.glycin-loaders` fixed the issue.

## Error log

Running `gnome-contacts` from a terminal showed:

```text
gnome-contacts-WARNING **: contacts-avatar.vala:138:
Couldn't load avatar of 'example asd': No image loaders are configured.
You might need to install a package like glycin-loaders.
Used config: Config {
    image_loader: {},
    image_editor: {},
}
```

### Workaround

Adding this to my NixOS config fixes avatar loading:
```
environment.systemPackages = with pkgs; [
  glycin-loaders
];
```

### Expected behavior

gnome-contacts should be able to render avatars without users manually adding
glycin-loaders to environment.systemPackages.

This is a suspected packaging issue

gnome-contacts uses glycin to decode avatars. The package appears to have the
glycin library available, but the image loaders are not available/discoverable at
runtime unless glycin-loaders is installed separately.

So gnome-contacts may need glycin-loaders as a runtime dependency, or it may
need to be wrapped so glycin can discover the loader configuration.

### Steps to reproduce

Load avatars that have saved file paths in EDS. Launch gnome-contacts with `G_MESSAGES_DEBUG=all gnome-contacts` from the terminal. Notice avatars / photos won't load from locally cached EDS files.

### Expected behaviour

Photos are rendered, glycin-loaders are present without requiring manual pkgs install

### Screenshots

_No response_

### Relevant log output

```console
(gnome-contacts:647787): gnome-contacts-WARNING **: 12:51:25.798: contacts-avatar.vala:138: Couldn't load avatar of 'Test Example': No image loaders are configured. You might need to install a package like glycin-loaders.
Used config: Config {
    image_loader: {},
    image_editor: {},
}
```

### Additional context

_No response_

### System metadata

```
 - system: `"x86_64-linux"`
 - host os: `Linux 7.0.12-cachyos, NixOS, 26.11 (Zokor), 26.11.20260702.6517942`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - nixpkgs: `/nix/store/wlk9a5827bc2pdqisypjkgcv5j72xia8-source`
```

### Notify maintainers

@jtojnar 
@bobby285271 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/539061
