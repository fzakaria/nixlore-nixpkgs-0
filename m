From: "Atemo-C" <Atemo-C@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mediawriter: Lacking QML paths for proper KDE/Qt integration
Date: Sun, 29 Nov 2026 13:09:16 +0000
Message-ID: <595030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/595030
X-GitHub-Login: Atemo-C
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (27.05)

### Describe the bug

When applying the Breeze theme to all of my programs on a new NixOS configuration, I noticed that Fedora Media Writer still uses Fusion. I noticed that it complained about missing libraries as I tried to force Breeze on it, and so I manually hunted them down and added them until it all worked fully.

What I have is the following package override:
```nix
{ config, lib, pkgs, ... }: {
	nixpkgs.overlays = [
		(final: prev: {
			mediawriter = prev.mediawriter.overrideAttrs (old: {
				qtWrapperArgs = (old.qtWrapperArgs or []) ++ [
					"--prefix"
					"QML_IMPORT_PATH"
					":"
					(final.lib.makeSearchPath "lib/qt-6/qml" [
						final.kdePackages.kirigami.passthru.unwrapped
						final.kdePackages.qqc2-desktop-style
						final.kdePackages.sonnet
					])
				];
			});
		})
	];
}
```
I am unsure if this is the right way to do it, but during my testing, this is what gave me the best result, with Fedora Media Writer now respecting the Breeze theme and other Qt theme settings much better than before.

If it can help, I am also not using the KDE Plasma desktop environment, but the Niri Wayland compositor, so I can confirm that it also works outside KDE Plasma.

The following should apply the Breeze Dark theme to Qt programs on a standard NixOS system:
```nix
{ ... }: {
	qt = {
		enable = true;
		style = "breeze";
		platformTheme = "kde";
	};

	environment.pathsToLink = [ "/share/color-schemes" ];

	systemd.user.tmpfiles.users.<name>.rules = [
		"L+ %h/.config/kdeglobals - - - - /run/current-system/sw/share/color-schemes/BreezeDark.colors"
	];
}
```
### Steps to reproduce

- Use Breeze Qt theming, or other relevant Qt theming supported
- Notice that Fedora Media Writer is still using Fusion

### Minimal reproducer
```nix

```
### Expected behaviour

Fedora Media Writer can read the files that it needs to and look as it is expected to.

### Screenshots

https://github.com/user-attachments/assets/a2716d2f-e9a5-45f8-9a3e-09ef85a50d5f

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.3.6-zen1, NixOS, 27.05 (Axolotl), 27.05pre1131287.78cc855faf43`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.35.6`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/3jpk75apll56qzl2yc1x12byhgar31nz-nixos/nixos`

### Notify maintainers

@fabaff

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
GitHub: https://github.com/NixOS/nixpkgs/issues/595030
