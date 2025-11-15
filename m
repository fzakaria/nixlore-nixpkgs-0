From: "telometto" <telometto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: pgadmin4-desktopmode
Date: Sat, 15 Nov 2025 22:23:26 +0000
Message-ID: <462063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/462063
X-GitHub-Login: telometto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

1. Add package to home-manager packages
2. Try to rebuild system
3. Fail

### Can Hydra reproduce this build failure?

Please select the Hydra Status.

### Link to Hydra build job

Cannot find any jobs because the query keeps timing out.

### Relevant log output

```console
error: Cannot build '/nix/store/711lh264bq5vgbqk6ipzka6k094l86sx-python3.13-flask-security-5.6.2.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/2d5j436ypmri0mjj18h7qc1y2llw9ikz-python3.13-flask-security-5.6.2
         /nix/store/qsdv9kx094dfrms9im45f9kmby41sb64-python3.13-flask-security-5.6.2-dist
       Last 25 log lines:
       > E       ValueError: password cannot be longer than 72 bytes, truncate manually if necessary (e.g. my_password[:72])
       >
       > /nix/store/28pl50kxhfgdlf5y23gb5f4njyg4hl91-python3.13-libpass-1.9.3/lib/python3.13/site-packages/passlib/handlers/bcrypt.py:657: ValueError
       > =========================== short test summary info ============================
       > SKIPPED [1] tests/test_datastore.py:139: pony requires python3.12 or lower
       > SKIPPED [1] tests/test_datastore.py:150: pony requires python3.12 or lower
       > SKIPPED [1] tests/test_datastore.py:187: pony requires python3.12 or lower
       > SKIPPED [1] tests/test_datastore.py:202: pony requires python3.12 or lower
       > SKIPPED [1] tests/test_datastore.py:213: pony requires python3.12 or lower
       > SKIPPED [1] tests/test_datastore.py:221: pony requires python3.12 or lower
       > SKIPPED [1] tests/test_datastore.py:229: pony requires python3.12 or lower
       > SKIPPED [1] tests/test_datastore.py:250: pony requires python3.12 or lower
       > SKIPPED [1] tests/test_datastore.py:271: pony requires python3.12 or lower
       > SKIPPED [1] tests/test_datastore.py:317: pony requires python3.12 or lower
       > SKIPPED [1] tests/test_datastore.py:348: pony requires python3.12 or lower
       > SKIPPED [1] tests/test_datastore.py:360: pony requires python3.12 or lower
       > SKIPPED [1] tests/test_datastore.py:428: This test only works on postgres
       > SKIPPED [1] tests/test_datastore.py:489: pony requires python3.12 or lower
       > SKIPPED [1] tests/test_datastore.py:523: pony requires python3.12 or lower
       > SKIPPED [1] tests/test_datastore.py:575: pony requires python3.12 or lower
       > SKIPPED [1] tests/test_hashing.py:149: unconditional skip
       > SKIPPED [1] tests/test_hashing.py:164: unconditional skip
       > SKIPPED [1] tests/test_misc.py:854: unconditional skip
       > SKIPPED [1] tests/test_misc.py:1498: unconditional skip
       > ===== 1 failed, 770 passed, 20 skipped, 1 deselected in 116.48s (0:01:56) ======
       For full logs, run:
         nix log /nix/store/711lh264bq5vgbqk6ipzka6k094l86sx-python3.13-flask-security-5.6.2.drv
error: Cannot build '/nix/store/lmrajir9b66lm9wir1b0pr6jx1mfxpyc-pgadmin-9.9.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/7vhn7qllnx74z8jmh78ixm3aajbjsjba-pgadmin-9.9
         /nix/store/yq5q72lavjyjcxfirdlgbzxkm1723ymf-pgadmin-9.9-dist
error: Cannot build '/nix/store/ixdyh98ai197x90dzx572n73zgkqmkpw-home-manager-path.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/qf650rhxvys8f71xg0wfiyk6z0af1fn8-home-manager-path
error: Cannot build '/nix/store/y22bqrvz2rrhg78zdin3l06iq6yv76il-home-manager-generation.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/4vgff98k4x2qhh7afbpbixj3d7qklkhz-home-manager-generation
error: Cannot build '/nix/store/azx4m4q9ig1qbxcf6pc8bz1igj3il5rm-user-environment.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/qhx8c3hp5r052r39y7y1m1wjy6bg5wwz-user-environment
error: Cannot build '/nix/store/06wr0q1fgvalcd117pinjc7vv5b4gs9w-etc.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/jy5s3sd1xncb5h30ns6xfxc06sdwqs42-etc
error: Cannot build '/nix/store/0galjq5749d36890cz71v1mv1nhvc350-nixos-system-snowfall-25.11.20251112.c5ae371.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/cklfyqkh4q1qphfqk1blwz4ckcn74y5v-nixos-system-snowfall-25.11.20251112.c5ae371
Command 'nix --extra-experimental-features 'nix-command flakes' build --print-out-paths '.#nixosConfigurations."snowfall".config.system.build.toplevel' --no-link' returned non-zero exit status 1.
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.57, NixOS, 25.11 (Xantusia), 25.11.20251112.c5ae371`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - channels(root): `"nixos-24.05"`
 - nixpkgs: `/nix/store/c9asdiqw1rf5qwdjz26f57hp68ppb8fc-source`

### Notify maintainers

@gador 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/462063
