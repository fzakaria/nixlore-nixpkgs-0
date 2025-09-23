From: "miangraham" <miangraham@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: dockerTools: pullImage of nixos/nix 2.28.5 or later fails with "not allowed to refer to other store paths"
Date: Tue, 23 Sep 2025 09:45:06 +0000
Message-ID: <445481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/445481
X-GitHub-Login: miangraham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

`pkgs.dockerTools.pullImage` breaks on the official Nix dockerhub image ([nixos/nix](https://hub.docker.com/r/nixos/nix)) version 2.28.5 or later. Nixpkgs 25.05 (b2a3852bd078e68dd2b3dfa8c00c67af1f0a7d20) fails with the error below. 

```console
error: fixed output derivation 'docker-image-nix-2.28.5.tar' is not allowed to refer to other store paths.
       You may need to use the 'unsafeDiscardReferences' derivation attribute, see the manual for more details.
```

Nixpkgs unstable successfully builds the same image digest, so it looks like something needed to support recent images may not have been backported.

### Steps to reproduce

Attempt to build this in 25.05 (hashes are for x86_64-linux):

```nix
pullImage {
  imageName = "nixos/nix";
  imageDigest = "sha256:e2bff159b88c242722022a273d3832a4392f01dba35b796204d852b89042526e";
  sha256 = "sha256-RCmQLIm3ZeJQQWt5eUvsjohW/wrsFPTvibzx8e2OyE0=";
  finalImageTag = "2.28.5";
  finalImageName = "nix";
}
```

Compare with the below which builds successfully:

```nix
pullImage {
  imageName = "nixos/nix";
  imageDigest = "sha256:85169a7ff4ac6928b70b15ced20c74770e07e8fbc7f97e92f64c1fca47ea9486";
  sha256 = "sha256-858VnvtLisD2DTDdoJXfVGl/SP3xOlwOJtVF7x9Pdbc=";
  finalImageTag = "2.28.4";
  finalImageName = "nix";
}
```

### Expected behaviour

`pullImage` should build successfully when used on official Nix images.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.47-xanmod1, NixOS, 25.05 (Warbler), 25.05.20250920.b2a3852`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.5`
 - nixpkgs: `/nix/store/gg9fmyvsizavv6x9srffip7kky023x07-source`

### Notify maintainers

@terlar @pineapplehunter

I don't see a maintainer list immediately so pinging some recent committers. If you know better names, please suggest. Thanks and sorry for the noise.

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
GitHub: https://github.com/NixOS/nixpkgs/issues/445481
