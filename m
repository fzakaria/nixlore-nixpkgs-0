From: "Svenum" <Svenum@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: libiodbc
Date: Sat, 03 Jan 2026 20:25:45 +0000
Message-ID: <476691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/476691
X-GitHub-Login: Svenum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

- include `libiodbc` in your config 
- `nix flake update`
- `nixos-rebuild switch`

### Can Hydra reproduce this build failure?

No, Hydra cannot reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/318355186

### Relevant log output

```console
building the system configuration...
error: Cannot build '/nix/store/5yzihwym6kizl8r4b9r8xlgfxrmk693g-libiodbc-3.52.16.drv'.
       Reason: builder failed with exit code 2.
       Output paths:
         /nix/store/wq7b4vzpbkc6khbki301gyl46qrqx1p3-libiodbc-3.52.16
       Last 25 log lines:
       >       |            ~~~~~~~~~~~~~
       > itrace.h:113:15: note: in definition of macro 'CALL_DRIVER'
       >   113 |         ret = proc plist; \
       >       |               ^~~~
       > catalog.c:2193:7: note: in expansion of macro 'CALL_UDRIVER'
       >  2193 |       CALL_UDRIVER(pstmt->hdbc, pstmt, retcode, hproc, penv->unicode_driver,
       >       |       ^~~~~~~~~~~~
       > catalog.c: In function 'SQLTablePrivileges_Internal':
       > catalog.c:2388:49: error: too many arguments to function 'hproc'; expected 0, have 7
       >  2388 |       CALL_UDRIVER(pstmt->hdbc, pstmt, retcode, hproc, penv->unicode_driver,
       >       |                                                 ^~~~~
       >  2389 |         en_TablePrivileges, (
       >  2390 |            pstmt->dhstmt,
       >       |            ~~~~~~~~~~~~~
       > itrace.h:113:15: note: in definition of macro 'CALL_DRIVER'
       >   113 |         ret = proc plist; \
       >       |               ^~~~
       > catalog.c:2388:7: note: in expansion of macro 'CALL_UDRIVER'
       >  2388 |       CALL_UDRIVER(pstmt->hdbc, pstmt, retcode, hproc, penv->unicode_driver,
       >       |       ^~~~~~~~~~~~
       > make[2]: *** [Makefile:596: catalog.lo] Error 1
       > make[2]: Leaving directory '/build/libiodbc-3.52.16/iodbc'
       > make[1]: *** [Makefile:611: all-recursive] Error 1
       > make[1]: Leaving directory '/build/libiodbc-3.52.16/iodbc'
       > make: *** [Makefile:601: all-recursive] Error 1
       For full logs, run:
         nix log /nix/store/5yzihwym6kizl8r4b9r8xlgfxrmk693g-libiodbc-3.52.16.drv
error: Cannot build '/nix/store/5indhah4z6jv8iknzkmds2hkdz6fdgfq-mysql-workbench-8.0.43.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/kv3vyznkvkf1xafbfc923lx4645qqmb8-mysql-workbench-8.0.43
error: Cannot build '/nix/store/zlfan491l3ngb5p6v637akk38lsi5y7y-home-manager-path.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/xax38g22hagw3vd5rnskwxj7p6j8m7jv-home-manager-path
error: Cannot build '/nix/store/klcknxklqaflzk552d60n9rz56nkz5jg-home-manager-generation.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/4l9fbgfpg8jir0dzydw5659c7h5x6v63-home-manager-generation
error: Cannot build '/nix/store/6hckk8ijnx52zvqwbwg743hnw5qafnqp-unit-home-manager-sven.service.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/dq7f8ghmrq8i0b70gk3w995q39vs530q-unit-home-manager-sven.service
error: Cannot build '/nix/store/cgzicj34njrs49l1yhyqx34xx2bb4656-system-units.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/2wn3n698fpxrzpwypd4f17z51jac9r19-system-units
error: Cannot build '/nix/store/2ahabxv34lyjwz3gil90mbm5xv26srg1-etc.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/w4r456y6v8222xawfvwmvwc7hx4cgq0l-etc
error: Cannot build '/nix/store/j87jz37p2arnfwi67ik9qf7qb2mm63c7-nixos-system-Yon-26.05.20260102.fb7944c.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/b3dzvcyk2l5g89w5n4jbh16596d4240m-nixos-system-Yon-26.05.20260102.fb7944c
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.2, NixOS, 26.05 (Yarara), 26.05.20251221.a653104`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.32.4`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/1ny7brxnqbx6xilj7mjdlinzpb5a1s3i-source`

### Notify maintainers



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
GitHub: https://github.com/NixOS/nixpkgs/issues/476691
