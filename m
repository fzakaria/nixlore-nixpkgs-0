From: "maevii" <maevii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: dockerTools.pullImage: digest of the final pulled image doesn't match `imageDigest`
Date: Tue, 14 Oct 2025 15:55:06 +0000
Message-ID: <451984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/451984
X-GitHub-Login: maevii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

Pulling any image using `pkgs.dockerTools.pullImage` produces a `.tar` file with a different digest than the one specified in the `imageDigest` attr.

This seems to be a problem with `skopeo copy docker://... docker-archive://...` in general, so fixing this would likely require completely changing how images are fetched.

### Steps to reproduce

This happens with all images, but for example:
```nix
pkgs.dockerTools.pullImage {
  imageName = "hello-world";
  finalImageTag = "linux";
  imageDigest = "sha256:53cc1017c16ab2500aa5b5367e7650dbe2f753651d88792af1b522e5af328352";
  hash = "sha256-JcfftYH8HgyUcGjiU3guRBoMbaUFLsLKKcyHHpEYmPQ=";
}
```
This creates `/nix/store/i4nzjqvry8irml6mvcsjhpq03dp0c7x2-docker-image-hello-world-linux.tar`, which has a digest of `sha256:1b44b5a3e06a9aae883e7bf25e45c100be0bb81a0e01b32de604f3ac44711634` (checking w/ [this method](https://stackoverflow.com/questions/74734063/get-the-digest-of-a-docker-tar-archive)).

Alternatively:
```sh
#! nix-shell -p skopeo jq
cd $(mktemp -d)
skopeo --insecure-policy copy docker://hello-world@sha256:53cc1017c16ab2500aa5b5367e7650dbe2f753651d88792af1b522e5af328352 docker-archive://$PWD/image.tar:hello-world:linux
tar xvf image.tar
cat manifest.json | jq '.[0].Config'
```

### Expected behaviour

Example should've produced an image with the digest `sha256:53cc1017c16ab2500aa5b5367e7650dbe2f753651d88792af1b522e5af328352`, as specified in the `pullImage` invocation.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

Ran into this while setting up an airgap-ish RKE2 environment where all images are specified in Nix (using #447847). Some deployments (like cilium's helm chart by default, or my renovate-managed woodpecker-ci pipelines) use images with a specific digest, which doesn't work since the nix-provided image digests don't match upstream ones.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.48, NixOS, 25.05 (Warbler), 25.05.20250920.b2a3852`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.5`
 - nixpkgs: `/nix/store/gg9fmyvsizavv6x9srffip7kky023x07-source`

### Notify maintainers

@NixOS/nix-team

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
GitHub: https://github.com/NixOS/nixpkgs/issues/451984
