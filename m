From: "saltrocks" <saltrocks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: retroshare
Date: Tue, 07 Apr 2026 12:16:03 +0000
Message-ID: <507584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/507584
X-GitHub-Login: saltrocks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

`nix-shell -p retroshare`

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/324661900

### Relevant log output

```console
openpgpsdk/packet-print.c:478:59: error: 'bool' cannot be used here
  478 | static void print_boolean(const char *name, unsigned char bool)
      |                                                           ^~~~
openpgpsdk/packet-print.c:478:59: note: 'bool' is a keyword with '-std=c23' onwards
openpgpsdk/packet-print.c: In function 'print_boolean':
openpgpsdk/packet-print.c:482:12: error: expected identifier or '(' before ')' token
  482 |     if(bool)
      |            ^
openpgpsdk/packet-print.c:482:8: error: declaration in the controlling expression must have an initializer
  482 |     if(bool)
      |        ^~~~
openpgpsdk/packet-parse.c: In function 'parse_one_signature_subpacket':
openpgpsdk/packet-parse.c:1514:19: error: 'bool' cannot be used here
 1514 |     unsigned char bool[1]="";
      |                   ^~~~
openpgpsdk/packet-parse.c:1514:19: note: 'bool' is a keyword with '-std=c23' onwards
openpgpsdk/packet-parse.c:1514:23: error: expected identifier or '(' before '[' token
 1514 |     unsigned char bool[1]="";
      |                       ^
openpgpsdk/packet-parse.c:1571:26: error: expected expression before 'bool'
 1571 |         if(!limited_read(bool,1,&subregion,pinfo))
      |                          ^~~~
openpgpsdk/packet-parse.c:1571:13: error: too few arguments to function 'limited_read'; expected 4, have 1
 1571 |         if(!limited_read(bool,1,&subregion,pinfo))
      |             ^~~~~~~~~~~~
openpgpsdk/packet-parse.c:411:22: note: declared here
  411 | static ops_boolean_t limited_read(unsigned char *dest,unsigned length,
      |                      ^~~~~~~~~~~~
openpgpsdk/packet-parse.c:1573:36: error: expected expression before 'bool'
 1573 |         C.ss_revocable.revocable=!!bool[0];
      |                                    ^~~~
openpgpsdk/packet-parse.c:1600:27: error: expected expression before 'bool'
 1600 |         if(!limited_read (bool,1,&subregion,pinfo))
      |                           ^~~~
openpgpsdk/packet-parse.c:1600:13: error: too few arguments to function 'limited_read'; expected 4, have 1
 1600 |         if(!limited_read (bool,1,&subregion,pinfo))
      |             ^~~~~~~~~~~~
openpgpsdk/packet-parse.c:411:22: note: declared here
  411 | static ops_boolean_t limited_read(unsigned char *dest,unsigned length,
      |                      ^~~~~~~~~~~~
openpgpsdk/packet-parse.c:1602:50: error: expected expression before 'bool'
 1602 |         C.ss_primary_user_id.primary_user_id = !!bool[0];
      |                                                  ^~~~
```

### Additional context

_No response_

### System metadata

- system: `"x86_64-linux"`
- host os: `Linux 6.18.20, NixOS, 26.05 (Yarara), 26.05.20260405.68d8aa3`
- multi-user?: `yes`
- sandbox: `yes`
- version: `nix-env (Nix) 2.31.3+1`
- nixpkgs: `/nix/store/gay80fqbpm2wakbsyd4in44gx0cwx3h5-source`


### Notify maintainers

@Stekke 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/507584
