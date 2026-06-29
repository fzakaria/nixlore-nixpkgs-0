From: "RaphaelTarita" <RaphaelTarita@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: podman: version mismatch with netavark/aardvark-dns in nixpkgs
Date: Mon, 29 Jun 2026 17:17:56 +0000
Message-ID: <536732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/536732
X-GitHub-Login: RaphaelTarita
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

I'm guessing this is related to the proceedings of #489717

I am on unstable, and it seems that the most recent changes have potentially broken container DNS, or atleast there is an officially unsupported version matching. As of right now, nixpkgs has

- `podman` v5.8.3
- `netavark` v2.0.0
- `aardvark-dns` v2.0.0

According to the [release notes of the 2.0.0 netavark release](https://github.com/containers/netavark/releases/tag/v2.0.0), "It is required for podman 6.0 and buildah 1.44 and only supported to be used with them together. Packagers need to ensure they update the versions in sync.". So atleast officially, podman version 5.8.3 does not support netavark/aardvark-dns version 2.0.0.

I am experiencing problems with the DNS (aardvark) not being reachable from within containers (but it is working from the host). This could also be related to firewall rules, but it's hard to say in the current state where a version mismatch could just as well explain the problem. 

So the two options would be to upgrade podman in nixpkgs to 6.0.0 right away, or to downgrade podman (v5.8.3)'s dependencies on `netavark` and `aardvark-dns` to a version prior to 2.0.0.

### Steps to reproduce

Not really any reproduction besides looking at the version numbers, for example via

- `nix-shell -p podman` > `podman --version`
- `nix-shell -p netavark` > `netavark --version`
- `nix-shell -p aardvark-dns` > `aardvark-dns --version`

### Expected behaviour

I would expect the versions of `podman` and `netavark`/`aardvark-dns` to be matched correctly by default, without manual version pinning.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.36, NixOS, 26.11 (Zokor), 26.11pre1022855.e73de5be04e0`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/fhzxfsn1qknfgp5kkx8d46cmc042gfj2-nixos/nixos`
```

### Notify maintainers

@saschagrunert @vdemeester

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
GitHub: https://github.com/NixOS/nixpkgs/issues/536732
