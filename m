From: "ethwin-git" <ethwin-git@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: edmarketconnector: No options to choose from in the file menu
Date: Mon, 09 Nov 2026 02:07:13 +0000
Message-ID: <585220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/585220
X-GitHub-Login: ethwin-git
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

The File menu in EDMC does not have options to choose from.

### Steps to reproduce

1. Run the unstable version of edmarketconnector. Given below
```
nix run github:NixOS/nixpkgs/f9a75f41be3a74eab55d3a7679d34ad6cc0da977#edmarketconnector
```
2. In EDMC, click the File Menu.

### Minimal reproducer
```nix
{
  inputs.nixpkgs.url = "github:NixOS/nixpkgs/f9a75f41be3a74eab55d3a7679d34ad6cc0da977";

  outputs =
    { nixpkgs, ... }:
    let
      system = "x86_64-linux";
      pkgs = nixpkgs.legacyPackages.${system};
    in
    {
      packages.${system}.default = pkgs.edmarketconnector;
    };
}

Command that triggers it is: nix run .
```
### Expected behaviour

File menu should have Status, Save Raw Data..., and Settings options.

### Screenshots

https://github.com/user-attachments/assets/dbfe60aa-c180-473b-a4f5-6a4cf9b744a8

### Relevant log output
```console

```
### Additional context

- EDMC 6.1.2+UNKNOWN in both builds.
- Unstable (broken): Python 3.14.8 with Tk 9.0.4, revision f9a75f41be3a74eab55d3a7679d34ad6cc0da977.
- Stable (works): Python 3.13.17 with Tk 8.6.16, revision c56a87d8e41ce69bd2af57eb35dcc117a9dfca33 (nixos-26.05).
- Suspected cause: Tk 9 compatibility, which I haven’t confirmed.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.59, NixOS, 26.11 (Zokor), 26.11.20261105.f9a75f4`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.9`
 - nixpkgs: `/nix/store/4rwf9a42lpij7vhpwxjz8nzb3cpkf4zx-source`

### Notify maintainers

@jiriks74
@ToasterUwU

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
GitHub: https://github.com/NixOS/nixpkgs/issues/585220
