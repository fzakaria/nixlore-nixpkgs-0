From: "svistoi" <svistoi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: immich
Date: Tue, 12 Aug 2025 08:08:23 +0000
Message-ID: <433024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/433024
X-GitHub-Login: svistoi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

`nix build github:nixos/nixpkgs?ref=e989c235225cf5a17f9142ec9fab4ec6fcc8c2b6#legacyPackages.x86_64-linux.immich`

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/305006431

### Relevant log output

```console
error: hash mismatch in fixed-output derivation '/nix/store/6j570h5ilff9kmwm17y1dmyll621nf53-immich-geodata.drv':
         specified: sha256-jfC/FgfeSz1tdtYc1EqQ/HJw5LlYQSyGntPuXv24JVY=
            got:    sha256-1ZvFkaNdG5s25YwP5CsblvIFT4rlvNrCBiPNR+lAPTQ=
error: 1 dependencies of derivation '/nix/store/jpaair6wgj9d3kj4ywwq5ricla9mjd5d-immich-1.137.3.drv' failed to build
```

### Additional context

The dependency hash changed, I'm not sure how http://archive.org/wayback/available?url=http://download.geonames.org/export/dump/cities500.zip gets released.

I do plan to put up a PR fix of updating the SHA and timestamp of geodata.  I don't have enough context to offer longer term solution.



### System metadata

```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.16.0, NixOS, 25.11 (Xantusia), 25.11.20250811.59ca61e`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.28.4`
 - nixpkgs: `/nix/store/qdpngwc9f0rr4ph265nwwz4hmfq8xjz9-source`
```

### Notify maintainers

@dotlambda
@jvanbruegge
@Scrumplex
@titaniumtown

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/433024
