From: "Traviis" <Traviis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Unreproducible Package: NixOS hwdb.bin
Date: Tue, 01 Sep 2026 22:45:23 +0000
Message-ID: <558933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/558933
X-GitHub-Login: Traviis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs Revision

5dfba6236110080a54247d6460bc2ff5dda939cc

### Introduction

Building the NixOS-generated hwdb.bin beneath different build roots does not yield bit-by-bit identical results.

The current `nixos-26.05` implementation in `nixos/modules/services/hardware/udev.nix` generates `hwdb.bin` with:
```sh
systemd-hwdb --root="$(pwd)" update
```
The v3 hwdb format stores the source filename for each value. Those filenames include the absolute root passed through `--root`, so the temporary build directory becomes part of `hwdb.bin`.

Consequently, the same derivation and output store path can have different NAR hashes when built beneath different temporary directories. This can cause failures when closures assembled from different builders or binary caches are copied into another Nix store.

## Additional context

### Observed NixOS image failure

This was discovered through a NixOS Amazon image build using an earlier `nixos-25.11` revision. The image builder failed while importing a system closure into the image's nested Nix store:
```text
error: hash mismatch importing path
'/nix/store/da5p24wfzmnmcr1vqb458sxd6gy6q7bl-hwdb.bin';

specified: sha256:0a6prn0myjmwsqy0fx9f37gsc0pdisivyj2jlfncxr2sk1sfx3zi
got:       sha256:1py4mla5dbs75cccrw4ddrjgyjzp3y77g89ivrmpx0angr0017kx
```
A separate binary-cache realization of the same store path had a third hash:
```text
sha256:1q6bp2fzdx7rrwfxawfshywfq5sfc10gq7p0qgkhz04cp3c19iw3
```
The failure was initially suspected to be isolated cache corruption. Removing that cache entry only caused Nix to fetch another conflicting realization from `cache.nixos.org`.

The direct reproduction above confirms that the same root cause remains present on current `nixos-26.05` with systemd 260.2.

### Tested diagnostic workaround

As a temporary downstream workaround, I replaced `systemd-hwdb` generation with the deprecated compatibility command:
```sh
udevadm hwdb --root="$root" --update
```
Using the earlier affected inputs, running that command beneath two different roots produced byte-identical output:
```text
046618dc5ce19964d84be668668083482269b0b7e9e4292041209714b777ed66
046618dc5ce19964d84be668668083482269b0b7e9e4292041209714b777ed66
```
This is diagnostic evidence and a temporary workaround, not necessarily an appropriate upstream fix. Compatibility format omits source filename, line-number, and file-priority metadata. Nixpkgs switched to `systemd-hwdb` specifically to preserve duplicate-key resolution semantics.

A preferable fix would retain the current v3 format while preventing the variable build root from being embedded in source filenames. Possible directions include making systemd store filenames relative to `--root`, or arranging deterministic source filenames in nixpkgs. I am not certain which layer should own the final fix.

# AI Use Disclosure
I had an LLM help me investigate this issue and draft parts of this issue report (GPT-5.4-Sol).

# Steps to reproduce

1. Evaluate a NixOS configuration on `nixos-26.05`

The reproduction used:
```text
nixpkgs: 5dfba6236110080a54247d6460bc2ff5dda939cc
systemd: 260.2
Nix:     2.31.4
system:  x86_64-linux
```
The evaluated NixOS configuration produced this native `hwdb.bin` output and derivation:
```text
output:     /nix/store/0hj12f85ci6m61kfx0h4ljszz5xf2vmr-hwdb.bin
derivation: /nix/store/zzhnbf4hknv3k8w58naab72fr0kj2mkv-hwdb.bin.drv
```
The derivation uses:
```text
/nix/store/0xiinbh7pbj479i5v28mqnjrvhvbdibf-systemd-260.2/bin/systemd-hwdb
```
Its `packages` binding was:
```text
/nix/store/0xiinbh7pbj479i5v28mqnjrvhvbdibf-systemd-260.2
/nix/store/lxyjn76p8x9cw5pmbfjic24fs4l95ysk-amazon-ec2-utils-2.2.0
/nix/store/xqnpbmfzsxxlxfyf1kqwvk2bnnwxkp73-ipv6-privacy-extensions.rules
/nix/store/0kkby9818c90nkahlcjkrrqzdrj0h9ik-ipv6-privacy-extensions.rules
/nix/store/gnx0alh2mrc2ndjs7ik6jm3w7avld56w-lvm2-2.03.39
/nix/store/xp99bvc5brkxdl13y1i99ih4ia9w6q7h-bcache-tools-1.1
/nix/store/m0yaw6r67zfjj900zbq271n667v6vw19-extra-udev-rules
/nix/store/zl3wfq23cjhqwdggqfn173qr20xp1zlx-extra-hwdb-file
```
For another configuration, the equivalent values can be inspected with:
```sh
hwdb_output="$(nix eval --raw \
  '.#nixosConfigurations.<name>.config.environment.etc."udev/hwdb.bin".source')"

hwdb_drv="$(nix derivation show \
  '.#nixosConfigurations.<name>.config.environment.etc."udev/hwdb.bin".source' |
  jq -r '.derivations | keys[0] | "/nix/store/" + .')"

nix derivation show "$hwdb_drv"
```
2. Generate identical inputs beneath different roots

Using the `systemd-hwdb` executable and package list from the evaluated derivation:
```sh
set -euo pipefail

systemd_hwdb=/nix/store/0xiinbh7pbj479i5v28mqnjrvhvbdibf-systemd-260.2/bin/systemd-hwdb

packages='
/nix/store/0xiinbh7pbj479i5v28mqnjrvhvbdibf-systemd-260.2
/nix/store/lxyjn76p8x9cw5pmbfjic24fs4l95ysk-amazon-ec2-utils-2.2.0
/nix/store/xqnpbmfzsxxlxfyf1kqwvk2bnnwxkp73-ipv6-privacy-extensions.rules
/nix/store/0kkby9818c90nkahlcjkrrqzdrj0h9ik-ipv6-privacy-extensions.rules
/nix/store/gnx0alh2mrc2ndjs7ik6jm3w7avld56w-lvm2-2.03.39
/nix/store/xp99bvc5brkxdl13y1i99ih4ia9w6q7h-bcache-tools-1.1
/nix/store/m0yaw6r67zfjj900zbq271n667v6vw19-extra-udev-rules
/nix/store/zl3wfq23cjhqwdggqfn173qr20xp1zlx-extra-hwdb-file
'

work="$(mktemp -d)"

for run in 1 2 3; do
  root="$work/$run"
  mkdir -p "$root/etc/udev/hwdb.d"

  for package in $packages; do
    for source in "$package"/{etc,lib}/udev/hwdb.d/*; do
      test -e "$source" || continue
      cp "$source" "$root/etc/udev/hwdb.d/$(basename "$source")"
    done
  done

  "$systemd_hwdb" --root="$root" update
  sha256sum "$root/etc/udev/hwdb.bin"
done
```
The three executions produced three different SHA-256 hashes:
```text
9649e6ff96d2f84e4505993b7b03b877b42faf2c94aa02332a03ecb0f86df014
1b66df2edaa4f785401a5655ebe1c46d3e6f17de89011e3d9eabcfd2f5251eb7
eca4dd8c66781f5b3290db633c0dca2944655a9d7bd4d3c3b9d5c04e0c5a3344
```
3. Inspect the generated databases
```sh
for run in 1 2 3; do
  strings "$work/$run/etc/udev/hwdb.bin" |
    grep '/etc/udev/hwdb.d/20-OUI.hwdb' |
    head -n 1
done
```
The variable roots are embedded directly in the outputs:
```text
/tmp/tmp.TUeK7fBYtd/1/etc/udev/hwdb.d/20-OUI.hwdb
/tmp/tmp.TUeK7fBYtd/2/etc/udev/hwdb.d/20-OUI.hwdb
/tmp/tmp.TUeK7fBYtd/3/etc/udev/hwdb.d/20-OUI.hwdb
```
Systemd's v3 format stores the filename through the `filename_off` field in each value entry.

### Diffoscope log
```console
--- /tmp/nixos-26.05-hwdb-diffoscope/build-root-alpha/etc/udev/hwdb.bin
+++ /tmp/nixos-26.05-hwdb-diffoscope/build-root-bravo/etc/udev/hwdb.bin
@@ -674265,15 +674265,15 @@
 00a49d80: 7600 0000 0000 0000 f09b a400 0000 0000  v...............
 00a49d90: 0055 493a 3030 3030 3030 2a00 2049 445f  .UI:000000*. ID_
 00a49da0: 4f55 495f 4652 4f4d 5f44 4154 4142 4153  OUI_FROM_DATABAS
 00a49db0: 4500 5845 524f 5820 434f 5250 4f52 4154  E.XEROX CORPORAT
 00a49dc0: 494f 4e00 2f74 6d70 2f6e 6978 6f73 2d32  ION./tmp/nixos-2
 00a49dd0: 362e 3035 2d68 7764 622d 6469 6666 6f73  6.05-hwdb-diffos
 00a49de0: 636f 7065 2f62 7569 6c64 2d72 6f6f 742d  cope/build-root-
-00a49df0: 616c 7068 612f 6574 632f 7564 6576 2f68  alpha/etc/udev/h
+00a49df0: 6272 6176 6f2f 6574 632f 7564 6576 2f68  bravo/etc/udev/h
 00a49e00: 7764 622e 642f 3230 2d4f 5549 2e68 7764  wdb.d/20-OUI.hwd
 00a49e10: 6200 5549 3a30 3030 3030 004f 4d52 4f4e  b.UI:00000.OMRON
 00a49e20: 2054 4154 4549 5349 2045 4c45 4354 524f   TATEISI ELECTRO
 00a49e30: 4e49 4353 2043 4f2e 004d 4154 5249 5820  NICS CO..MATRIX 
 00a49e40: 434f 5250 4f52 4154 494f 4e00 4369 7363  CORPORATION.Cisc
 00a49e50: 6f20 5379 7374 656d 732c 2049 6e63 0046  o Systems, Inc.F
 00a49e60: 4942 524f 4e49 4353 204c 5444 2e00 4655  IBRONICS LTD..FU
@@ -719110,15 +719110,15 @@
 00af9050: 6400 6370 693a 3347 5652 2a3a 0020 4944  d.cpi:3GVR*:. ID
 00af9060: 5f56 454e 444f 525f 4652 4f4d 5f44 4154  _VENDOR_FROM_DAT
 00af9070: 4142 4153 4500 5652 2054 6563 686e 6f6c  ABASE.VR Technol
 00af9080: 6f67 7920 486f 6c64 696e 6773 204c 696d  ogy Holdings Lim
 00af9090: 6974 6564 002f 746d 702f 6e69 786f 732d  ited./tmp/nixos-
 00af90a0: 3236 2e30 352d 6877 6462 2d64 6966 666f  26.05-hwdb-diffo
 00af90b0: 7363 6f70 652f 6275 696c 642d 726f 6f74  scope/build-root
-00af90c0: 2d61 6c70 6861 2f65 7463 2f75 6465 762f  -alpha/etc/udev/
+00af90c0: 2d62 7261 766f 2f65 7463 2f75 6465 762f  -bravo/etc/udev/
 00af90d0: 6877 6462 2e64 2f32 302d 6163 7069 2d76  hwdb.d/20-acpi-v
 00af90e0: 656e 646f 722e 6877 6462 0063 7069 3a33  endor.hwdb.cpi:3
 00af90f0: 004f 442a 3a00 5368 656e 7a68 656e 2074  .OD*:.Shenzhen t
 00af9100: 6872 6565 2043 6f6e 6e61 7567 6874 2049  hree Connaught I
 00af9110: 6e66 6f72 6d61 7469 6f6e 2054 6563 686e  nformation Techn
 00af9120: 6f6c 6f67 7920 436f 2e2c 204c 7464 2e20  ology Co., Ltd. 
 00af9130: 2833 6e6f 6420 4772 6f75 7029 0063 7069  (3nod Group).cpi
@@ -722330,15 +722330,15 @@
 00b05990: 6c00 6e75 2a3a 0049 6e6f 7661 7465 6320  l.nu*:.Inovatec 
 00b059a0: 532e 702e 412e 006c 7565 746f 6f74 683a  S.p.A..luetooth:
 00b059b0: 7630 3030 302a 0045 7269 6373 736f 6e20  v0000*.Ericsson 
 00b059c0: 5465 6368 6e6f 6c6f 6779 204c 6963 656e  Technology Licen
 00b059d0: 7369 6e67 002f 746d 702f 6e69 786f 732d  sing./tmp/nixos-
 00b059e0: 3236 2e30 352d 6877 6462 2d64 6966 666f  26.05-hwdb-diffo
 00b059f0: 7363 6f70 652f 6275 696c 642d 726f 6f74  scope/build-root
-00b05a00: 2d61 6c70 6861 2f65 7463 2f75 6465 762f  -alpha/etc/udev/
+00b05a00: 2d62 7261 766f 2f65 7463 2f75 6465 762f  -bravo/etc/udev/
 00b05a10: 6877 6462 2e64 2f32 302d 626c 7565 746f  hwdb.d/20-blueto
 00b05a20: 6f74 682d 7665 6e64 6f72 2d70 726f 6475  oth-vendor-produ
 00b05a30: 6374 2e68 7764 6200 6c75 6574 6f6f 7468  ct.hwdb.luetooth
 00b05a40: 3a76 3030 3000 496e 7465 6c20 436f 7270  :v000.Intel Corp
 00b05a50: 2e00 4942 4d20 436f 7270 2e00 3343 6f6d  ..IBM Corp..3Com
 00b05a60: 0053 696c 6963 6f6e 2057 6176 6500 4469  .Silicon Wave.Di
 00b05a70: 6769 616e 7377 6572 2041 2f53 0054 6578  gianswer A/S.Tex
@@ -724754,15 +724754,15 @@
 00b0f110: 2043 6f72 706f 7261 7469 6f6e 004d 6f74   Corporation.Mot
 00b0f120: 6963 6f6e 2052 6547 6f20 4147 006d 693a  icon ReGo AG.mi:
 00b0f130: 2a3a 7376 6e44 6566 6175 6c74 7374 7269  *:svnDefaultstri
 00b0f140: 6e67 3a2a 0020 4944 5f53 5953 5f56 454e  ng:*. ID_SYS_VEN
 00b0f150: 444f 525f 4953 5f52 5542 4249 5348 002f  DOR_IS_RUBBISH./
 00b0f160: 746d 702f 6e69 786f 732d 3236 2e30 352d  tmp/nixos-26.05-
 00b0f170: 6877 6462 2d64 6966 666f 7363 6f70 652f  hwdb-diffoscope/
-00b0f180: 6275 696c 642d 726f 6f74 2d61 6c70 6861  build-root-alpha
+00b0f180: 6275 696c 642d 726f 6f74 2d62 7261 766f  build-root-bravo
 00b0f190: 2f65 7463 2f75 6465 762f 6877 6462 2e64  /etc/udev/hwdb.d
 00b0f1a0: 2f32 302d 646d 692d 6964 2e68 7764 6200  /20-dmi-id.hwdb.
 00b0f1b0: 6d69 3a2a 3a73 766e 002f 413a 2a00 2e45  mi:*:svn./A:*..E
 00b0f1c0: 2e4d 2e3a 2a00 4d3a 2a00 7973 7465 6d6d  .M.:*.M:*.ystemm
 00b0f1d0: 616e 7566 6163 7475 7265 723a 2a00 6f62  anufacturer:*.ob
 00b0f1e0: 6566 696c 6c65 6462 794f 2e45 2e4d 2e3a  efilledbyO.E.M.:
 00b0f1f0: 2a00 6546 696c 6c65 6442 794f 2e45 2e4d  *.eFilledByO.E.M
@@ -724799,28 +724799,28 @@
 00b0f3e0: 6c2a 3a72 766e 4750 443a 726e 4731 3632  l*:rvnGPD:rnG162
 00b0f3f0: 382d 3034 2a00 636f 6e76 6572 7469 626c  8-04*.convertibl
 00b0f400: 6500 7362 3a76 3431 3343 7041 3130 322a  e.sb:v413CpA102*
 00b0f410: 0020 4944 5f4e 4554 5f4e 414d 455f 4652  . ID_NET_NAME_FR
 00b0f420: 4f4d 5f44 4154 4142 4153 4500 6964 7261  OM_DATABASE.idra
 00b0f430: 6300 2f74 6d70 2f6e 6978 6f73 2d32 362e  c./tmp/nixos-26.
 00b0f440: 3035 2d68 7764 622d 6469 6666 6f73 636f  05-hwdb-diffosco
-00b0f450: 7065 2f62 7569 6c64 2d72 6f6f 742d 616c  pe/build-root-al
-00b0f460: 7068 612f 6574 632f 7564 6576 2f68 7764  pha/etc/udev/hwd
+00b0f450: 7065 2f62 7569 6c64 2d72 6f6f 742d 6272  pe/build-root-br
+00b0f460: 6176 6f2f 6574 632f 7564 6576 2f68 7764  avo/etc/udev/hwd
 00b0f470: 622e 642f 3230 2d6e 6574 2d69 666e 616d  b.d/20-net-ifnam
 00b0f480: 652e 6877 6462 0063 693a 7630 3030 3031  e.hwdb.ci:v00001
 00b0f490: 3431 3464 3030 3030 3030 4241 2a00 2049  414d000000BA*. I
 00b0f4a0: 445f 4e45 545f 4e41 4d45 5f49 4e43 4c55  D_NET_NAME_INCLU
 00b0f4b0: 4445 5f44 4f4d 4149 4e00 6369 3a76 0064  DE_DOMAIN.ci:v.d
 00b0f4c0: 2a73 762a 7364 2a62 6330 302a 0020 4944  *sv*sd*bc00*. ID
 00b0f4d0: 5f50 4349 5f43 4c41 5353 5f46 524f 4d5f  _PCI_CLASS_FROM_
 00b0f4e0: 4441 5441 4241 5345 0055 6e63 6c61 7373  DATABASE.Unclass
 00b0f4f0: 6966 6965 6420 6465 7669 6365 002f 746d  ified device./tm
 00b0f500: 702f 6e69 786f 732d 3236 2e30 352d 6877  p/nixos-26.05-hw
 00b0f510: 6462 2d64 6966 666f 7363 6f70 652f 6275  db-diffoscope/bu
-00b0f520: 696c 642d 726f 6f74 2d61 6c70 6861 2f65  ild-root-alpha/e
+00b0f520: 696c 642d 726f 6f74 2d62 7261 766f 2f65  ild-root-bravo/e
 00b0f530: 7463 2f75 6465 762f 6877 6462 2e64 2f32  tc/udev/hwdb.d/2
 00b0f540: 302d 7063 692d 636c 6173 7365 732e 6877  0-pci-classes.hw
 00b0f550: 6462 0064 2a73 762a 7364 2a62 6330 3000  db.d*sv*sd*bc00.
 00b0f560: 2049 445f 5043 495f 5355 4243 4c41 5353   ID_PCI_SUBCLASS
 00b0f570: 5f46 524f 4d5f 4441 5441 4241 5345 004e  _FROM_DATABASE.N
 00b0f580: 6f6e 2d56 4741 2075 6e63 6c61 7373 6966  on-VGA unclassif
 00b0f590: 6965 6420 6465 7669 6365 0063 3000 5647  ied device.c0.VG
@@ -725078,15 +725078,15 @@
 00b10550: 7365 6e74 6961 6c20 496e 7374 7275 6d65  sential Instrume
 00b10560: 6e74 6174 696f 6e00 436f 7072 6f63 6573  ntation.Coproces
 00b10570: 736f 7200 556e 6173 7369 676e 6564 2063  sor.Unassigned c
 00b10580: 6c61 7373 0053 6166 654e 6574 2028 7772  lass.SafeNet (wr
 00b10590: 6f6e 6720 4944 2900 2f74 6d70 2f6e 6978  ong ID)./tmp/nix
 00b105a0: 6f73 2d32 362e 3035 2d68 7764 622d 6469  os-26.05-hwdb-di
 00b105b0: 6666 6f73 636f 7065 2f62 7569 6c64 2d72  ffoscope/build-r
-00b105c0: 6f6f 742d 616c 7068 612f 6574 632f 7564  oot-alpha/etc/ud
+00b105c0: 6f6f 742d 6272 6176 6f2f 6574 632f 7564  oot-bravo/etc/ud
 00b105d0: 6576 2f68 7764 622e 642f 3230 2d70 6369  ev/hwdb.d/20-pci
 00b105e0: 2d76 656e 646f 722d 6d6f 6465 6c2e 6877  -vendor-model.hw
 00b105f0: 6462 0041 6c6c 6965 6420 5465 6c65 7369  db.Allied Telesi
 00b10600: 732c 2049 6e63 2028 5772 6f6e 6720 4944  s, Inc (Wrong ID
 00b10610: 2900 3030 3030 3831 3339 2a00 2049 445f  ).00008139*. ID_
 00b10620: 4d4f 4445 4c5f 4652 4f4d 5f44 4154 4142  MODEL_FROM_DATAB
 00b10630: 4153 4500 4154 2d32 3530 3054 5820 5633  ASE.AT-2500TX V3
@@ -820936,15 +820936,15 @@
 00c86c70: 7220 4944 0064 696f 3a63 3030 762a 642a  r ID.dio:c00v*d*
 00c86c80: 0020 4944 5f53 4449 4f5f 434c 4153 535f  . ID_SDIO_CLASS_
 00c86c90: 4652 4f4d 5f44 4154 4142 4153 4500 4e6f  FROM_DATABASE.No
 00c86ca0: 6e2d 7374 616e 6461 7264 2053 4449 4f20  n-standard SDIO 
 00c86cb0: 696e 7465 7266 6163 6500 2f74 6d70 2f6e  interface./tmp/n
 00c86cc0: 6978 6f73 2d32 362e 3035 2d68 7764 622d  ixos-26.05-hwdb-
 00c86cd0: 6469 6666 6f73 636f 7065 2f62 7569 6c64  diffoscope/build
-00c86ce0: 2d72 6f6f 742d 616c 7068 612f 6574 632f  -root-alpha/etc/
+00c86ce0: 2d72 6f6f 742d 6272 6176 6f2f 6574 632f  -root-bravo/etc/
 00c86cf0: 7564 6576 2f68 7764 622e 642f 3230 2d73  udev/hwdb.d/20-s
 00c86d00: 6469 6f2d 636c 6173 7365 732e 6877 6462  dio-classes.hwdb
 00c86d10: 0064 696f 3a63 3000 5541 5254 2073 7461  .dio:c0.UART sta
 00c86d20: 6e64 6172 6420 696e 7465 7266 6163 6500  ndard interface.
 00c86d30: 426c 7565 746f 6f74 6820 5479 7065 2d41  Bluetooth Type-A
 00c86d40: 2073 7461 6e64 6172 6420 696e 7465 7266   standard interf
 00c86d50: 6163 6500 426c 7565 746f 6f74 6820 5479  ace.Bluetooth Ty
@@ -820958,16 +820958,16 @@
 00c86dd0: 6d62 6564 6465 6420 5344 494f 2d41 5441  mbedded SDIO-ATA
 00c86de0: 2073 7461 6e64 6172 6420 696e 7465 7266   standard interf
 00c86df0: 6163 6500 426c 7565 746f 6f74 6820 414d  ace.Bluetooth AM
 00c86e00: 5020 7374 616e 6461 7264 2069 6e74 6572  P standard inter
 00c86e10: 6661 6365 0064 696f 3a63 0076 3030 3230  face.dio:c.v0020
 00c86e20: 2a00 2f74 6d70 2f6e 6978 6f73 2d32 362e  *./tmp/nixos-26.
 00c86e30: 3035 2d68 7764 622d 6469 6666 6f73 636f  05-hwdb-diffosco
-00c86e40: 7065 2f62 7569 6c64 2d72 6f6f 742d 616c  pe/build-root-al
-00c86e50: 7068 612f 6574 632f 7564 6576 2f68 7764  pha/etc/udev/hwd
+00c86e40: 7065 2f62 7569 6c64 2d72 6f6f 742d 6272  pe/build-root-br
+00c86e50: 6176 6f2f 6574 632f 7564 6576 2f68 7764  avo/etc/udev/hwd
 00c86e60: 622e 642f 3230 2d73 6469 6f2d 7665 6e64  b.d/20-sdio-vend
 00c86e70: 6f72 2d6d 6f64 656c 2e68 7764 6200 7630  or-model.hwdb.v0
 00c86e80: 3032 3000 4357 3132 3030 0053 442d 4c69  020.CW1200.SD-Li
 00c86e90: 6e6b 3131 6220 5769 4669 2043 6172 6420  nk11b WiFi Card 
 00c86ea0: 2854 4920 4143 5831 3030 2900 4557 2d43  (TI ACX100).EW-C
 00c86eb0: 4731 3130 3247 4300 5344 2046 4d20 5261  G1102GC.SD FM Ra
 00c86ec0: 6469 6f20 3200 5344 2046 4d20 5261 6469  dio 2.SD FM Radi
@@ -821030,15 +821030,15 @@
 00c87250: 6d20 5379 7374 656d 732c 2049 6e63 2e00  m Systems, Inc..
 00c87260: 4143 3032 2a00 5344 5731 3147 0073 623a  AC02*.SDW11G.sb:
 00c87270: 7600 702a 642a 6463 3031 2a00 2049 445f  v.p*d*dc01*. ID_
 00c87280: 5553 425f 434c 4153 535f 4652 4f4d 5f44  USB_CLASS_FROM_D
 00c87290: 4154 4142 4153 4500 2f74 6d70 2f6e 6978  ATABASE./tmp/nix
 00c872a0: 6f73 2d32 362e 3035 2d68 7764 622d 6469  os-26.05-hwdb-di
 00c872b0: 6666 6f73 636f 7065 2f62 7569 6c64 2d72  ffoscope/build-r
-00c872c0: 6f6f 742d 616c 7068 612f 6574 632f 7564  oot-alpha/etc/ud
+00c872c0: 6f6f 742d 6272 6176 6f2f 6574 632f 7564  oot-bravo/etc/ud
 00c872d0: 6576 2f68 7764 622e 642f 3230 2d75 7362  ev/hwdb.d/20-usb
 00c872e0: 2d63 6c61 7373 6573 2e68 7764 6200 702a  -classes.hwdb.p*
 00c872f0: 642a 6463 3031 0073 6330 312a 0020 4944  d*dc01.sc01*. ID
 00c87300: 5f55 5342 5f53 5542 434c 4153 535f 4652  _USB_SUBCLASS_FR
 00c87310: 4f4d 5f44 4154 4142 4153 4500 436f 6e74  OM_DATABASE.Cont
 00c87320: 726f 6c20 4465 7669 6365 0073 6330 004d  rol Device.sc0.M
 00c87330: 4944 4920 5374 7265 616d 696e 6700 702a  IDI Streaming.p*
@@ -821166,15 +821166,15 @@
 00c87ad0: 6f72 2053 7065 6369 6669 6320 5375 6263  or Specific Subc
 00c87ae0: 6c61 7373 0073 6346 4600 7046 462a 0056  lass.scFF.pFF*.V
 00c87af0: 656e 646f 7220 5370 6563 6966 6963 2050  endor Specific P
 00c87b00: 726f 746f 636f 6c00 4672 7927 7320 456c  rotocol.Fry's El
 00c87b10: 6563 7472 6f6e 6963 7300 2f74 6d70 2f6e  ectronics./tmp/n
 00c87b20: 6978 6f73 2d32 362e 3035 2d68 7764 622d  ixos-26.05-hwdb-
 00c87b30: 6469 6666 6f73 636f 7065 2f62 7569 6c64  diffoscope/build
-00c87b40: 2d72 6f6f 742d 616c 7068 612f 6574 632f  -root-alpha/etc/
+00c87b40: 2d72 6f6f 742d 6272 6176 6f2f 6574 632f  -root-bravo/etc/
 00c87b50: 7564 6576 2f68 7764 622e 642f 3230 2d75  udev/hwdb.d/20-u
 00c87b60: 7362 2d76 656e 646f 722d 6d6f 6465 6c2e  sb-vendor-model.
 00c87b70: 6877 6462 0037 3737 382a 0043 6f75 6e74  hwdb.7778*.Count
 00c87b80: 6572 6665 6974 2066 6c61 7368 2064 7269  erfeit flash dri
 00c87b90: 7665 205b 4b69 6e67 7374 6f6e 5d00 496e  ve [Kingston].In
 00c87ba0: 6772 616d 0070 6173 7370 6f72 7430 3000  gram.passport00.
 00c87bb0: 4850 5254 2058 5433 3030 0043 6c75 6220  HPRT XT300.Club 
@@ -849443,15 +849443,15 @@
 00cf6220: 3531 3131 2f52 5453 3531 3136 006d 6275  5111/RTS5116.mbu
 00cf6230: 733a 3032 3738 3061 6461 3737 6533 6163  s:02780ada77e3ac
 00cf6240: 3461 3865 3737 3035 3538 6562 3130 3733  4a8e770558eb1073
 00cf6250: 6638 004d 6963 726f 736f 6674 2048 7970  f8.Microsoft Hyp
 00cf6260: 6572 2d56 2056 6964 656f 002f 746d 702f  er-V Video./tmp/
 00cf6270: 6e69 786f 732d 3236 2e30 352d 6877 6462  nixos-26.05-hwdb
 00cf6280: 2d64 6966 666f 7363 6f70 652f 6275 696c  -diffoscope/buil
-00cf6290: 642d 726f 6f74 2d61 6c70 6861 2f65 7463  d-root-alpha/etc
+00cf6290: 642d 726f 6f74 2d62 7261 766f 2f65 7463  d-root-bravo/etc
 00cf62a0: 2f75 6465 762f 6877 6462 2e64 2f32 302d  /udev/hwdb.d/20-
 00cf62b0: 766d 6275 732d 636c 6173 732e 6877 6462  vmbus-class.hwdb
 00cf62c0: 006d 6275 733a 0036 3537 6536 6638 6233  .mbus:.657e6f8b3
 00cf62d0: 3363 3036 3461 3961 3630 3138 3839 6335  3c064a9a601889c5
 00cf62e0: 6363 6361 6235 004d 6963 726f 736f 6674  cccab5.Microsoft
 00cf62f0: 2048 7970 6572 2d56 2052 656d 6f74 6520   Hyper-V Remote 
 00cf6300: 4465 736b 746f 7020 436f 6e74 726f 6c00  Desktop Control.
@@ -849518,48 +849518,48 @@
 00cf66d0: 3462 6237 3635 3637 6163 6231 3064 3630  4bb76567acb10d60
 00cf66e0: 3762 004d 6963 726f 736f 6674 2048 7970  7b.Microsoft Hyp
 00cf66f0: 6572 2d56 2056 6972 7475 616c 204d 6163  er-V Virtual Mac
 00cf6700: 6869 6e65 2041 6374 6976 6174 696f 6e00  hine Activation.
 00cf6710: 2049 445f 4155 544f 5355 5350 454e 4400   ID_AUTOSUSPEND.
 00cf6720: 2f74 6d70 2f6e 6978 6f73 2d32 362e 3035  /tmp/nixos-26.05
 00cf6730: 2d68 7764 622d 6469 6666 6f73 636f 7065  -hwdb-diffoscope
-00cf6740: 2f62 7569 6c64 2d72 6f6f 742d 616c 7068  /build-root-alph
-00cf6750: 612f 6574 632f 7564 6576 2f68 7764 622e  a/etc/udev/hwdb.
+00cf6740: 2f62 7569 6c64 2d72 6f6f 742d 6272 6176  /build-root-brav
+00cf6750: 6f2f 6574 632f 7564 6576 2f68 7764 622e  o/etc/udev/hwdb.
 00cf6760: 642f 3630 2d61 7574 6f73 7573 7065 6e64  d/60-autosuspend
 00cf6770: 2d63 6872 6f6d 6975 6d6f 732e 6877 6462  -chromiumos.hwdb
 00cf6780: 0039 6430 3030 3035 3031 322a 0038 7030  .9d00005012*.8p0
 00cf6790: 3141 322a 0038 7030 3100 3170 3031 3030  1A2*.8p01.1p0100
 00cf67a0: 2a00 7034 3846 302a 002f 746d 702f 6e69  *.p48F0*./tmp/ni
 00cf67b0: 786f 732d 3236 2e30 352d 6877 6462 2d64  xos-26.05-hwdb-d
 00cf67c0: 6966 666f 7363 6f70 652f 6275 696c 642d  iffoscope/build-
-00cf67d0: 726f 6f74 2d61 6c70 6861 2f65 7463 2f75  root-alpha/etc/u
+00cf67d0: 726f 6f74 2d62 7261 766f 2f65 7463 2f75  root-bravo/etc/u
 00cf67e0: 6465 762f 6877 6462 2e64 2f36 302d 6175  dev/hwdb.d/60-au
 00cf67f0: 746f 7375 7370 656e 642d 6669 6e67 6572  tosuspend-finger
 00cf6800: 7072 696e 742d 7265 6164 6572 2e68 7764  print-reader.hwd
 00cf6810: 6200 2049 445f 5045 5253 4953 5400 7039  b. ID_PERSIST.p9
 00cf6820: 4534 382a 0035 3739 2a00 7046 4645 302a  E48*.579*.pFFE0*
 00cf6830: 0041 3034 2a00 3834 342a 0070 4641 3033  .A04*.844*.pFA03
 00cf6840: 2a00 3935 3435 2a00 7030 3030 332a 0070  *.9545*.p0003*.p
 00cf6850: 3830 3132 2a00 2f74 6d70 2f6e 6978 6f73  8012*./tmp/nixos
 00cf6860: 2d32 362e 3035 2d68 7764 622d 6469 6666  -26.05-hwdb-diff
 00cf6870: 6f73 636f 7065 2f62 7569 6c64 2d72 6f6f  oscope/build-roo
-00cf6880: 742d 616c 7068 612f 6574 632f 7564 6576  t-alpha/etc/udev
+00cf6880: 742d 6272 6176 6f2f 6574 632f 7564 6576  t-bravo/etc/udev
 00cf6890: 2f68 7764 622e 642f 3630 2d61 7574 6f73  /hwdb.d/60-autos
 00cf68a0: 7573 7065 6e64 2e68 7764 6200 4370 3030  uspend.hwdb.Cp00
 00cf68b0: 3032 2a00 4370 3030 3000 2a51 454d 5520  02*.Cp000.*QEMU 
 00cf68c0: 5553 4220 4b65 7962 6f61 7264 2a00 2a51  USB Keyboard*.*Q
 00cf68d0: 454d 5520 5553 4220 006f 7573 652a 0061  EMU USB .ouse*.a
 00cf68e0: 626c 6574 2a00 2049 445f 4155 544f 5355  blet*. ID_AUTOSU
 00cf68f0: 5350 454e 445f 4445 4c41 595f 4d53 0076  SPEND_DELAY_MS.v
 00cf6900: 6465 763a 696e 7075 743a 6230 3030 3376  dev:input:b0003v
 00cf6910: 3034 3630 7030 3030 342a 0020 4556 4445  0460p0004*. EVDE
 00cf6920: 565f 4142 535f 3030 003a 3a34 3000 2f74  V_ABS_00.::40./t
 00cf6930: 6d70 2f6e 6978 6f73 2d32 362e 3035 2d68  mp/nixos-26.05-h
 00cf6940: 7764 622d 6469 6666 6f73 636f 7065 2f62  wdb-diffoscope/b
-00cf6950: 7569 6c64 2d72 6f6f 742d 616c 7068 612f  uild-root-alpha/
+00cf6950: 7569 6c64 2d72 6f6f 742d 6272 6176 6f2f  uild-root-bravo/
 00cf6960: 6574 632f 7564 6576 2f68 7764 622e 642f  etc/udev/hwdb.d/
 00cf6970: 3630 2d65 7664 6576 2e68 7764 6200 2045  60-evdev.hwdb. E
 00cf6980: 5644 4556 5f41 4253 5f30 3100 7664 6576  VDEV_ABS_01.vdev
 00cf6990: 3a69 6e70 7574 3a62 3030 3033 7630 0043  :input:b0003v0.C
 00cf69a0: 4170 3030 3130 2a00 3a3a 3230 0043 4170  Ap0010*.::20.CAp
 00cf69b0: 3030 0076 6465 763a 696e 7075 743a 6230  00.vdev:input:b0
 00cf69c0: 3030 3376 0037 3246 7030 3530 332a 003a  003v.72Fp0503*.:
@@ -849902,15 +849902,15 @@
 00cf7ed0: 4556 4445 565f 4142 535f 3234 0030 3a31  EVDEV_ABS_24.0:1
 00cf7ee0: 3032 333a 3530 3000 642d 696e 7075 743a  023:500.d-input:
 00cf7ef0: 6932 633a 2a3a 6e61 6d65 3a2a 4d6f 7573  i2c:*:name:*Mous
 00cf7f00: 653a 0020 4944 5f49 4e50 5554 5f50 4f49  e:. ID_INPUT_POI
 00cf7f10: 4e54 494e 4753 5449 434b 002f 746d 702f  NTINGSTICK./tmp/
 00cf7f20: 6e69 786f 732d 3236 2e30 352d 6877 6462  nixos-26.05-hwdb
 00cf7f30: 2d64 6966 666f 7363 6f70 652f 6275 696c  -diffoscope/buil
-00cf7f40: 642d 726f 6f74 2d61 6c70 6861 2f65 7463  d-root-alpha/etc
+00cf7f40: 642d 726f 6f74 2d62 7261 766f 2f65 7463  d-root-bravo/etc
 00cf7f50: 2f75 6465 762f 6877 6462 2e64 2f36 302d  /udev/hwdb.d/60-
 00cf7f60: 696e 7075 742d 6964 2e68 7764 6200 642d  input-id.hwdb.d-
 00cf7f70: 696e 7075 743a 006f 6461 6c69 6173 3a69  input:.odalias:i
 00cf7f80: 6e70 7574 3a62 3030 3033 7630 3743 3070  nput:b0003v07C0p
 00cf7f90: 3131 3235 2a00 2049 445f 494e 5055 545f  1125*. ID_INPUT_
 00cf7fa0: 4d4f 5553 4500 2049 445f 494e 5055 545f  MOUSE. ID_INPUT_
 00cf7fb0: 4a4f 5953 5449 434b 006f 6461 6c69 6173  JOYSTICK.odalias
@@ -849934,15 +849934,15 @@
 00cf80d0: 4670 4137 3031 2a00 746b 6264 3a64 6d69  FpA701*.tkbd:dmi
 00cf80e0: 3a62 766e 2a3a 6276 722a 3a62 642a 3a73  :bvn*:bvr*:bd*:s
 00cf80f0: 766e 4163 6572 2a3a 706e 2a3a 2a00 204b  vnAcer*:pn*:*. K
 00cf8100: 4559 424f 4152 445f 4b45 595f 3836 0077  EYBOARD_KEY_86.w
 00cf8110: 6c61 6e00 2f74 6d70 2f6e 6978 6f73 2d32  lan./tmp/nixos-2
 00cf8120: 362e 3035 2d68 7764 622d 6469 6666 6f73  6.05-hwdb-diffos
 00cf8130: 636f 7065 2f62 7569 6c64 2d72 6f6f 742d  cope/build-root-
-00cf8140: 616c 7068 612f 6574 632f 7564 6576 2f68  alpha/etc/udev/h
+00cf8140: 6272 6176 6f2f 6574 632f 7564 6576 2f68  bravo/etc/udev/h
 00cf8150: 7764 622e 642f 3630 2d6b 6579 626f 6172  wdb.d/60-keyboar
 00cf8160: 642e 6877 6462 0074 6b62 643a 646d 693a  d.hwdb.tkbd:dmi:
 00cf8170: 6276 6e2a 3a62 7672 2a3a 6264 2a3a 7376  bvn*:bvr*:bd*:sv
 00cf8180: 6e00 6174 6577 6179 2a3a 706e 4130 4131  n.ateway*:pnA0A1
 00cf8190: 2a3a 2a00 4d61 6368 696e 6573 3a70 6e65  *:*.Machines:pne
 00cf81a0: 4d61 6368 696e 6573 2a45 3732 353a 2a00  Machines*E725:*.
 00cf81b0: 204b 4559 424f 4152 445f 4b45 595f 6135   KEYBOARD_KEY_a5
@@ -851039,29 +851039,29 @@
 00cfc5e0: 4f44 454c 0063 6872 6f6d 6562 6f6f 6b00  ODEL.chromebook.
 00cfc5f0: 7070 793a 2a00 623a 7063 693a 7630 3030  ppy:*.b:pci:v000
 00cfc600: 3031 3843 4164 3030 3030 3030 3230 2a00  018CAd00000020*.
 00cfc610: 2049 445f 5441 475f 4d41 5354 4552 5f4f   ID_TAG_MASTER_O
 00cfc620: 465f 5345 4154 002f 746d 702f 6e69 786f  F_SEAT./tmp/nixo
 00cfc630: 732d 3236 2e30 352d 6877 6462 2d64 6966  s-26.05-hwdb-dif
 00cfc640: 666f 7363 6f70 652f 6275 696c 642d 726f  foscope/build-ro
-00cfc650: 6f74 2d61 6c70 6861 2f65 7463 2f75 6465  ot-alpha/etc/ude
+00cfc650: 6f74 2d62 7261 766f 2f65 7463 2f75 6465  ot-bravo/etc/ude
 00cfc660: 762f 6877 6462 2e64 2f36 302d 7365 6174  v/hwdb.d/60-seat
 00cfc670: 2e68 7764 6200 623a 7063 693a 7630 3030  .hwdb.b:pci:v000
 00cfc680: 3031 0031 3464 3030 3030 3533 3533 2a00  01.14d00005353*.
 00cfc690: 623a 0062 3864 3030 3030 3430 3035 2a00  b:.b8d00004005*.
 00cfc6a0: 6e73 6f72 3a6d 6f64 616c 6961 733a 6163  nsor:modalias:ac
 00cfc6b0: 7069 3a42 4f53 4330 3230 303a 2a3a 646d  pi:BOSC0200:*:dm
 00cfc6c0: 693a 2a3a 7376 6e41 6365 723a 2a3a 726e  i:*:svnAcer:*:rn
 00cfc6d0: 416c 6965 6e5f 4150 3a2a 0020 4143 4345  Alien_AP:*. ACCE
 00cfc6e0: 4c5f 4d4f 554e 545f 4d41 5452 4958 0030  L_MOUNT_MATRIX.0
 00cfc6f0: 2c20 312c 2030 3b20 312c 2030 2c20 303b  , 1, 0; 1, 0, 0;
 00cfc700: 2030 2c20 302c 2031 002f 746d 702f 6e69   0, 0, 1./tmp/ni
 00cfc710: 786f 732d 3236 2e30 352d 6877 6462 2d64  xos-26.05-hwdb-d
 00cfc720: 6966 666f 7363 6f70 652f 6275 696c 642d  iffoscope/build-
-00cfc730: 726f 6f74 2d61 6c70 6861 2f65 7463 2f75  root-alpha/etc/u
+00cfc730: 726f 6f74 2d62 7261 766f 2f65 7463 2f75  root-bravo/etc/u
 00cfc740: 6465 762f 6877 6462 2e64 2f36 302d 7365  dev/hwdb.d/60-se
 00cfc750: 6e73 6f72 2e68 7764 6200 6e73 6f72 3a6d  nsor.hwdb.nsor:m
 00cfc760: 6f64 616c 6961 733a 6163 7069 3a42 4f53  odalias:acpi:BOS
 00cfc770: 4330 3230 303a 2a3a 646d 693a 2a3a 7376  C0200:*:dmi:*:sv
 00cfc780: 6e41 6365 723a 2a3a 726e 0061 6d6d 5f47  nAcer:*:rn.amm_G
 00cfc790: 4c3a 2a00 6c69 656e 5f00 6e73 6f72 3a6d  L:*.lien_.nsor:m
 00cfc7a0: 6f64 616c 6961 733a 6163 7069 3a00 494f  odalias:acpi:.IO
@@ -851717,41 +851717,41 @@
 00cff040: 7469 6f6e 616c 2c4c 4c43 2e3a 6276 7241  tional,LLC.:bvrA
 00cff050: 4e50 3039 5f49 4e54 454c 3030 313a 2a00  NP09_INTEL001:*.
 00cff060: 706d 323a 2a3a 6d66 5354 4d3a 2a3a 6677  pm2:*:mfSTM:*:fw
 00cff070: 3733 2e34 2e2a 3a00 2054 504d 325f 4252  73.4.*:. TPM2_BR
 00cff080: 4f4b 454e 5f4e 5650 4352 002f 746d 702f  OKEN_NVPCR./tmp/
 00cff090: 6e69 786f 732d 3236 2e30 352d 6877 6462  nixos-26.05-hwdb
 00cff0a0: 2d64 6966 666f 7363 6f70 652f 6275 696c  -diffoscope/buil
-00cff0b0: 642d 726f 6f74 2d61 6c70 6861 2f65 7463  d-root-alpha/etc
+00cff0b0: 642d 726f 6f74 2d62 7261 766f 2f65 7463  d-root-bravo/etc
 00cff0c0: 2f75 6465 762f 6877 6462 2e64 2f36 302d  /udev/hwdb.d/60-
 00cff0d0: 7470 6d32 2e68 7764 6200 2049 445f 5349  tpm2.hwdb. ID_SI
 00cff0e0: 474e 414c 5f41 4e41 4c59 5a45 5200 2f74  GNAL_ANALYZER./t
 00cff0f0: 6d70 2f6e 6978 6f73 2d32 362e 3035 2d68  mp/nixos-26.05-h
 00cff100: 7764 622d 6469 6666 6f73 636f 7065 2f62  wdb-diffoscope/b
-00cff110: 7569 6c64 2d72 6f6f 742d 616c 7068 612f  uild-root-alpha/
+00cff110: 7569 6c64 2d72 6f6f 742d 6272 6176 6f2f  uild-root-bravo/
 00cff120: 6574 632f 7564 6576 2f68 7764 622e 642f  etc/udev/hwdb.d/
 00cff130: 3730 2d61 6e61 6c79 7a65 7273 2e68 7764  70-analyzers.hwd
 00cff140: 6200 4132 7035 3636 302a 0030 3270 3831  b.A2p5660*.02p81
 00cff150: 3032 2a00 4132 7035 3636 0070 3139 3637  02*.A2p566.p1967
 00cff160: 2a00 2049 445f 4156 5f50 524f 4455 4354  *. ID_AV_PRODUCT
 00cff170: 494f 4e5f 434f 4e54 524f 4c4c 4552 002f  ION_CONTROLLER./
 00cff180: 746d 702f 6e69 786f 732d 3236 2e30 352d  tmp/nixos-26.05-
 00cff190: 6877 6462 2d64 6966 666f 7363 6f70 652f  hwdb-diffoscope/
-00cff1a0: 6275 696c 642d 726f 6f74 2d61 6c70 6861  build-root-alpha
+00cff1a0: 6275 696c 642d 726f 6f74 2d62 7261 766f  build-root-bravo
 00cff1b0: 2f65 7463 2f75 6465 762f 6877 6462 2e64  /etc/udev/hwdb.d
 00cff1c0: 2f37 302d 6176 2d70 726f 6475 6374 696f  /70-av-productio
 00cff1d0: 6e2e 6877 6462 0045 7030 3030 312a 0045  n.hwdb.Ep0001*.E
 00cff1e0: 7000 7030 3330 302a 0033 7030 3030 352a  p.p0300*.3p0005*
 00cff1f0: 0046 4534 2a00 616d 6572 613a 7573 623a  .FE4*.amera:usb:
 00cff200: 762a 702a 3a6e 616d 653a 2a49 5220 4361  v*p*:name:*IR Ca
 00cff210: 6d65 7261 2a3a 0020 4944 5f49 4e46 5241  mera*:. ID_INFRA
 00cff220: 5245 445f 4341 4d45 5241 002f 746d 702f  RED_CAMERA./tmp/
 00cff230: 6e69 786f 732d 3236 2e30 352d 6877 6462  nixos-26.05-hwdb
 00cff240: 2d64 6966 666f 7363 6f70 652f 6275 696c  -diffoscope/buil
-00cff250: 642d 726f 6f74 2d61 6c70 6861 2f65 7463  d-root-alpha/etc
+00cff250: 642d 726f 6f74 2d62 7261 766f 2f65 7463  d-root-bravo/etc
 00cff260: 2f75 6465 762f 6877 6462 2e64 2f37 302d  /udev/hwdb.d/70-
 00cff270: 6361 6d65 7261 732e 6877 6462 0061 6d65  cameras.hwdb.ame
 00cff280: 7261 3a75 7362 3a76 0034 6632 7062 3633  ra:usb:v.4f2pb63
 00cff290: 343a 6e61 6d65 3a2a 493a 0064 6170 3538  4:name:*I:.dap58
 00cff2a0: 6536 3a6e 616d 653a 2a49 3a00 6632 7062  e6:name:*I:.f2pb
 00cff2b0: 3600 323a 6e61 6d65 3a2a 5553 4232 2e30  6.2:name:*USB2.0
 00cff2c0: 2046 4844 2055 5643 2057 6562 4361 6d2a   FHD UVC WebCam*
@@ -851760,37 +851760,37 @@
 00cff2f0: 0066 726f 6e74 0032 3a6e 616d 653a 2a55  .front.2:name:*U
 00cff300: 5342 322e 3020 4648 4420 5556 4320 5765  SB2.0 FHD UVC We
 00cff310: 6243 616d 2a20 0053 4232 2e30 2046 2a3a  bCam* .SB2.0 F*:
 00cff320: 0020 4944 5f48 4152 4457 4152 455f 5741  . ID_HARDWARE_WA
 00cff330: 4c4c 4554 002f 746d 702f 6e69 786f 732d  LLET./tmp/nixos-
 00cff340: 3236 2e30 352d 6877 6462 2d64 6966 666f  26.05-hwdb-diffo
 00cff350: 7363 6f70 652f 6275 696c 642d 726f 6f74  scope/build-root
-00cff360: 2d61 6c70 6861 2f65 7463 2f75 6465 762f  -alpha/etc/udev/
+00cff360: 2d62 7261 766f 2f65 7463 2f75 6465 762f  -bravo/etc/udev/
 00cff370: 6877 6462 2e64 2f37 302d 6861 7264 7761  hwdb.d/70-hardwa
 00cff380: 7265 2d77 616c 6c65 7473 2e68 7764 6200  re-wallets.hwdb.
 00cff390: 3345 7043 4331 302a 0020 4944 5f41 565f  3EpCC10*. ID_AV_
 00cff3a0: 4c49 4748 5453 002f 746d 702f 6e69 786f  LIGHTS./tmp/nixo
 00cff3b0: 732d 3236 2e30 352d 6877 6462 2d64 6966  s-26.05-hwdb-dif
 00cff3c0: 666f 7363 6f70 652f 6275 696c 642d 726f  foscope/build-ro
-00cff3d0: 6f74 2d61 6c70 6861 2f65 7463 2f75 6465  ot-alpha/etc/ude
+00cff3d0: 6f74 2d62 7261 766f 2f65 7463 2f75 6465  ot-bravo/etc/ude
 00cff3e0: 762f 6877 6462 2e64 2f37 302d 6c69 6768  v/hwdb.d/70-ligh
 00cff3f0: 7473 2e68 7764 6200 7038 3838 392a 0020  ts.hwdb.p8889*. 
 00cff400: 4944 5f4d 414b 4552 5f54 4f4f 4c00 2f74  ID_MAKER_TOOL./t
 00cff410: 6d70 2f6e 6978 6f73 2d32 362e 3035 2d68  mp/nixos-26.05-h
 00cff420: 7764 622d 6469 6666 6f73 636f 7065 2f62  wdb-diffoscope/b
-00cff430: 7569 6c64 2d72 6f6f 742d 616c 7068 612f  uild-root-alpha/
+00cff430: 7569 6c64 2d72 6f6f 742d 6272 6176 6f2f  uild-root-bravo/
 00cff440: 6574 632f 7564 6576 2f68 7764 622e 642f  etc/udev/hwdb.d/
 00cff450: 3730 2d6d 616b 6572 2d74 6f6f 6c73 2e68  70-maker-tools.h
 00cff460: 7764 6200 7038 3838 0035 7030 3030 312a  wdb.p888.5p0001*
 00cff470: 006f 7573 653a 2a3a 6e61 6d65 3a2a 5472  .ouse:*:name:*Tr
 00cff480: 6163 6b62 616c 6c2a 3a2a 0020 4944 5f49  ackball*:*. ID_I
 00cff490: 4e50 5554 5f54 5241 434b 4241 4c4c 002f  NPUT_TRACKBALL./
 00cff4a0: 746d 702f 6e69 786f 732d 3236 2e30 352d  tmp/nixos-26.05-
 00cff4b0: 6877 6462 2d64 6966 666f 7363 6f70 652f  hwdb-diffoscope/
-00cff4c0: 6275 696c 642d 726f 6f74 2d61 6c70 6861  build-root-alpha
+00cff4c0: 6275 696c 642d 726f 6f74 2d62 7261 766f  build-root-bravo
 00cff4d0: 2f65 7463 2f75 6465 762f 6877 6462 2e64  /etc/udev/hwdb.d
 00cff4e0: 2f37 302d 6d6f 7573 652e 6877 6462 006f  /70-mouse.hwdb.o
 00cff4f0: 7573 653a 2a3a 6e61 6d65 3a2a 0073 623a  use:*:name:*.sb:
 00cff500: 7630 3436 6470 6336 3033 3a6e 616d 653a  v046dpc603:name:
 00cff510: 2a00 2049 445f 494e 5055 545f 3344 5f4d  *. ID_INPUT_3D_M
 00cff520: 4f55 5345 0073 623a 7630 3436 6470 6336  OUSE.sb:v046dpc6
 00cff530: 3000 7362 3a76 3034 3664 7063 3600 313a  0.sb:v046dpc6.1:
@@ -852229,21 +852229,21 @@
 00d01040: 3130 3030 2033 3230 3040 3130 3030 0066  1000 3200@1000.f
 00d01050: 3370 3030 3031 3a6e 616d 653a 4b69 6e67  3p0001:name:King
 00d01060: 7369 7320 5065 7269 7068 6572 616c 7320  sis Peripherals 
 00d01070: 5a4f 5749 4520 4761 6d69 6e67 206d 6f75  ZOWIE Gaming mou
 00d01080: 7365 3a2a 0020 4944 5f50 4441 002f 746d  se:*. ID_PDA./tm
 00d01090: 702f 6e69 786f 732d 3236 2e30 352d 6877  p/nixos-26.05-hw
 00d010a0: 6462 2d64 6966 666f 7363 6f70 652f 6275  db-diffoscope/bu
-00d010b0: 696c 642d 726f 6f74 2d61 6c70 6861 2f65  ild-root-alpha/e
+00d010b0: 696c 642d 726f 6f74 2d62 7261 766f 2f65  ild-root-bravo/e
 00d010c0: 7463 2f75 6465 762f 6877 6462 2e64 2f37  tc/udev/hwdb.d/7
 00d010d0: 302d 7064 612e 6877 6462 005b 7454 5d72  0-pda.hwdb.[tT]r
 00d010e0: 6163 6b5b 7050 5d6f 696e 742a 3a2a 002f  ack[pP]oint*:*./
 00d010f0: 746d 702f 6e69 786f 732d 3236 2e30 352d  tmp/nixos-26.05-
 00d01100: 6877 6462 2d64 6966 666f 7363 6f70 652f  hwdb-diffoscope/
-00d01110: 6275 696c 642d 726f 6f74 2d61 6c70 6861  build-root-alpha
+00d01110: 6275 696c 642d 726f 6f74 2d62 7261 766f  build-root-bravo
 00d01120: 2f65 7463 2f75 6465 762f 6877 6462 2e64  /etc/udev/hwdb.d
 00d01130: 2f37 302d 706f 696e 7469 6e67 7374 6963  /70-pointingstic
 00d01140: 6b2e 6877 6462 0044 5d75 616c 5b70 505d  k.hwdb.D]ual[pP]
 00d01150: 6f69 6e74 205b 7353 5d74 6963 6b2a 3a2a  oint [sS]tick*:*
 00d01160: 0050 532f 3220 4942 4d20 5472 6163 6b50  .PS/2 IBM TrackP
 00d01170: 6f69 6e74 3a64 6d69 3a62 766e 2a3a 6276  oint:dmi:bvn*:bv
 00d01180: 722a 3a62 642a 3a73 766e 4c45 4e4f 564f  r*:bd*:svnLENOVO
@@ -852263,45 +852263,45 @@
 00d01260: 6276 6e2a 3a62 7672 2a3a 6264 2a3a 7376  bvn*:bvr*:bd*:sv
 00d01270: 6e4c 454e 4f56 4f3a 706e 2a3a 7076 7254  nLENOVO:pn*:pvrT
 00d01280: 6869 6e6b 5061 6400 3f33 303a 2a00 3f33  hinkPad.?30:*.?3
 00d01290: 3000 4342 7030 3030 392a 0020 4944 5f53  0.CBp0009*. ID_S
 00d012a0: 4f46 5457 4152 455f 5241 4449 4f00 2f74  OFTWARE_RADIO./t
 00d012b0: 6d70 2f6e 6978 6f73 2d32 362e 3035 2d68  mp/nixos-26.05-h
 00d012c0: 7764 622d 6469 6666 6f73 636f 7065 2f62  wdb-diffoscope/b
-00d012d0: 7569 6c64 2d72 6f6f 742d 616c 7068 612f  uild-root-alpha/
+00d012d0: 7569 6c64 2d72 6f6f 742d 6272 6176 6f2f  uild-root-bravo/
 00d012e0: 6574 632f 7564 6576 2f68 7764 622e 642f  etc/udev/hwdb.d/
 00d012f0: 3730 2d73 6f66 7477 6172 652d 7261 6469  70-software-radi
 00d01300: 6f2e 6877 6462 0020 4944 5f4d 4d5f 4445  o.hwdb. ID_MM_DE
 00d01310: 5649 4345 5f49 474e 4f52 4500 4570 3030  VICE_IGNORE.Ep00
 00d01320: 3032 2a00 4670 3030 3031 2a00 3970 4130  02*.Fp0001*.9pA0
 00d01330: 3934 2a00 2053 4f55 4e44 5f46 4f52 4d5f  94*. SOUND_FORM_
 00d01340: 4641 4354 4f52 002f 746d 702f 6e69 786f  FACTOR./tmp/nixo
 00d01350: 732d 3236 2e30 352d 6877 6462 2d64 6966  s-26.05-hwdb-dif
 00d01360: 666f 7363 6f70 652f 6275 696c 642d 726f  foscope/build-ro
-00d01370: 6f74 2d61 6c70 6861 2f65 7463 2f75 6465  ot-alpha/etc/ude
+00d01370: 6f74 2d62 7261 766f 2f65 7463 2f75 6465  ot-bravo/etc/ude
 00d01380: 762f 6877 6462 2e64 2f37 302d 736f 756e  v/hwdb.d/70-soun
 00d01390: 642d 6361 7264 2e68 7764 6200 4370 3030  d-card.hwdb.Cp00
 00d013a0: 3031 2a00 7563 6870 6164 3a62 6c75 6574  01*.uchpad:bluet
 00d013b0: 6f6f 7468 3a76 3137 6566 7036 3066 613a  ooth:v17efp60fa:
 00d013c0: 2a00 2049 445f 494e 5055 545f 544f 5543  *. ID_INPUT_TOUC
 00d013d0: 4850 4144 5f49 4e54 4547 5241 5449 4f4e  HPAD_INTEGRATION
 00d013e0: 0069 6e74 6572 6e61 6c00 2f74 6d70 2f6e  .internal./tmp/n
 00d013f0: 6978 6f73 2d32 362e 3035 2d68 7764 622d  ixos-26.05-hwdb-
 00d01400: 6469 6666 6f73 636f 7065 2f62 7569 6c64  diffoscope/build
-00d01410: 2d72 6f6f 742d 616c 7068 612f 6574 632f  -root-alpha/etc/
+00d01410: 2d72 6f6f 742d 6272 6176 6f2f 6574 632f  -root-bravo/etc/
 00d01420: 7564 6576 2f68 7764 622e 642f 3730 2d74  udev/hwdb.d/70-t
 00d01430: 6f75 6368 7061 642e 6877 6462 0065 6531  ouchpad.hwdb.ee1
 00d01440: 3339 343a 6e6f 6465 3a76 656e 2a75 6e69  394:node:ven*uni
 00d01450: 7473 2a30 7830 3061 3032 643a 3078 3031  ts*0x00a02d:0x01
 00d01460: 3030 3031 2a00 2049 4545 4531 3339 345f  0001*. IEEE1394_
 00d01470: 554e 4954 5f46 554e 4354 494f 4e5f 5649  UNIT_FUNCTION_VI
 00d01480: 4445 4f00 2f74 6d70 2f6e 6978 6f73 2d32  DEO./tmp/nixos-2
 00d01490: 362e 3035 2d68 7764 622d 6469 6666 6f73  6.05-hwdb-diffos
 00d014a0: 636f 7065 2f62 7569 6c64 2d72 6f6f 742d  cope/build-root-
-00d014b0: 616c 7068 612f 6574 632f 7564 6576 2f68  alpha/etc/udev/h
+00d014b0: 6272 6176 6f2f 6574 632f 7564 6576 2f68  bravo/etc/udev/h
 00d014c0: 7764 622e 642f 3830 2d69 6565 6531 3339  wdb.d/80-ieee139
 00d014d0: 342d 756e 6974 2d66 756e 6374 696f 6e2e  4-unit-function.
 00d014e0: 6877 6462 0065 6531 3339 343a 0065 6e2a  hwdb.ee1394:.en*
 00d014f0: 7370 3030 3030 4130 3244 7665 7230 3030  sp0000A02Dver000
 00d01500: 3130 3030 3100 6f64 653a 7665 6e2a 756e  10001.ode:ven*un
 00d01510: 6974 732a 3078 3030 6130 3264 3a30 7830  its*0x00a02d:0x0
 00d01520: 3100 656e 2a73 7030 3030 3041 3032 4476  1.en*sp0000A02Dv
@@ -852833,11 +852833,11 @@
 00d03600: 3448 4400 3078 3030 3031 6632 3a30 7830  4HD.0x0001f2:0x0
 00d03610: 3030 3032 004d 414e 3330 3100 6336 613a  0002.MAN301.c6a:
 00d03620: 3078 3030 3030 3031 2a00 2049 445f 4e45  0x000001*. ID_NE
 00d03630: 545f 4155 544f 5f4c 494e 4b5f 4c4f 4341  T_AUTO_LINK_LOCA
 00d03640: 4c5f 4f4e 4c59 002f 746d 702f 6e69 786f  L_ONLY./tmp/nixo
 00d03650: 732d 3236 2e30 352d 6877 6462 2d64 6966  s-26.05-hwdb-dif
 00d03660: 666f 7363 6f70 652f 6275 696c 642d 726f  foscope/build-ro
-00d03670: 6f74 2d61 6c70 6861 2f65 7463 2f75 6465  ot-alpha/etc/ude
+00d03670: 6f74 2d62 7261 766f 2f65 7463 2f75 6465  ot-bravo/etc/ude
 00d03680: 762f 6877 6462 2e64 2f38 322d 6e65 742d  v/hwdb.d/82-net-
 00d03690: 6175 746f 2d6c 696e 6b2d 6c6f 6361 6c2e  auto-link-local.
 00d036a0: 6877 6462 00                             hwdb.
```
### Notify maintainers

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is not a [duplicate of any known issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%226.topic%3A+reproducible+builds%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/558933
