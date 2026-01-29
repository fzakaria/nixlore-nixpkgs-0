From: "marc-pydantic" <marc-pydantic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: openssl_1_1 (for sublime4)
Date: Thu, 29 Jan 2026 11:58:23 +0000
Message-ID: <485027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/485027
X-GitHub-Login: marc-pydantic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Steps to reproduce

Admittedly, OpenSSL 1.1.1w is end-of-life, but I can reproduce with:

```
$ env NIXPKGS_ALLOW_INSECURE=1 nix-shell -p sublime4
```


### Can Hydra reproduce this build failure?

Please select the Hydra Status.

### Link to Hydra build job

_No response_

### Relevant log output

```console
these 4 derivations will be built:
  /nix/store/9ffwhrv8prnmr94392hwgf6hci3w3klf-sublime_text_build_4200_x64.tar.xz.drv
  /nix/store/m8xzddrkbinrpvfcxhp8hdfc1kwlyn33-openssl-1.1.1w.drv
  /nix/store/qjvyfb6bdk66g0sq2yi71gpq741miqjl-sublimetext4-bin-4200.drv
  /nix/store/0gz4pbdki3fdpv3frr8sryqcgxzi1vqf-sublimetext4-4200.drv
building '/nix/store/m8xzddrkbinrpvfcxhp8hdfc1kwlyn33-openssl-1.1.1w.drv'...
building '/nix/store/9ffwhrv8prnmr94392hwgf6hci3w3klf-sublime_text_build_4200_x64.tar.xz.drv'...
Running phase: unpackPhase
unpacking source archive /nix/store/y3cl2yrgaf3gjp81blxk35nx8srabngv-openssl-1.1.1w.tar.gz

trying https://download.sublimetext.com/sublime_text_build_4200_x64.tar.xz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
source root is openssl-1.1.1w
separate-debug-info: recording checksum of source files for debug support...
setting SOURCE_DATE_EPOCH to timestamp 1694441291 of file "openssl-1.1.1w/util/unlocal_shlib.com.in"
Running phase: patchPhase
applying patch /nix/store/3xk9ps0qz073k641b88swpa4fgx3hzwg-nix-ssl-cert-file.patch
patching file crypto/x509/by_file.c
applying patch /nix/store/in8vzc8a1v4bvhqzx8zchcvli9jg5al6-use-etc-ssl-certs.patch
patching file include/internal/cryptlib.h
Hunk #1 FAILED at 56.
1 out of 1 hunk FAILED -- saving rejects to file include/internal/cryptlib.h.rej
error: Cannot build '/nix/store/m8xzddrkbinrpvfcxhp8hdfc1kwlyn33-openssl-1.1.1w.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/1brv2fqs637br72n091i8sp4ndmlgy6f-openssl-1.1.1w-bin
         /nix/store/54fldgk9bypprfmis2cgknxkaxa57pv7-openssl-1.1.1w-doc
         /nix/store/hkc87ww6syhkw4d9cmzr07fc1gl1xvzi-openssl-1.1.1w-debug
         /nix/store/k82yd94bj2pjmn39liwnfz5pkfzjsi0s-openssl-1.1.1w
         /nix/store/pzzzsh1gf48r7hxp39ihann9s4dlnba0-openssl-1.1.1w-dev
         /nix/store/xvqal0q06nr874iw1zznaspmc57ayvdf-openssl-1.1.1w-man
       Last 12 log lines:
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/y3cl2yrgaf3gjp81blxk35nx8srabngv-openssl-1.1.1w.tar.gz
       > source root is openssl-1.1.1w
       > separate-debug-info: recording checksum of source files for debug support...
       > setting SOURCE_DATE_EPOCH to timestamp 1694441291 of file "openssl-1.1.1w/util/unlocal_shlib.com.in"
       > Running phase: patchPhase
       > applying patch /nix/store/3xk9ps0qz073k641b88swpa4fgx3hzwg-nix-ssl-cert-file.patch
       > patching file crypto/x509/by_file.c
       > applying patch /nix/store/in8vzc8a1v4bvhqzx8zchcvli9jg5al6-use-etc-ssl-certs.patch
       > patching file include/internal/cryptlib.h
       > Hunk #1 FAILED at 56.
       > 1 out of 1 hunk FAILED -- saving rejects to file include/internal/cryptlib.h.rej
       For full logs, run:
         nix log /nix/store/m8xzddrkbinrpvfcxhp8hdfc1kwlyn33-openssl-1.1.1w.drv
error: Cannot build '/nix/store/qjvyfb6bdk66g0sq2yi71gpq741miqjl-sublimetext4-bin-4200.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/ak62pxm4ib4ag2594ygl9kwanirdxzn7-sublimetext4-bin-4200
error: Cannot build '/nix/store/0gz4pbdki3fdpv3frr8sryqcgxzi1vqf-sublimetext4-4200.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/rfqnhpci4cpbm4q5wp5xk34vj06vdi52-sublimetext4-4200
```

### Additional context

I think this may be due to d1cc6bdd4c12c79a7c834ae5e65be863b939ea53, which updated `pkgs/development/libraries/openssl/use-etc-ssl-certs.patch` for OpenSSL 3.0.19, but this patch is shared with `openssl_1_1` which still uses 1.1.1w after the recent security issue.

### System metadata

```
❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.67, NixOS, 25.11 (Xantusia), 25.11.4657.1cd347bf3355`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - channels(root): `"nixos-25.11"`
 - nixpkgs: `/nix/store/92whgkr8m3fgxwkymhxkwf134kvk53ca-nixos-25.11/nixos`
```

### Notify maintainers

openssl_1_1: @thillux @ulrikstrid
sublime4: @jtojnar @wmertens @demin-dmitriy @zimbatm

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
GitHub: https://github.com/NixOS/nixpkgs/issues/485027
