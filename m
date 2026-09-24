From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Unreproducible Package: cpio
Date: Thu, 24 Sep 2026 15:12:21 +0000
Message-ID: <566543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/566543
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs Revision

6774f7bc253789b113a4f39285dc0fa100abeacc

### Introduction

Building **cpio** multiple times does not yield bit-by-bit identical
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
nix-build '<nixpkgs>' -A cpio && nix-build '<nixpkgs>' -A cpio --check --keep-failed
```
Or using the new command line style:
```
nix build nixpkgs#cpio && nix build nixpkgs#cpio --rebuild --keep-failed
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
nix-store --read-log $(nix-instantiate '<nixpkgs>' -A cpio)
```
Or with the new command line style:
```
nix log $(nix path-info --derivation nixpkgs#cpio)
```
### Diffoscope log
```console
--- /nix/store/5gykw53hlpdra6qy0j4crj1a5jxp5bw2-cpio-2.15
+++ /nix/store/5gykw53hlpdra6qy0j4crj1a5jxp5bw2-cpio-2.15.check
│   --- /nix/store/5gykw53hlpdra6qy0j4crj1a5jxp5bw2-cpio-2.15/share
├── +++ /nix/store/5gykw53hlpdra6qy0j4crj1a5jxp5bw2-cpio-2.15.check/share
│ │   --- /nix/store/5gykw53hlpdra6qy0j4crj1a5jxp5bw2-cpio-2.15/share/info
│ ├── +++ /nix/store/5gykw53hlpdra6qy0j4crj1a5jxp5bw2-cpio-2.15.check/share/info
│ │ │   --- /nix/store/5gykw53hlpdra6qy0j4crj1a5jxp5bw2-cpio-2.15/share/info/cpio.info
│ │ ├── +++ /nix/store/5gykw53hlpdra6qy0j4crj1a5jxp5bw2-cpio-2.15.check/share/info/cpio.info
│ │ │ @@ -1,2194 +1,2194 @@
│ │ │  00000000: 5468 6973 2069 7320 6370 696f 2e69 6e66  This is cpio.inf
│ │ │  00000010: 6f2c 2070 726f 6475 6365 6420 6279 206d  o, produced by m
│ │ │  00000020: 616b 6569 6e66 6f20 7665 7273 696f 6e20  akeinfo version 
│ │ │  00000030: 372e 3320 6672 6f6d 2063 7069 6f2e 7465  7.3 from cpio.te
│ │ │  00000040: 7869 2e0a 0a54 6869 7320 6d61 6e75 616c  xi...This manual
│ │ │  00000050: 2064 6f63 756d 656e 7473 2047 4e55 2063   documents GNU c
│ │ │  00000060: 7069 6f20 2876 6572 7369 6f6e 2032 2e31  pio (version 2.1
│ │ │ -00000070: 352c 2035 2053 6570 7465 6d62 6572 2032  5, 5 September 2
│ │ │ -00000080: 3032 3629 2e0a 0a20 2020 436f 7079 7269  026)...   Copyri
│ │ │ -00000090: 6768 7420 c2a9 2031 3939 352d 3230 3234  ght .. 1995-2024
│ │ │ -000000a0: 2046 7265 6520 536f 6674 7761 7265 2046   Free Software F
│ │ │ -000000b0: 6f75 6e64 6174 696f 6e2c 2049 6e63 2e0a  oundation, Inc..
│ │ │ -000000c0: 0a20 2020 2020 5065 726d 6973 7369 6f6e  .     Permission
│ │ │ -000000d0: 2069 7320 6772 616e 7465 6420 746f 2063   is granted to c
│ │ │ -000000e0: 6f70 792c 2064 6973 7472 6962 7574 6520  opy, distribute 
│ │ │ -000000f0: 616e 642f 6f72 206d 6f64 6966 7920 7468  and/or modify th
│ │ │ -00000100: 6973 0a20 2020 2020 646f 6375 6d65 6e74  is.     document
│ │ │ -00000110: 2075 6e64 6572 2074 6865 2074 6572 6d73   under the terms
│ │ │ -00000120: 206f 6620 7468 6520 474e 5520 4672 6565   of the GNU Free
│ │ │ -00000130: 2044 6f63 756d 656e 7461 7469 6f6e 204c   Documentation L
│ │ │ -00000140: 6963 656e 7365 2c0a 2020 2020 2056 6572  icense,.     Ver
│ │ │ -00000150: 7369 6f6e 2031 2e32 206f 7220 616e 7920  sion 1.2 or any 
│ │ │ -00000160: 6c61 7465 7220 7665 7273 696f 6e20 7075  later version pu
│ │ │ -00000170: 626c 6973 6865 6420 6279 2074 6865 2046  blished by the F
│ │ │ -00000180: 7265 6520 536f 6674 7761 7265 0a20 2020  ree Software.   
│ │ │ -00000190: 2020 466f 756e 6461 7469 6f6e 3b20 7769    Foundation; wi
│ │ │ -000001a0: 7468 206e 6f20 496e 7661 7269 616e 7420  th no Invariant 
│ │ │ -000001b0: 5365 6374 696f 6e73 2c20 7769 7468 2074  Sections, with t
│ │ │ -000001c0: 6865 2046 726f 6e74 2d43 6f76 6572 2074  he Front-Cover t
│ │ │ -000001d0: 6578 7473 0a20 2020 2020 6265 696e 6720  exts.     being 
│ │ │ -000001e0: 2241 2047 4e55 204d 616e 7561 6c22 2c20  "A GNU Manual", 
│ │ │ -000001f0: 616e 6420 7769 7468 2074 6865 2042 6163  and with the Bac
│ │ │ -00000200: 6b2d 436f 7665 7220 5465 7874 7320 6173  k-Cover Texts as
│ │ │ -00000210: 2069 6e20 2861 290a 2020 2020 2062 656c   in (a).     bel
│ │ │ -00000220: 6f77 2e20 2041 2063 6f70 7920 6f66 2074  ow.  A copy of t
│ │ │ -00000230: 6865 206c 6963 656e 7365 2069 7320 696e  he license is in
│ │ │ -00000240: 636c 7564 6564 2069 6e20 7468 6520 7365  cluded in the se
│ │ │ -00000250: 6374 696f 6e20 656e 7469 746c 6564 0a20  ction entitled. 
│ │ │ -00000260: 2020 2020 2247 4e55 2046 7265 6520 446f      "GNU Free Do
│ │ │ -00000270: 6375 6d65 6e74 6174 696f 6e20 4c69 6365  cumentation Lice
│ │ │ -00000280: 6e73 6522 2e0a 0a20 2020 2020 2861 2920  nse"...     (a) 
│ │ │ -00000290: 5468 6520 4653 4627 7320 4261 636b 2d43  The FSF's Back-C
│ │ │ -000002a0: 6f76 6572 2054 6578 7420 6973 3a20 2259  over Text is: "Y
│ │ │ -000002b0: 6f75 2068 6176 6520 6672 6565 646f 6d20  ou have freedom 
│ │ │ -000002c0: 746f 2063 6f70 7920 616e 640a 2020 2020  to copy and.    
│ │ │ -000002d0: 206d 6f64 6966 7920 7468 6973 2047 4e55   modify this GNU
│ │ │ -000002e0: 204d 616e 7561 6c2c 206c 696b 6520 474e   Manual, like GN
│ │ │ -000002f0: 5520 736f 6674 7761 7265 2e20 2043 6f70  U software.  Cop
│ │ │ -00000300: 6965 7320 7075 626c 6973 6865 6420 6279  ies published by
│ │ │ -00000310: 2074 6865 0a20 2020 2020 4672 6565 2053   the.     Free S
│ │ │ -00000320: 6f66 7477 6172 6520 466f 756e 6461 7469  oftware Foundati
│ │ │ -00000330: 6f6e 2072 6169 7365 2066 756e 6473 2066  on raise funds f
│ │ │ -00000340: 6f72 2047 4e55 2064 6576 656c 6f70 6d65  or GNU developme
│ │ │ -00000350: 6e74 2e22 0a49 4e46 4f2d 4449 522d 5345  nt.".INFO-DIR-SE
│ │ │ -00000360: 4354 494f 4e20 4172 6368 6976 696e 670a  CTION Archiving.
│ │ │ -00000370: 5354 4152 542d 494e 464f 2d44 4952 2d45  START-INFO-DIR-E
│ │ │ -00000380: 4e54 5259 0a2a 2043 7069 6f3a 2028 6370  NTRY.* Cpio: (cp
│ │ │ -00000390: 696f 292e 2020 2020 2020 2020 2020 2020  io).            
│ │ │ -000003a0: 2020 2020 2043 6f70 792d 696e 2d63 6f70       Copy-in-cop
│ │ │ -000003b0: 792d 6f75 7420 6172 6368 6976 6572 2074  y-out archiver t
│ │ │ -000003c0: 6f20 7461 7065 206f 7220 6469 736b 2e0a  o tape or disk..
│ │ │ -000003d0: 454e 442d 494e 464f 2d44 4952 2d45 4e54  END-INFO-DIR-ENT
│ │ │ -000003e0: 5259 0a0a 1f0a 4669 6c65 3a20 6370 696f  RY....File: cpio
│ │ │ -000003f0: 2e69 6e66 6f2c 2020 4e6f 6465 3a20 546f  .info,  Node: To
│ │ │ -00000400: 702c 2020 4e65 7874 3a20 496e 7472 6f64  p,  Next: Introd
│ │ │ -00000410: 7563 7469 6f6e 2c20 2055 703a 2028 6469  uction,  Up: (di
│ │ │ -00000420: 7229 0a0a 474e 5520 4350 494f 0a2a 2a2a  r)..GNU CPIO.***
│ │ │ -00000430: 2a2a 2a2a 2a0a 0a54 6869 7320 6d61 6e75  *****..This manu
│ │ │ -00000440: 616c 2064 6f63 756d 656e 7473 2047 4e55  al documents GNU
│ │ │ -00000450: 2063 7069 6f20 2876 6572 7369 6f6e 2032   cpio (version 2
│ │ │ -00000460: 2e31 352c 2035 2053 6570 7465 6d62 6572  .15, 5 September
│ │ │ -00000470: 2032 3032 3629 2e0a 0a20 2020 436f 7079   2026)...   Copy
│ │ │ -00000480: 7269 6768 7420 c2a9 2031 3939 352d 3230  right .. 1995-20
│ │ │ -00000490: 3234 2046 7265 6520 536f 6674 7761 7265  24 Free Software
│ │ │ -000004a0: 2046 6f75 6e64 6174 696f 6e2c 2049 6e63   Foundation, Inc
│ │ │ -000004b0: 2e0a 0a20 2020 2020 5065 726d 6973 7369  ...     Permissi
│ │ │ -000004c0: 6f6e 2069 7320 6772 616e 7465 6420 746f  on is granted to
│ │ │ -000004d0: 2063 6f70 792c 2064 6973 7472 6962 7574   copy, distribut
│ │ │ -000004e0: 6520 616e 642f 6f72 206d 6f64 6966 7920  e and/or modify 
│ │ │ -000004f0: 7468 6973 0a20 2020 2020 646f 6375 6d65  this.     docume
│ │ │ -00000500: 6e74 2075 6e64 6572 2074 6865 2074 6572  nt under the ter
│ │ │ -00000510: 6d73 206f 6620 7468 6520 474e 5520 4672  ms of the GNU Fr
│ │ │ -00000520: 6565 2044 6f63 756d 656e 7461 7469 6f6e  ee Documentation
│ │ │ -00000530: 204c 6963 656e 7365 2c0a 2020 2020 2056   License,.     V
│ │ │ -00000540: 6572 7369 6f6e 2031 2e32 206f 7220 616e  ersion 1.2 or an
│ │ │ -00000550: 7920 6c61 7465 7220 7665 7273 696f 6e20  y later version 
│ │ │ -00000560: 7075 626c 6973 6865 6420 6279 2074 6865  published by the
│ │ │ -00000570: 2046 7265 6520 536f 6674 7761 7265 0a20   Free Software. 
│ │ │ -00000580: 2020 2020 466f 756e 6461 7469 6f6e 3b20      Foundation; 
│ │ │ -00000590: 7769 7468 206e 6f20 496e 7661 7269 616e  with no Invarian
│ │ │ -000005a0: 7420 5365 6374 696f 6e73 2c20 7769 7468  t Sections, with
│ │ │ -000005b0: 2074 6865 2046 726f 6e74 2d43 6f76 6572   the Front-Cover
│ │ │ -000005c0: 2074 6578 7473 0a20 2020 2020 6265 696e   texts.     bein
│ │ │ -000005d0: 6720 2241 2047 4e55 204d 616e 7561 6c22  g "A GNU Manual"
│ │ │ -000005e0: 2c20 616e 6420 7769 7468 2074 6865 2042  , and with the B
│ │ │ -000005f0: 6163 6b2d 436f 7665 7220 5465 7874 7320  ack-Cover Texts 
│ │ │ -00000600: 6173 2069 6e20 2861 290a 2020 2020 2062  as in (a).     b
│ │ │ -00000610: 656c 6f77 2e20 2041 2063 6f70 7920 6f66  elow.  A copy of
│ │ │ -00000620: 2074 6865 206c 6963 656e 7365 2069 7320   the license is 
│ │ │ -00000630: 696e 636c 7564 6564 2069 6e20 7468 6520  included in the 
│ │ │ -00000640: 7365 6374 696f 6e20 656e 7469 746c 6564  section entitled
│ │ │ -00000650: 0a20 2020 2020 2247 4e55 2046 7265 6520  .     "GNU Free 
│ │ │ -00000660: 446f 6375 6d65 6e74 6174 696f 6e20 4c69  Documentation Li
│ │ │ -00000670: 6365 6e73 6522 2e0a 0a20 2020 2020 2861  cense"...     (a
│ │ │ -00000680: 2920 5468 6520 4653 4627 7320 4261 636b  ) The FSF's Back
│ │ │ -00000690: 2d43 6f76 6572 2054 6578 7420 6973 3a20  -Cover Text is: 
│ │ │ -000006a0: 2259 6f75 2068 6176 6520 6672 6565 646f  "You have freedo
│ │ │ -000006b0: 6d20 746f 2063 6f70 7920 616e 640a 2020  m to copy and.  
│ │ │ -000006c0: 2020 206d 6f64 6966 7920 7468 6973 2047     modify this G
│ │ │ -000006d0: 4e55 204d 616e 7561 6c2c 206c 696b 6520  NU Manual, like 
│ │ │ -000006e0: 474e 5520 736f 6674 7761 7265 2e20 2043  GNU software.  C
│ │ │ -000006f0: 6f70 6965 7320 7075 626c 6973 6865 6420  opies published 
│ │ │ -00000700: 6279 2074 6865 0a20 2020 2020 4672 6565  by the.     Free
│ │ │ -00000710: 2053 6f66 7477 6172 6520 466f 756e 6461   Software Founda
│ │ │ -00000720: 7469 6f6e 2072 6169 7365 2066 756e 6473  tion raise funds
│ │ │ -00000730: 2066 6f72 2047 4e55 2064 6576 656c 6f70   for GNU develop
│ │ │ -00000740: 6d65 6e74 2e22 0a0a 2020 2047 4e55 20e2  ment."..   GNU .
│ │ │ -00000750: 8098 6370 696f e280 9920 6973 2061 2074  ..cpio... is a t
│ │ │ -00000760: 6f6f 6c20 666f 7220 6372 6561 7469 6e67  ool for creating
│ │ │ -00000770: 2061 6e64 2065 7874 7261 6374 696e 6720   and extracting 
│ │ │ -00000780: 6172 6368 6976 6573 2c20 6f72 2063 6f70  archives, or cop
│ │ │ -00000790: 7969 6e67 0a66 696c 6573 2066 726f 6d20  ying.files from 
│ │ │ -000007a0: 6f6e 6520 706c 6163 6520 746f 2061 6e6f  one place to ano
│ │ │ -000007b0: 7468 6572 2e20 2049 7420 6861 6e64 6c65  ther.  It handle
│ │ │ -000007c0: 7320 6120 6e75 6d62 6572 206f 6620 e280  s a number of ..
│ │ │ -000007d0: 9863 7069 6fe2 8099 2066 6f72 6d61 7473  .cpio... formats
│ │ │ -000007e0: 0a61 7320 7765 6c6c 2061 7320 7265 6164  .as well as read
│ │ │ -000007f0: 696e 6720 616e 6420 7772 6974 696e 6720  ing and writing 
│ │ │ -00000800: e280 9874 6172 e280 9920 6669 6c65 732e  ...tar... files.
│ │ │ -00000810: 2020 5468 6973 2069 7320 7468 6520 6669    This is the fi
│ │ │ -00000820: 7273 7420 6564 6974 696f 6e0a 6f66 2074  rst edition.of t
│ │ │ -00000830: 6865 2047 4e55 20e2 8098 6370 696f e280  he GNU ...cpio..
│ │ │ -00000840: 9920 646f 6375 6d65 6e74 6174 696f 6e20  . documentation 
│ │ │ -00000850: 616e 6420 6973 2063 6f6e 7369 7374 656e  and is consisten
│ │ │ -00000860: 7420 7769 7468 2032 2e31 352e 0a0a 2a20  t with 2.15...* 
│ │ │ -00000870: 4d65 6e75 3a0a 0a2a 2049 6e74 726f 6475  Menu:..* Introdu
│ │ │ -00000880: 6374 696f 6e3a 3a0a 2a20 5475 746f 7269  ction::.* Tutori
│ │ │ -00000890: 616c 3a3a 2020 2020 2020 2020 2020 2020  al::            
│ │ │ -000008a0: 2020 2020 2020 2020 4765 7474 696e 6720          Getting 
│ │ │ -000008b0: 7374 6172 7465 642e 0a2a 2049 6e76 6f6b  started..* Invok
│ │ │ -000008c0: 696e 6720 6370 696f 3a3a 2020 2020 2020  ing cpio::      
│ │ │ -000008d0: 2020 2020 2020 2020 2048 6f77 2074 6f20           How to 
│ │ │ -000008e0: 696e 766f 6b65 20e2 8098 6370 696f e280  invoke ...cpio..
│ │ │ -000008f0: 992e 0a2a 204d 6564 6961 3a3a 2020 2020  ...* Media::    
│ │ │ +00000070: 352c 2032 3420 5365 7074 656d 6265 7220  5, 24 September 
│ │ │ +00000080: 3230 3236 292e 0a0a 2020 2043 6f70 7972  2026)...   Copyr
│ │ │ +00000090: 6967 6874 20c2 a920 3139 3935 2d32 3032  ight .. 1995-202
│ │ │ +000000a0: 3420 4672 6565 2053 6f66 7477 6172 6520  4 Free Software 
│ │ │ +000000b0: 466f 756e 6461 7469 6f6e 2c20 496e 632e  Foundation, Inc.
│ │ │ +000000c0: 0a0a 2020 2020 2050 6572 6d69 7373 696f  ..     Permissio
│ │ │ +000000d0: 6e20 6973 2067 7261 6e74 6564 2074 6f20  n is granted to 
│ │ │ +000000e0: 636f 7079 2c20 6469 7374 7269 6275 7465  copy, distribute
│ │ │ +000000f0: 2061 6e64 2f6f 7220 6d6f 6469 6679 2074   and/or modify t
│ │ │ +00000100: 6869 730a 2020 2020 2064 6f63 756d 656e  his.     documen
│ │ │ +00000110: 7420 756e 6465 7220 7468 6520 7465 726d  t under the term
│ │ │ +00000120: 7320 6f66 2074 6865 2047 4e55 2046 7265  s of the GNU Fre
│ │ │ +00000130: 6520 446f 6375 6d65 6e74 6174 696f 6e20  e Documentation 
│ │ │ +00000140: 4c69 6365 6e73 652c 0a20 2020 2020 5665  License,.     Ve
│ │ │ +00000150: 7273 696f 6e20 312e 3220 6f72 2061 6e79  rsion 1.2 or any
│ │ │ +00000160: 206c 6174 6572 2076 6572 7369 6f6e 2070   later version p
│ │ │ +00000170: 7562 6c69 7368 6564 2062 7920 7468 6520  ublished by the 
│ │ │ +00000180: 4672 6565 2053 6f66 7477 6172 650a 2020  Free Software.  
│ │ │ +00000190: 2020 2046 6f75 6e64 6174 696f 6e3b 2077     Foundation; w
│ │ │ +000001a0: 6974 6820 6e6f 2049 6e76 6172 6961 6e74  ith no Invariant
│ │ │ +000001b0: 2053 6563 7469 6f6e 732c 2077 6974 6820   Sections, with 
│ │ │ +000001c0: 7468 6520 4672 6f6e 742d 436f 7665 7220  the Front-Cover 
│ │ │ +000001d0: 7465 7874 730a 2020 2020 2062 6569 6e67  texts.     being
│ │ │ +000001e0: 2022 4120 474e 5520 4d61 6e75 616c 222c   "A GNU Manual",
│ │ │ +000001f0: 2061 6e64 2077 6974 6820 7468 6520 4261   and with the Ba
│ │ │ +00000200: 636b 2d43 6f76 6572 2054 6578 7473 2061  ck-Cover Texts a
│ │ │ +00000210: 7320 696e 2028 6129 0a20 2020 2020 6265  s in (a).     be
│ │ │ +00000220: 6c6f 772e 2020 4120 636f 7079 206f 6620  low.  A copy of 
│ │ │ +00000230: 7468 6520 6c69 6365 6e73 6520 6973 2069  the license is i
│ │ │ +00000240: 6e63 6c75 6465 6420 696e 2074 6865 2073  ncluded in the s
│ │ │ +00000250: 6563 7469 6f6e 2065 6e74 6974 6c65 640a  ection entitled.
│ │ │ +00000260: 2020 2020 2022 474e 5520 4672 6565 2044       "GNU Free D
│ │ │ +00000270: 6f63 756d 656e 7461 7469 6f6e 204c 6963  ocumentation Lic
│ │ │ +00000280: 656e 7365 222e 0a0a 2020 2020 2028 6129  ense"...     (a)
│ │ │ +00000290: 2054 6865 2046 5346 2773 2042 6163 6b2d   The FSF's Back-
│ │ │ +000002a0: 436f 7665 7220 5465 7874 2069 733a 2022  Cover Text is: "
│ │ │ +000002b0: 596f 7520 6861 7665 2066 7265 6564 6f6d  You have freedom
│ │ │ +000002c0: 2074 6f20 636f 7079 2061 6e64 0a20 2020   to copy and.   
│ │ │ +000002d0: 2020 6d6f 6469 6679 2074 6869 7320 474e    modify this GN
│ │ │ +000002e0: 5520 4d61 6e75 616c 2c20 6c69 6b65 2047  U Manual, like G
│ │ │ +000002f0: 4e55 2073 6f66 7477 6172 652e 2020 436f  NU software.  Co
│ │ │ +00000300: 7069 6573 2070 7562 6c69 7368 6564 2062  pies published b
│ │ │ +00000310: 7920 7468 650a 2020 2020 2046 7265 6520  y the.     Free 
│ │ │ +00000320: 536f 6674 7761 7265 2046 6f75 6e64 6174  Software Foundat
│ │ │ +00000330: 696f 6e20 7261 6973 6520 6675 6e64 7320  ion raise funds 
│ │ │ +00000340: 666f 7220 474e 5520 6465 7665 6c6f 706d  for GNU developm
│ │ │ +00000350: 656e 742e 220a 494e 464f 2d44 4952 2d53  ent.".INFO-DIR-S
│ │ │ +00000360: 4543 5449 4f4e 2041 7263 6869 7669 6e67  ECTION Archiving
│ │ │ +00000370: 0a53 5441 5254 2d49 4e46 4f2d 4449 522d  .START-INFO-DIR-
│ │ │ +00000380: 454e 5452 590a 2a20 4370 696f 3a20 2863  ENTRY.* Cpio: (c
│ │ │ +00000390: 7069 6f29 2e20 2020 2020 2020 2020 2020  pio).           
│ │ │ +000003a0: 2020 2020 2020 436f 7079 2d69 6e2d 636f        Copy-in-co
│ │ │ +000003b0: 7079 2d6f 7574 2061 7263 6869 7665 7220  py-out archiver 
│ │ │ +000003c0: 746f 2074 6170 6520 6f72 2064 6973 6b2e  to tape or disk.
│ │ │ +000003d0: 0a45 4e44 2d49 4e46 4f2d 4449 522d 454e  .END-INFO-DIR-EN
│ │ │ +000003e0: 5452 590a 0a1f 0a46 696c 653a 2063 7069  TRY....File: cpi
│ │ │ +000003f0: 6f2e 696e 666f 2c20 204e 6f64 653a 2054  o.info,  Node: T
│ │ │ +00000400: 6f70 2c20 204e 6578 743a 2049 6e74 726f  op,  Next: Intro
│ │ │ +00000410: 6475 6374 696f 6e2c 2020 5570 3a20 2864  duction,  Up: (d
│ │ │ +00000420: 6972 290a 0a47 4e55 2043 5049 4f0a 2a2a  ir)..GNU CPIO.**
│ │ │ +00000430: 2a2a 2a2a 2a2a 0a0a 5468 6973 206d 616e  ******..This man
│ │ │ +00000440: 7561 6c20 646f 6375 6d65 6e74 7320 474e  ual documents GN
│ │ │ +00000450: 5520 6370 696f 2028 7665 7273 696f 6e20  U cpio (version 
│ │ │ +00000460: 322e 3135 2c20 3234 2053 6570 7465 6d62  2.15, 24 Septemb
│ │ │ +00000470: 6572 2032 3032 3629 2e0a 0a20 2020 436f  er 2026)...   Co
│ │ │ +00000480: 7079 7269 6768 7420 c2a9 2031 3939 352d  pyright .. 1995-
│ │ │ +00000490: 3230 3234 2046 7265 6520 536f 6674 7761  2024 Free Softwa
│ │ │ +000004a0: 7265 2046 6f75 6e64 6174 696f 6e2c 2049  re Foundation, I
│ │ │ +000004b0: 6e63 2e0a 0a20 2020 2020 5065 726d 6973  nc...     Permis
│ │ │ +000004c0: 7369 6f6e 2069 7320 6772 616e 7465 6420  sion is granted 
│ │ │ +000004d0: 746f 2063 6f70 792c 2064 6973 7472 6962  to copy, distrib
│ │ │ +000004e0: 7574 6520 616e 642f 6f72 206d 6f64 6966  ute and/or modif
│ │ │ +000004f0: 7920 7468 6973 0a20 2020 2020 646f 6375  y this.     docu
│ │ │ +00000500: 6d65 6e74 2075 6e64 6572 2074 6865 2074  ment under the t
│ │ │ +00000510: 6572 6d73 206f 6620 7468 6520 474e 5520  erms of the GNU 
│ │ │ +00000520: 4672 6565 2044 6f63 756d 656e 7461 7469  Free Documentati
│ │ │ +00000530: 6f6e 204c 6963 656e 7365 2c0a 2020 2020  on License,.    
│ │ │ +00000540: 2056 6572 7369 6f6e 2031 2e32 206f 7220   Version 1.2 or 
│ │ │ +00000550: 616e 7920 6c61 7465 7220 7665 7273 696f  any later versio
│ │ │ +00000560: 6e20 7075 626c 6973 6865 6420 6279 2074  n published by t
│ │ │ +00000570: 6865 2046 7265 6520 536f 6674 7761 7265  he Free Software
│ │ │ +00000580: 0a20 2020 2020 466f 756e 6461 7469 6f6e  .     Foundation
│ │ │ +00000590: 3b20 7769 7468 206e 6f20 496e 7661 7269  ; with no Invari
│ │ │ +000005a0: 616e 7420 5365 6374 696f 6e73 2c20 7769  ant Sections, wi
│ │ │ +000005b0: 7468 2074 6865 2046 726f 6e74 2d43 6f76  th the Front-Cov
│ │ │ +000005c0: 6572 2074 6578 7473 0a20 2020 2020 6265  er texts.     be
│ │ │ +000005d0: 696e 6720 2241 2047 4e55 204d 616e 7561  ing "A GNU Manua
│ │ │ +000005e0: 6c22 2c20 616e 6420 7769 7468 2074 6865  l", and with the
│ │ │ +000005f0: 2042 6163 6b2d 436f 7665 7220 5465 7874   Back-Cover Text
│ │ │ +00000600: 7320 6173 2069 6e20 2861 290a 2020 2020  s as in (a).    
│ │ │ +00000610: 2062 656c 6f77 2e20 2041 2063 6f70 7920   below.  A copy 
│ │ │ +00000620: 6f66 2074 6865 206c 6963 656e 7365 2069  of the license i
│ │ │ +00000630: 7320 696e 636c 7564 6564 2069 6e20 7468  s included in th
│ │ │ +00000640: 6520 7365 6374 696f 6e20 656e 7469 746c  e section entitl
│ │ │ +00000650: 6564 0a20 2020 2020 2247 4e55 2046 7265  ed.     "GNU Fre
│ │ │ +00000660: 6520 446f 6375 6d65 6e74 6174 696f 6e20  e Documentation 
│ │ │ +00000670: 4c69 6365 6e73 6522 2e0a 0a20 2020 2020  License"...     
│ │ │ +00000680: 2861 2920 5468 6520 4653 4627 7320 4261  (a) The FSF's Ba
│ │ │ +00000690: 636b 2d43 6f76 6572 2054 6578 7420 6973  ck-Cover Text is
│ │ │ +000006a0: 3a20 2259 6f75 2068 6176 6520 6672 6565  : "You have free
│ │ │ +000006b0: 646f 6d20 746f 2063 6f70 7920 616e 640a  dom to copy and.
│ │ │ +000006c0: 2020 2020 206d 6f64 6966 7920 7468 6973       modify this
│ │ │ +000006d0: 2047 4e55 204d 616e 7561 6c2c 206c 696b   GNU Manual, lik
│ │ │ +000006e0: 6520 474e 5520 736f 6674 7761 7265 2e20  e GNU software. 
│ │ │ +000006f0: 2043 6f70 6965 7320 7075 626c 6973 6865   Copies publishe
│ │ │ +00000700: 6420 6279 2074 6865 0a20 2020 2020 4672  d by the.     Fr
│ │ │ +00000710: 6565 2053 6f66 7477 6172 6520 466f 756e  ee Software Foun
│ │ │ +00000720: 6461 7469 6f6e 2072 6169 7365 2066 756e  dation raise fun
│ │ │ +00000730: 6473 2066 6f72 2047 4e55 2064 6576 656c  ds for GNU devel
│ │ │ +00000740: 6f70 6d65 6e74 2e22 0a0a 2020 2047 4e55  opment."..   GNU
│ │ │ +00000750: 20e2 8098 6370 696f e280 9920 6973 2061   ...cpio... is a
│ │ │ +00000760: 2074 6f6f 6c20 666f 7220 6372 6561 7469   tool for creati
│ │ │ +00000770: 6e67 2061 6e64 2065 7874 7261 6374 696e  ng and extractin
│ │ │ +00000780: 6720 6172 6368 6976 6573 2c20 6f72 2063  g archives, or c
│ │ │ +00000790: 6f70 7969 6e67 0a66 696c 6573 2066 726f  opying.files fro
│ │ │ +000007a0: 6d20 6f6e 6520 706c 6163 6520 746f 2061  m one place to a
│ │ │ +000007b0: 6e6f 7468 6572 2e20 2049 7420 6861 6e64  nother.  It hand
│ │ │ +000007c0: 6c65 7320 6120 6e75 6d62 6572 206f 6620  les a number of 
│ │ │ +000007d0: e280 9863 7069 6fe2 8099 2066 6f72 6d61  ...cpio... forma
│ │ │ +000007e0: 7473 0a61 7320 7765 6c6c 2061 7320 7265  ts.as well as re
│ │ │ +000007f0: 6164 696e 6720 616e 6420 7772 6974 696e  ading and writin
│ │ │ +00000800: 6720 e280 9874 6172 e280 9920 6669 6c65  g ...tar... file
│ │ │ +00000810: 732e 2020 5468 6973 2069 7320 7468 6520  s.  This is the 
│ │ │ +00000820: 6669 7273 7420 6564 6974 696f 6e0a 6f66  first edition.of
│ │ │ +00000830: 2074 6865 2047 4e55 20e2 8098 6370 696f   the GNU ...cpio
│ │ │ +00000840: e280 9920 646f 6375 6d65 6e74 6174 696f  ... documentatio
│ │ │ +00000850: 6e20 616e 6420 6973 2063 6f6e 7369 7374  n and is consist
│ │ │ +00000860: 656e 7420 7769 7468 2032 2e31 352e 0a0a  ent with 2.15...
│ │ │ +00000870: 2a20 4d65 6e75 3a0a 0a2a 2049 6e74 726f  * Menu:..* Intro
│ │ │ +00000880: 6475 6374 696f 6e3a 3a0a 2a20 5475 746f  duction::.* Tuto
│ │ │ +00000890: 7269 616c 3a3a 2020 2020 2020 2020 2020  rial::          
│ │ │ +000008a0: 2020 2020 2020 2020 2020 4765 7474 696e            Gettin
│ │ │ +000008b0: 6720 7374 6172 7465 642e 0a2a 2049 6e76  g started..* Inv
│ │ │ +000008c0: 6f6b 696e 6720 6370 696f 3a3a 2020 2020  oking cpio::    
│ │ │ +000008d0: 2020 2020 2020 2020 2020 2048 6f77 2074             How t
│ │ │ +000008e0: 6f20 696e 766f 6b65 20e2 8098 6370 696f  o invoke ...cpio
│ │ │ +000008f0: e280 992e 0a2a 204d 6564 6961 3a3a 2020  .....* Media::  
│ │ │  00000900: 2020 2020 2020 2020 2020 2020 2020 2020                  

(etc)
```
### Notify maintainers

This seems to be a classical case of the build date (rather than the source date) leaking into the documentation. I checked and SOURCE_DATE_EPOCH is correctly set to the date of the source package - so it seems the fix should be either to remove the reference to `UPDATED` from the `doc/cpio.texi`, or help the documentation processor to populate `UPDATED` with `SOURCE_DATE_EPOCH` if set.

This package does not currently list any maintainers.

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
GitHub: https://github.com/NixOS/nixpkgs/issues/566543
