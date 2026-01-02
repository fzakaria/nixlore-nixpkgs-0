From: "induras" <induras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: pasystray
Date: Fri, 02 Jan 2026 09:31:32 +0000
Message-ID: <476184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/476184
X-GitHub-Login: induras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

GCC15 update broke pasystray build
Has been fixed in upstream with:
[Upstream Patch](https://github.com/christophgysin/pasystray/commit/9883809c7956471cf085ae90af4a9831c1234417)

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/318075685

### Relevant log output

```console
pasystray.c: In function 'main':
pasystray.c:54:5: error: too many arguments to function 'init'; expected 0, have 1
   54 |     init(&settings);
      |     ^~~~ ~~~~~~~~~
In file included from pasystray.c:25:
pasystray.h:25:6: note: declared here
   25 | void init();
      |      ^~~~
pasystray.c:56:5: error: too many arguments to function 'destroy'; expected 0, have 1
   56 |     destroy(&settings);
      |     ^~~~~~~ ~~~~~~~~~
pasystray.h:27:6: note: declared here
   27 | void destroy();
      |      ^~~~~~~
pasystray.c: At top level:
pasystray.c:61:6: error: conflicting types for 'init'; have 'void(settings_t *)' {aka 'void(struct settings_t_ *)'}
   61 | void init(settings_t* settings)
      |      ^~~~
pasystray.h:25:6: note: previous declaration of 'init' with type 'void(void)'
   25 | void init();
      |      ^~~~
pasystray.c:90:6: error: conflicting types for 'destroy'; have 'void(settings_t *)' {aka 'void(struct settings_t_ *)'}
   90 | void destroy(settings_t* settings)
      |      ^~~~~~~
pasystray.h:27:6: note: previous declaration of 'destroy' with type 'void(void)'
   27 | void destroy();
      |      ^~~~~~~
make[2]: *** [Makefile:590: pasystray-pasystray.o] Error 1
make[2]: Leaving directory '/build/source/src'
make[1]: *** [Makefile:394: all] Error 2
make[1]: Leaving directory '/build/source/src'
make: *** [Makefile:553: all-recursive] Error 1
```

### Additional context

Related: #475479 

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.1-zen1, NixOS, 26.05 (Yarara), 26.05.20251218.c6245e8`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2+1`
 - nixpkgs: `/nix/store/24b29jfv23y9mh5ib7a5yljcgm0n65kw-source`

### Notify maintainers

@exlevan @kamilchm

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
GitHub: https://github.com/NixOS/nixpkgs/issues/476184
