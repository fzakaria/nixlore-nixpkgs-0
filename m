From: "magistau" <magistau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: srcOnly: generous permissions on `$out`
Date: Thu, 06 Aug 2026 04:47:25 +0000
Message-ID: <549745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/549745
X-GitHub-Login: magistau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

If `srcOnly` faces a file with write permissions for group or other, it will happily copy it to the store preserving these permissions, which in turn triggers an error from Nix saying `suspicious ownership or permission on '%s' for output '%s'; rejecting this build output`.

### Steps to reproduce

First create a file named `test.zip`:
```sh
mkdir test
chmod go+w test
touch -d1970-01-01T00:00:00Z test
zip -X test.zip test
```
Alternatively, create it from this hexdump:
```xxd
00000000: 504b 0304 0a00 0000 0000 0000 2100 0000  PK..........!...
00000010: 0000 0000 0000 0000 0000 0500 0000 7465  ..............te
00000020: 7374 2f50 4b01 021e 030a 0000 0000 0000  st/PK...........
00000030: 0021 0000 0000 0000 0000 0000 0000 0005  .!..............
00000040: 0000 0000 0000 0000 0010 00ff 4100 0000  ............A...
00000050: 0074 6573 742f 504b 0506 0000 0000 0100  .test/PK........
00000060: 0100 3300 0000 2300 0000 0000            ..3...#.....
```

Now build this derivation:
```nix
{
  srcOnly,
  unzip,
}:
srcOnly {
  name = "test";
  src = ./test.zip;
  nativeBuildInputs = [ unzip ];
}
```


### Expected behaviour

Successful production of an empty directory in the output

### Screenshots

_No response_

### Relevant log output

```console
; nix-build
evaluation warning: srcOnly: stdenv not provided, using stdenvNoCC
this derivation will be built:
  /nix/store/w9i7972s5g0vifrbawshr3w106z3zxjx-test-source.drv
building '/nix/store/w9i7972s5g0vifrbawshr3w106z3zxjx-test-source.drv'...
Running phase: unpackPhase
unpacking source archive /nix/store/j8vnaypvg6gdjsrvawfhwz9ddg7bn07y-test.zip
source root is test
Running phase: patchPhase
Running phase: installPhase
note: keeping build directory "/nix/var/nix/builds/nix-21200-2388482116/build"
error: suspicious ownership or permission on "/nix/store/w9i7972s5g0vifrbawshr3w106z3zxjx-test-source.drv.chroot/root/nix/store/rr1fh7x2k8kh987vjdqq2zq25s3vc56j-test-source" for output 'out'; rejecting this build output
```

### Additional context

_No response_

### System metadata

; nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.38, NixOS, 26.11 (Zokor), 26.11.20260710.3d62e00`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - nixpkgs: `/nix/store/s687k9dgcig9xrh54ycsp53jwwqkxrna-source`

### Notify maintainers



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
GitHub: https://github.com/NixOS/nixpkgs/issues/549745
