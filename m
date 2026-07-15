From: "srd424" <srd424@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: vivaldi: 26.05 8.1.4087.48 undefined symbol: av_dynamic_hdr_smpte2094_app5_to_t35
Date: Wed, 15 Jul 2026 16:14:47 +0000
Message-ID: <542284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/542284
X-GitHub-Login: srd424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Describe the bug

Vivaldi 8.1.4087.48 backported to 26.05 fails to start:
`/nix/store/2vybfvn4qc18v5mhlr9k07nd4n31m16j-vivaldi-8.1.4087.48/bin/.vivaldi-wrapped: symbol lookup error: /nix/store/2vybfvn4qc18v5mhlr9k07nd4n31m16j-vivaldi-8.1.4087.48/bin/.vivaldi-wrapped: undefined symbol: av_dynamic_hdr_smpte2094_app5_to_t35`

### Steps to reproduce

Simply attempt to start vivaldi; I used nixpkgs commit [8eeec934](https://github.com/NixOS/nixpkgs/commits/8eeec934ae0dbeca3d7868c059568a65c08b2fc3).

### Expected behaviour

Vivaldi should start.

### Screenshots

_No response_

### Relevant log output

```console
+ exec /home/steved/.nix-profile/bin/vivaldi
/nix/store/2vybfvn4qc18v5mhlr9k07nd4n31m16j-vivaldi-8.1.4087.48/bin/.vivaldi-wrapped: symbol lookup error: /nix/store/2vybfvn4qc18v5mhlr9k07nd4n31m16j-vivaldi-8.1.4087.48/bin/.vivaldi-wrapped: undefined symbol: av_dynamic_hdr_smpte2094_app5_to_t35
```

### Additional context

Alpine and Chimera seem to have included this patch to chromium:
https://codeberg.org/selfisekai/copium/compare/149.0..150.0#diff-29ab796cde66e8f2a0db6938397e4e47a45b05cb

See
https://gitlab.alpinelinux.org/alpine/aports/-/commit/acfa96a07abe096352993c776ada407df8e0a708
https://git.omada.cafe/chimera-linux/cports/commit/f80d1a350a472039e54ea268b6873abdc137c6fe#diff-d4559ee83d4a55cc452c33eab18e4b6951acf6d6

Not sure how this helps us with Vivaldi though given it's a pre-compiled binary :( Pulling vivaldi from unstable is the obvious work-around for end users. Does anyone know if ffmpeg are likely to cut a release soon, and if that could be justifiably backported to 26.05?

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.0.0-27-generic, Ubuntu, 26.04 LTS (Resolute Raccoon), nobuild`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - nixpkgs: `/nix/store/3p306srz83h9z9v0ma9xcxb8y8cdxkxj-source`


### Notify maintainers

@marcusramberg @max06 @wineee 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/542284
