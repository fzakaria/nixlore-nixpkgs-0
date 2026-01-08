From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Unreproducible Package: nftables
Date: Thu, 08 Jan 2026 11:48:48 +0000
Message-ID: <478048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/478048
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs Revision

fb7944c166a3

### Introduction

Building **nftables** multiple times does not yield bit-by-bit identical
results, complicating the detection of Continuous Integration (CI) breaches. For
more information on this issue, visit [reproducible-builds.org](https://reproducible-builds.org/).

Fixing bit-by-bit reproducibility also has additional advantages, such as
avoiding hard-to-reproduce bugs, making content-addressed storage more effective
and reducing rebuilds in such systems.

### Steps to reproduce

### 1. Build the package

This step will build the package. Specific arguments are passed to the command
to keep the build artifacts so we can compare them in case of differences.

Execute the following command:
```
nix-build '<nixpkgs>' -A nftables && nix-build '<nixpkgs>' -A nftables --check --keep-failed
```
Or using the new command line style:
```
nix build nixpkgs#nftables && nix build nixpkgs#nftables --rebuild --keep-failed
```
### 2. Compare the build artifacts

If the previous command completes successfully, no differences were found and
there's nothing to do, builds are reproducible.
If it terminates with the error message `error: derivation '<X>' may not be
deterministic: output '<Y>' differs from '<Z>'`, use `diffoscope` to investigate
the discrepancies between the two build outputs. You may need to add the
`--exclude-directory-metadata recursive` option to ignore files and directories
metadata (*e.g. timestamp*) differences.
```
nix run nixpkgs#diffoscopeMinimal -- --exclude-directory-metadata recursive <Y> <Z>
```
### 3. Examine the build log

To examine the build log, use:
```
nix-store --read-log $(nix-instantiate '<nixpkgs>' -A nftables)
```
Or with the new command line style:
```
nix log $(nix path-info --derivation nixpkgs#nftables)
```
### Diffoscope log
```console
--- /nix/store/64dwyz1hp1bckdip5mlfavqf1ds9cz46-nftables-1.1.6
+++ /nix/store/64dwyz1hp1bckdip5mlfavqf1ds9cz46-nftables-1.1.6.check/
│   --- /nix/store/64dwyz1hp1bckdip5mlfavqf1ds9cz46-nftables-1.1.6/lib
├── +++ /nix/store/64dwyz1hp1bckdip5mlfavqf1ds9cz46-nftables-1.1.6.check/lib
│ │   --- /nix/store/64dwyz1hp1bckdip5mlfavqf1ds9cz46-nftables-1.1.6/lib/libnftables.so.1.1.0
│ ├── +++ /nix/store/64dwyz1hp1bckdip5mlfavqf1ds9cz46-nftables-1.1.6.check/lib/libnftables.so.1.1.0
│ │ ├── readelf --wide --decompress --hex-dump=.rodata {}
│ │ │ @@ -3577,15 +3577,15 @@
│ │ │    0x000aaf60 6e636174 5f6b6579 00000000 00000000 ncat_key........
│ │ │    0x000aaf70 6e65746c 696e6b5f 67656e5f 636f6e63 netlink_gen_conc
│ │ │    0x000aaf80 61745f6b 65790000 00000000 00000000 at_key..........
│ │ │    0x000aaf90 6e65746c 696e6b5f 67656e5f 636f6e73 netlink_gen_cons
│ │ │    0x000aafa0 74616e74 5f646174 61000000 00000000 tant_data.......
│ │ │    0x000aafb0 6e65746c 696e6b5f 67656e5f 6b657900 netlink_gen_key.
│ │ │    0x000aafc0 616c6c6f 635f6e66 746e6c5f 73657465 alloc_nftnl_sete
│ │ │ +  0x000aafd0 6c656d00 00000000 00000000 695f98d4 lem.........i_..
│ │ │ -  0x000aafd0 6c656d00 00000000 00000000 694296e3 lem.........iB..
│ │ │    0x000aafe0 d04dfaff b04dfaff e04dfaff b04dfaff .M...M...M...M..
│ │ │    0x000aaff0 b04dfaff b04dfaff f04dfaff b04dfaff .M...M...M...M..
│ │ │    0x000ab000 b04dfaff b04dfaff 304efaff b04dfaff .M...M..0N...M..
│ │ │    0x000ab010 b04dfaff b04dfaff c04dfaff e592faff .M...M...M......
│ │ │    0x000ab020 048efaff e592faff e592faff 4c90faff ............L...
│ │ │    0x000ab030 1c90faff 348efaff 5c8efaff e48dfaff ....4...\.......
│ │ │    0x000ab040 048efaff 048efaff 048efaff b48efaff ................
│ │ ├── readelf --wide --decompress --hex-dump=.data {}
│ │ │ @@ -263,15 +263,15 @@
│ │ │    0x000f8040 00000000 00000000 00000000 00000000 ................
│ │ │    0x000f8050 00000000 00000000 00000000 00000000 ................
│ │ │    0x000f8060 00000000 00000000 00000000 00000000 ................
│ │ │    0x000f8070 00000000 00000000 00000000 00000000 ................
│ │ │    0x000f8080 00000000 00000000 00000000 00000000 ................
│ │ │    0x000f8090 00000000 00000000 00000000 00000000 ................
│ │ │    0x000f80a0 00000000 00000000 00000000 00000000 ................
│ │ │ +  0x000f80b0 00000000 00000000 00000000 695f98d4 ............i_..
│ │ │ -  0x000f80b0 00000000 00000000 00000000 694296e2 ............iB..
│ │ │    0x000f80c0 01010600 00000000 00000000 00000000 ................
│ │ │    0x000f80d0 00000000 00000000 00000000 00000000 ................
│ │ │    0x000f80e0 00000000 00000000 00000000 00000000 ................
│ │ │    0x000f80f0 a01e0400 00000000 00000000 00000000 ................
│ │ │    0x000f8100 00000000 00000000 00000000 00000000 ................
│ │ │    0x000f8110 00000000 00000000 00000000 00000000 ................
│ │ │    0x000f8120 00000000 00000000 00000000 00000000 ................
```
### Notify maintainers

@Izorkin

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is not a [duplicate of any known issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%226.topic%3A+reproducible+builds%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/478048
