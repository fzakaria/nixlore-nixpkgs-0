From: "Ramblurr" <Ramblurr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: babashka-unwrapped
Date: Mon, 07 Dec 2026 10:28:46 +0000
Message-ID: <598697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/598697
X-GitHub-Login: Ramblurr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (27.05)

### Steps to reproduce

1. Check out master after #595901 (graalvm-ce 25.5.5.0.3 -> 25.6.5.1), e.g. 9b6a1681302c.
2. `nix build .#babashka-unwrapped` on x86_64-linux.

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/355960888

### Relevant log output

```console
UserError$UserException: Missing static library symbol manifest /nix/store/...-glibc-2.44-57-static/lib/libutil.a.symbols for static library /nix/store/...-glibc-2.44-57-static/lib/libutil.a.
Caused by: java.lang.NullPointerException: Cannot invoke "...ImageSingletonsSupportImpl$HostedManagement.doLookup(...)"
Failed generating 'bb' after 8.7s.
```

### Additional context

GraalVM 25.6 wants a `.symbols` manifest next to each static library on `-H:CLibraryPath`. `buildGraalvm.nix` adds `${glibc.static}/lib`, which has none. The upstream tarball builds `bb` from the same jar, and fails the same way once `-H:CLibraryPath=${glibc.static}/lib` is added. So probably every native-image build in nixpkgs is affected.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.65, NixOS, 27.05 (Axolotl), 27.05pre-git`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Determinate Nix 3.24.3) 2.35.6`
 - nixpkgs: `/nix/store/msh2pqdhy6cdzm9w53dnvy04m0dbg1hk-source`



### Notify maintainers

@bennyandresen @hlolli @glittershark @ericdallo @bhougland18 @deejayem @DerGuteMoritz @jlesquembre
---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/598697
