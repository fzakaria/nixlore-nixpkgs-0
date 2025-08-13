From: "Pleune" <Pleune@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: postgresql16Packages.pgvecto-rs with gcc.arch set
Date: Wed, 13 Aug 2025 01:40:56 +0000
Message-ID: <433251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/433251
X-GitHub-Login: Pleune
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

Try to build build with gcc.arch (`-march`) set to something, e.g. `alderlake`

### Can Hydra reproduce this build failure?

No, Hydra cannot reproduce this build failure.

### Link to Hydra build job

_No response_

### Relevant log output

```console
warning: c@0.0.0: ./src/f16.c:12:16: error: always_inline function '_mm512_set1_ph' requires target feature 'widekl', b>
warning: c@0.0.0:   __m512h xy = _mm512_set1_ph(0);
  . . . many more
```

### Additional context

Based on @ usamoi looking into this, it could be a clang bug that with the usage of `-march` combined with the `arch=` attribute. I think either we could mark as broken with gcc.arch is set and possible only for existing versions of clang. Or we could force compilation without `-march` set, but I was not able to figure out how to do this in my overlays.

I guess I see this as low priority because gcc.arch seems pretty niche. But, I still wanted to open this for documentation just in case someone else runs into the same thing

https://github.com/tensorchord/pgvecto.rs/issues/650#issuecomment-3179434478
https://github.com/llvm/llvm-project/issues/153199

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.87.2-microsoft-standard-WSL2, NixOS, 25.05 (Warbler), 25.05.20250409.f675531`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.1`
 - channels(root): `""`
 - nixpkgs: `/nix/store/zd0x43g1jcav0xy0k6q9pdhy3bvif77n-source`

### Notify maintainers


@diogotcorreia @esclear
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
GitHub: https://github.com/NixOS/nixpkgs/issues/433251
