From: "joseph-marques" <joseph-marques@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: sigil: fails to launch on aarch64-linux
Date: Wed, 23 Jul 2025 00:48:23 +0000
Message-ID: <427612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/427612
X-GitHub-Login: joseph-marques
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

After installing Sigil, launching it causes an error box to appear with the message that it can't find the lxml python package.

### Steps to reproduce

Install sigil, launch

### Expected behaviour

The app should launch and show the default "new project" view

### Screenshots

https://github.com/user-attachments/assets/59124c63-da86-42fc-b0f4-ec0361e5beaa

### Relevant log output
```console

```
### Additional context

I was able to fix this with a simple nixpkgs overlay
```
  (final: prev: {
      sigil = prev.sigil.overrideAttrs {
        installPhase = let
          python-with-packages = pkgs.python3.withPackages (pp:
            with pp; [
              lxml
            ]);
        in ''
          make install
          wrapProgram $out/bin/sigil --prefix PYTHONPATH : '${python-with-packages}/${python-with-packages.sitePackages}'
        '';
      };
    })
```
### System metadata

 - system: `"aarch64-linux"`
 - host os: `Linux 6.14.8-asahi, NixOS, 25.11 (Xantusia), 25.11.20250630.3016b4b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/h2bn031b0fj0ymv9v7bv5rcdjx58y2l9-source`

### Notify maintainers

@Prince213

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
GitHub: https://github.com/NixOS/nixpkgs/issues/427612
