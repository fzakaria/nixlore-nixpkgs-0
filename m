From: "WylieYYYY" <WylieYYYY@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: firefoxpwa: cannot touch 'is-packaged-app'
Date: Fri, 29 May 2026 19:15:34 +0000
Message-ID: <525683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/525683
X-GitHub-Login: WylieYYYY
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Beta (26.05)

### Describe the bug

The Firefox PWA package does not build if it has Librewolf as its Firefox runtime, building without the overlay works.

### Steps to reproduce

Build Firefox PWA with Librewolf as its Firefox runtime.
`nix-build --expr 'with import <nixpkgs> { overlays = [ (final: prev: { firefoxpwa-unwrapped = prev.firefoxpwa-unwrapped.override { firefoxRuntime = prev.librewolf-unwrapped; }; }) ]; }; firefoxpwa'`

### Expected behaviour

Build successfully

### Screenshots

_No response_

### Relevant log output
```console
> nix-build --expr 'with import <nixpkgs> { overlays = [ (final: prev: { firefoxpwa-unwrapped = prev.firefoxpwa-unwrapped.override { firefoxRuntime = prev.librewolf-unwrapped; }; }) ]; }; firefoxpwa'

this derivation will be built:
  /nix/store/3pkcybdrf19z98mzbpnvgp666dmjlh20-firefoxpwa-2.18.2.drv
building '/nix/store/3pkcybdrf19z98mzbpnvgp666dmjlh20-firefoxpwa-2.18.2.drv'...
structuredAttrs is enabled
touch: cannot touch '/nix/store/nmjamdri67jbh8qx370qznycbfv56ax3-firefoxpwa-2.18.2/lib/firefoxpwa/is-packaged-app': No such file or directory
error: Cannot build '/nix/store/3pkcybdrf19z98mzbpnvgp666dmjlh20-firefoxpwa-2.18.2.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/nmjamdri67jbh8qx370qznycbfv56ax3-firefoxpwa-2.18.2
       Last 2 log lines:
       > structuredAttrs is enabled
       > touch: cannot touch '/nix/store/nmjamdri67jbh8qx370qznycbfv56ax3-firefoxpwa-2.18.2/lib/firefoxpwa/is-packaged-app': No such file or directory
       For full logs, run:
         nix log /nix/store/3pkcybdrf19z98mzbpnvgp666dmjlh20-firefoxpwa-2.18.2.drv



> nix log /nix/store/3pkcybdrf19z98mzbpnvgp666dmjlh20-firefoxpwa-2.18.2.drv

structuredAttrs is enabled
touch: cannot touch '/nix/store/nmjamdri67jbh8qx370qznycbfv56ax3-firefoxpwa-2.18.2/lib/firefoxpwa/is-packaged-app': No such file or directory



> tree /nix/store/nmjamdri67jbh8qx370qznycbfv56ax3-firefoxpwa-2.18.2/lib
/nix/store/nmjamdri67jbh8qx370qznycbfv56ax3-firefoxpwa-2.18.2/lib
└── mozilla
    └── native-messaging-hosts
        └── firefoxpwa.json -> /nix/store/ipb3ba8j6xxnhb07xbyf2qbr4whsjwga-firefoxpwa-unwrapped-2.18.2/./lib/mozilla/native-messaging-hosts/firefoxpwa.json

3 directories, 1 file
```
### Additional context

The directory `/nix/store/nmjamdri67jbh8qx370qznycbfv56ax3-firefoxpwa-2.18.2/lib/firefoxpwa` does not exist when building, see the `tree` output.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.33, NixOS, 26.05 (Yarara), 26.05beta1.705e9929918b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - channels(root): `"nixos-26.05"`
 - channels(wylie): `""`
 - nixpkgs: `/nix/store/5hd4k8g2kgwvx3skc2m8f4hgn3p02v1v-nixos-26.05/nixos`

### Notify maintainers

@camillemndn @pasqui23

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
GitHub: https://github.com/NixOS/nixpkgs/issues/525683
