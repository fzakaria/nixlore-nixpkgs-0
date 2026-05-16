From: "dyfrgi" <dyfrgi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gamescope: blurry when used with native resolution
Date: Sat, 16 May 2026 21:43:59 +0000
Message-ID: <521103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/521103
X-GitHub-Login: dyfrgi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

When run with the same input and output resolution, the output is blurry.

### Steps to reproduce

In Steam, pick a game, right click properties, set the launch options to:
`gamescope -W 1920 -H 1080 -w 1920 -h 1080 -- %command%`

### Expected behaviour

not blurry

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

This seems to be due to some floating point error as, based on the upstream reports, it's fixed by disabling -ffast-math and possibly by -O3 in clang. https://github.com/ValveSoftware/gamescope/issues/1493 and https://github.com/ValveSoftware/gamescope/issues/1622 are some related issues.

There are two known fixes. The first is to set CFLAGS to include -fno-fast-math for this build. The second is this PR: https://github.com/ValveSoftware/gamescope/pull/1494 which reduces the number of files built with -ffast-math to only some color libraries. I haven't seen any reports of performance issues with just disabling it globally but I assume that the author of that PR had a reason to keep it.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.28, NixOS, 26.05 (Yarara), 26.05.20260510.da5ad66`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - nixpkgs: `/nix/store/vp1i814m5cqfzh22bl76s1k9bc8iikkv-source`

### Notify maintainers

@PedroHLC @Scrumplex @zhaofengli @K900 @Gliczy

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/521103
