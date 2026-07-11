From: "pcressant" <pcressant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: BRLTTY: missing Polkit support prevents Orca from using BRLAPI
Date: Sat, 11 Jul 2026 14:08:06 +0000
Message-ID: <540757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/540757
X-GitHub-Login: pcressant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

Please select a version.

### Describe the bug

When BRLTTY is enabled on a GNOME desktop, Orca has speech but no braille output because it cannot connect to BRLAPI.

### Steps to reproduce

1. Enable BRLTTY:

```nix
services.brltty.enable = true;
```

2. Rebuild the system.
3. Log into a GNOME session.
4. Start Orca with a supported braille display connected.



### Expected behaviour

Orca should connect to BRLTTY through BRLAPI and provide braille output.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

Rebuilding BRLTTY with only the following overlay restores braille support:

```nix
final: prev: {
  brltty = prev.brltty.overrideAttrs (old: {
    buildInputs = (old.buildInputs or []) ++ [ final.polkit ];
  });


### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.38, NixOS, 26.05 (Yarara), 26.05.20260708.74cc63f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - nixpkgs: `/nix/store/5qw3x95j9knvxpadiw4ichgzcr44dq2q-source`
 

### Notify maintainers

@bramd 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/540757
