From: "fdinel" <fdinel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: kdePackages.kdenlive: Settings schema 'org.gtk.Settings.FileChooser' is not installed
Date: Wed, 10 Dec 2025 05:22:22 +0000
Message-ID: <469503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/469503
X-GitHub-Login: fdinel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

Popping the file chooser window makes the application crash. Seems to be related to #467263, #466563, #466765, #467783 and maybe others.

Seems to be related to XDG_DATA_DIRS environment variable missing entries to gsettings schemas. #466563 provides a workaround.

Fix seems to be adding a dependency to `wrapGAppsNoGuiHook` or similar, as shown here #467642.

### Steps to reproduce

1. Start the app
2. Try to save the project using menu item File->Save

### Expected behaviour

Should not crash and should pop a file chooser.

### Screenshots

_No response_

### Relevant log output

```console
GLib-GIO-ERROR **: 20:56:16.599: Settings schema 'org.gtk.Settings.FileChooser' is not installed
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.60, NixOS, 25.11 (Xantusia), 25.11.1056.d9bc5c7dceb3`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - channels(root): `"nixos-25.11, nixos-unstable"`
 - nixpkgs: `/nix/store/parqzhqj7nq9kp04n8mfj7pqvfxzvixg-nixos-25.11/nixos`

### Notify maintainers

@ttuegel @FRidh @K900 @LunNova @NickCao @SCOTT-HAMILTON @SuperSandro2000 @bkchr @ilya-fedin @mjm @nyanloutre @peterhoeg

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
GitHub: https://github.com/NixOS/nixpkgs/issues/469503
