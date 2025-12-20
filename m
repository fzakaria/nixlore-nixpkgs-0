From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python3Packages.spotifyaio: incorrect version in manifest
Date: Sat, 20 Dec 2025 15:09:56 +0000
Message-ID: <472727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/472727
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

I'm trying to use spotifyaio as a dependency for spotcast: https://github.com/diogotcorreia/dotfiles/blob/3f4ad98f4258843d3d13aee11622faea18ffea35/packages/spotcast.nix#L21

However, I'm getting the following build error:
```
       > Checking manifests ./custom_components/spotcast/manifest.json
       >   - spotifyaio>=0.8.8 not satisfied by version 0.2.0
```

which is obviously wrong because spotifyaio is at 1.0.0 in nixpkgs.

This seems to be because of a [wrong version in pyproject](https://github.com/joostlek/python-spotify/issues/718), but upstream will not fix it so the derivation needs to be adjusted.

### Steps to reproduce

To verify the version is wrong, run this in a nixos-rebuild repl to get the package out dir:

```
nix-repl> :b config.services.home-assistant.package.python.pkgs.spotifyaio

This derivation produced the following outputs:
  dist -> /nix/store/8w117ar2yq0ji9549ixk36lkvw82zpm0-python3.13-spotifyaio-1.0.0-dist
  out -> /nix/store/z764y95g2g6fd2amcnzallx770q27vbd-python3.13-spotifyaio-1.0.0
```

Then check that `/nix/store/z764y95g2g6fd2amcnzallx770q27vbd-python3.13-spotifyaio-1.0.0/lib/python3.13/site-packages/spotifyaio-0.2.0.dist-info` exists

### Expected behaviour

The version of the package should match the version of the wheel

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

I have reported this upstream, but it seems like we are going to have to fix it here: https://github.com/joostlek/python-spotify/issues/718

(system metadata below is incomplete because I'm using flakes with an unstable overlay)

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.62, NixOS, 25.11 (Xantusia), 25.11.20251213.28bb483`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - nixpkgs: `/nix/store/iw28mqm7gwayj2apv2jqdi95mpsrrjzx-source`

### Notify maintainers

@fabaff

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
GitHub: https://github.com/NixOS/nixpkgs/issues/472727
