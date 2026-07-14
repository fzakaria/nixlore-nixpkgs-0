From: "carterworks" <carterworks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: brave: app bundle cannot access its profile when launched through LaunchServices on macOS 27
Date: Tue, 14 Jul 2026 16:35:38 +0000
Message-ID: <541861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/541861
X-GitHub-Login: carterworks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

The `brave` package’s macOS app bundle does not launch successfully through LaunchServices on macOS 27.

Brave 1.92.139 is installed declaratively through nix-darwin:

```nix
environment.systemPackages = with pkgs; [
  brave
];
```
  
nix-darwin exposes the bundle at:

`/Applications/Nix Apps/Brave Browser.app`

Launching it through LaunchServices does not open a usable browser:

`open "/Applications/Nix Apps/Brave Browser.app"`

(with no console output)

However, the `brave` command-line wrapper (aka `/run/current-system/sw/bin/brave` and `/nix/store/nnwkhra81jjhfzgdcabmf43jl805b829-brave-1.92.139/bin/brave*`) works.

It seems like the code signing is to blame. The bundle is adhoc signed

```
$ codesign -dv --verbose=4 "/Applications/Nix Apps/Brave Browser.app"
Signature=adhoc
Info.plist=not bound
TeamIdentifier=not set
Sealed Resources=none
```

but the verification fails

```
$ codesign --verify --deep --strict --verbose=4 "/Applications/Nix Apps/Brave Browser.app"
/Applications/Nix Apps/Brave Browser.app: code has no resources but signature indicates they must be present

$ spctl --assess --type execute --verbose=4 "/Applications/Nix Apps/Brave Browser.app"
/Applications/Nix Apps/Brave Browser.app: code has no resources but signature indicates they must be present
```

this might be because of [the new SIP protections in macOS 27](https://developer.apple.com/documentation/macos-release-notes/macos-27-release-notes#System-Integrity-Protection).

#535123 also has run into this issue with Firefox.

As suggested in that thread, I tried opening Brave with a temporary profile.

```
open -n "/Applications/Nix Apps/Brave Browser.app" --args --user-data-dir=`mktemp -d /tmp/brave-profile.XXXXXX`
```

That works (without any profile data, of course).

### Steps to reproduce

1. Install Brave through nix-darwin and apply new generation
2. Launch Brave

### Expected behaviour

Brave window opens.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 27.0.0, macOS 27.0`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.34.8`
 - channels(cmcbride): `"darwin, nixpkgs"`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/store/lhdwxcz2dysbx800rmpd1gzsapjp65z5-nixpkgs/nixpkgs`

### Are you using nix-darwin?

Yes, I am using nix-darwin.

### Notify maintainers

@uskudnik @JeffLabonte @nasirhm @buckley310

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+darwin%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/541861
