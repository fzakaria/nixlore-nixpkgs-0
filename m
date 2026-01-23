From: "jcaesar" <jcaesar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: osmctools
Date: Fri, 23 Jan 2026 04:33:50 +0000
Message-ID: <482921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/482921
X-GitHub-Login: jcaesar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

`nix build github:NixOS/nixpkgs/bc6db3ae0e065e91e1283d5efe4a589519d16c1d#legacyPackages.x86_64-linux.osmctools`

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/317884481/nixlog/2

### Relevant log output

```console
osmctools> gcc -DHAVE_CONFIG_H -I. -I../include     -g -O2 -c -o osmconvert.o osmconvert.c
osmctools> osmconvert.c:474:15: error: cannot use keyword 'false' as enumeration constant
osmctools>   474 | typedef enum {false= 0,true= 1} bool;
osmctools>       |               ^~~~~
osmctools> osmconvert.c:474:15: note: 'false' is a keyword with '-std=c23' onwards
osmctools> osmconvert.c:474:33: error: expected ';', identifier or '(' before 'bool'
osmctools>   474 | typedef enum {false= 0,true= 1} bool;
osmctools>       |                                 ^~~~
osmctools> osmconvert.c:474:33: warning: useless type name in empty declaration
```

### Additional context

~~I thought this would be a rather trivial "add `NIX_CFLAGS_COMPILE=-std=c11`" or so, but it fails with the next error after that.~~
I must be tired… PR opened.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.17.9, NixOS, 26.05 (Yarara), j_573f019_20251129075701`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - nixpkgs: `/nix/store/zbmyxxa075f9y2hzvdarwd5s1zivk6km-source`

### Notify maintainers

@sikmir 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [ ] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/482921
