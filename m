From: "code-instable" <code-instable@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: floorp-bin: fails to launch on aarch64-darwin
Date: Tue, 16 Sep 2025 09:47:30 +0000
Message-ID: <443380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/443380
X-GitHub-Login: code-instable
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

keypoints: 
- Quits/crashes at launch
- no error message
- error happens on both system-wide package and home manager package

The new floorp-bin package does build correctly however it quits immediately at launch (crash?) without providing any error message which makes it difficult to understand where the problem comes from.


### Steps to reproduce

configuration snippet used:
```nix
# home manager firefox module
programs.firefox = {
    enable = true;
    package = pkgs.floorp-bin;
};
```
```nix
# system-wide packages
environment.systemPackages = with pkgs; [
floorp-bin
]
```

launching the app using zsh (also happens when launching through the nix app trampolines):
```zsh
"/Applications/Nix Apps/Floorp.app/Contents/MacOS/floorp"
```

which yields:
```
zsh: killed     "/Applications/Nix Apps/Floorp.app/Contents/MacOS/floorp"
```

### Expected behaviour

start the program

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

System flake inspection of Floorp using nix-repl:

- home-manager:
```
(builtins.getFlake (builtins.toString ./.)).darwinConfigurations."darwin-macbook-air".config.home-manager.users.instable.programs.firefox
{
  configPath = "Library/Application Support/Firefox";
  darwinAppName = "Firefox";
  darwinDefaultsId = "org.mozilla.firefox.plist";
  enable = true;
  enableAdobeFlash = «error: The option `programs.firefox.enableAdobeFlash' can no longer be used since it's been removed. Support for this option has been removed.»;
  enableGnomeExtensions = false;
  enableGoogleTalk = «error: The option `programs.firefox.enableGoogleTalk' can no longer be used since it's been removed. Support for this option has been removed.»;
  enableIcedTea = «error: The option `programs.firefox.enableIcedTea' can no longer be used since it's been removed. Support for this option has been removed.»;
  extensions = «error: The option `programs.firefox.extensions' can no longer be used since it's been removed. Extensions are now managed per-profile. That is, change from

  programs.firefox.extensions = [ foo bar ];

to

  programs.firefox.profiles.myprofile.extensions.packages = [ foo bar ];»;
  finalPackage = «derivation /nix/store/v9cn7dwg6azz9ny38k8ic97szz47526l-floorp-bin-12.1.4.drv»;
  languagePacks = [ ... ];
  name = "Firefox";
  nativeMessagingHosts = [ ... ];
  package = «derivation /nix/store/v9cn7dwg6azz9ny38k8ic97szz47526l-floorp-bin-12.1.4.drv»;
  pkcs11Modules = [ ... ];
  policies = { ... };
  profileVersion = null;
  profiles = «repeated»;
  profilesPath = "Library/Application Support/Firefox/Profiles";
  release = "12.1.4";
  vendorPath = null;
  wrappedPackageName = "firefox";
}
```

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 24.6.0, macOS 15.6.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.28.5`
 - channels(root): `""`
 - nixpkgs: `/nix/store/xyylylpxjnms8qb7w3i3zbl98b091j1m-source`

### Are you using nix-darwin?

Yes, I am using nix-darwin.

### Notify maintainers

@christoph-heiss 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+darwin%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/443380
