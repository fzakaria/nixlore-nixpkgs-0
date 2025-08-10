From: "dfarmer" <dfarmer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mathematica: Local docs not installed
Date: Sun, 10 Aug 2025 05:23:46 +0000
Message-ID: <432438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/432438
X-GitHub-Login: dfarmer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

After overriding the installer as the comment suggests in mathematica/default.nix I was able to successfully install Mathematica and it works -- but the local docs don't come up (the help browser is available but none of the links work). The installer I used does include the local docs. I see in the nix expressions there is some checks for webdocs vs local but it seems webdocs defaults to false so it seems like it should have worked?

### Steps to reproduce

I created a mathematica.nix like this 

```nix
{
  config,
  lib,
  pkgs,
  ...
}:

let
  my_mathematica = pkgs.mathematica.override {
    cudaSupport = true;
    source = pkgs.requireFile {
      name = "Wolfram_14.3.0_LIN_Bndl.sh";
      # Get this hash via a command similar to this:
      # nix-store --query --hash \
      # $(nix store add-path Mathematica_XX.X.X_BNDL_LINUX.sh --name 'Mathematica_XX.X.X_BNDL_LINUX.sh')
      sha256 = "0zgl62wmrsrsza7835sl8jri8imwvlqcb303n9qpyayspjaqhhnb";
      message = ''
        Your override for Mathematica includes a different src for the installer,
        and it is missing.
      '';
      hashMode = "recursive";
    };
  };
in
{
  environment.systemPackages = [ my_mathematica ];
}
```

nixos-rebuild switch and then launch Mathematica. Click "Help" > "Wolfram Documentation" then click any topic. It should open a documentation page but instead nothing happens.

### Expected behaviour

Clicking any topic from the "Wolfram Documentation browser" should open the help page. 

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.41, NixOS, 25.05 (Warbler), 25.05.20250804.ce01dae`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - channels(root): `"nixos-25.05, nixos-unstable"`
 - nixpkgs: `/nix/store/5jrv34dcsm9zjl666ann69sw5k4rv30w-source`


### Notify maintainers


@herberteuler @rafaelrc7 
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
GitHub: https://github.com/NixOS/nixpkgs/issues/432438
