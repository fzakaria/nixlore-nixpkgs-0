From: "0n-s" <0n-s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: global
Date: Tue, 03 Mar 2026 12:30:51 +0000
Message-ID: <496198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/496198
X-GitHub-Login: 0n-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

`nix build nixpkgs#global`

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/322113707

### Relevant log output

```console
gcc -DHAVE_CONFIG_H -I. -I..  -I../libparser -I/nix/store/p6qzbxy27bxbzxjzjrw168zkkrazxbql-libtool-2.5.4/include -I../libutil -I../libdb -I../libglibc -I../libutil -DSQLITE_THREADSAFE=0 -DSQLITE_OMIT_LOAD_EXTENSION   -g -O2 -c -o db.o db.c
db.c: In function '__dbpanic':
db.c:92:18: error: assignment to 'int (*)(const struct __db *, const DBT *, u_int)' {aka 'int (*)(const struct __db *, const DBT *, unsigned int)'} from incompatible pointer type 'int (*)(void)' [-Wincompatible-pointer-types]
   92 |         dbp->del = (int (*)())__dberr;
      |                  ^
db.c:78:1: note: '__dberr' declared here
   78 | __dberr(void)
      | ^~~~~~~
db.c:93:17: error: assignment to 'int (*)(const struct __db *)' from incompatible pointer type 'int (*)(void)' [-Wincompatible-pointer-types]
   93 |         dbp->fd = (int (*)())__dberr;
      |                 ^
db.c:78:1: note: '__dberr' declared here
   78 | __dberr(void)
      | ^~~~~~~
db.c:94:18: error: assignment to 'int (*)(const struct __db *, const DBT *, DBT *, u_int)' {aka 'int (*)(const struct __db *, const DBT *, DBT *, unsigned int)'} from incompatible pointer type 'int (*)(void)' [-Wincompatible-pointer-types]
   94 |         dbp->get = (int (*)())__dberr;
      |                  ^
db.c:78:1: note: '__dberr' declared here
   78 | __dberr(void)
      | ^~~~~~~
db.c:95:18: error: assignment to 'int (*)(const struct __db *, DBT *, const DBT *, u_int)' {aka 'int (*)(const struct __db *, DBT *, const DBT *, unsigned int)'} from incompatible pointer type 'int (*)(void)' [-Wincompatible-pointer-types]
   95 |         dbp->put = (int (*)())__dberr;
      |                  ^
db.c:78:1: note: '__dberr' declared here
   78 | __dberr(void)
      | ^~~~~~~
db.c:96:18: error: assignment to 'int (*)(const struct __db *, DBT *, DBT *, u_int)' {aka 'int (*)(const struct __db *, DBT *, DBT *, unsigned int)'} from incompatible pointer type 'int (*)(void)' [-Wincompatible-pointer-types]
   96 |         dbp->seq = (int (*)())__dberr;
      |                  ^
db.c:78:1: note: '__dberr' declared here
   78 | __dberr(void)
      | ^~~~~~~
db.c:97:19: error: assignment to 'int (*)(const struct __db *, u_int)' {aka 'int (*)(const struct __db *, unsigned int)'} from incompatible pointer type 'int (*)(void)' [-Wincompatible-pointer-types]
   97 |         dbp->sync = (int (*)())__dberr;
      |                   ^
db.c:78:1: note: '__dberr' declared here
   78 | __dberr(void)
      | ^~~~~~~
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.19.5, NixOS, 26.05 (Yarara), 26.05pre956934.cf59864ef8aa`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.3`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/m8nkiqyzx6wyrxbs06wd3g8nidzvarqi-nixos/nixos`

### Notify maintainers

@pSub @peterhoeg

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/496198
