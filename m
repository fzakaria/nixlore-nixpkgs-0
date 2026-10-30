From: "rntpts" <rntpts@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] telepresence2: enable structuredAttrs
Date: Fri, 30 Oct 2026 11:18:40 +0000
Message-ID: <580937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580937
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

only changes the order of the values of `github.com/telepresenceio/telepresence/v2/pkg/version.HelmVersion.str` and `github.com/telepresenceio/telepresence/v2/pkg/version.Version.str` and their pointers

diffoscope output
```
--- /nix/store/40ywqv4fpklrh7c16z10kcxsw9lvkif1-telepresence2-2.31.2
+++ /nix/store/g0v54rssgj6k572hgxham98qzz25hymy-telepresence2-2.31.2
│   --- /nix/store/40ywqv4fpklrh7c16z10kcxsw9lvkif1-telepresence2-2.31.2/bin
├── +++ /nix/store/g0v54rssgj6k572hgxham98qzz25hymy-telepresence2-2.31.2/bin
│ │   --- /nix/store/40ywqv4fpklrh7c16z10kcxsw9lvkif1-telepresence2-2.31.2/bin/telepresence
│ ├── +++ /nix/store/g0v54rssgj6k572hgxham98qzz25hymy-telepresence2-2.31.2/bin/telepresence
│ │ ├── readelf --wide --symbols {}
│ │ │ @@ -1969,15 +1969,15 @@
│ │ │    1965: 0000000002c62d00   360 FUNC    GLOBAL DEFAULT   12 k8s.io/client-go/applyconfigurations/core/v1.(*NodeAffinityApplyConfiguration).WithPreferredDuringSchedulingIgnoredDuringExecution
│ │ │    1966: 0000000003f2fd71    12 OBJECT  GLOBAL DEFAULT   14 type:.fhIbe2/C
│ │ │    1967: 0000000003e3f8a0   133 FUNC    GLOBAL DEFAULT   12 github.com/telepresenceio/go-fuseftp/pkg/fs.info.SetAddress
│ │ │    1968: 00000000045f6d40   168 OBJECT  GLOBAL DEFAULT   14 type:AL799kxv
│ │ │    1969: 0000000003dbeb80  1992 FUNC    GLOBAL DEFAULT   12 net/http/pprof.Index
│ │ │    1970: 0000000004094400    56 OBJECT  GLOBAL DEFAULT   14 type:0BGjKxGe
│ │ │    1971: 0000000003f38711    13 OBJECT  GLOBAL DEFAULT   14 type:.gr5KKHA1
│ │ │ +  1972: 0000000004c77fd0     8 OBJECT  GLOBAL DEFAULT   14 github.com/telepresenceio/telepresence/v2/pkg/version.HelmVersion.str
│ │ │ -  1972: 0000000004c77fd8     8 OBJECT  GLOBAL DEFAULT   14 github.com/telepresenceio/telepresence/v2/pkg/version.HelmVersion.str
│ │ │    1973: 00000000043a8bc0   104 OBJECT  GLOBAL DEFAULT   14 type:TKTmrvtA
│ │ │    1974: 0000000002431300  5438 FUNC    GLOBAL DEFAULT   12 k8s.io/api/core/v1.(*ISCSIVolumeSource).Unmarshal
│ │ │    1975: 0000000006ea15a8     8 OBJECT  GLOBAL DEFAULT   32 k8s.io/api/apps/v1beta1.map_StatefulSet
│ │ │    1976: 0000000003f571e5    18 OBJECT  GLOBAL DEFAULT   14 type:.+GFXJyrJ
│ │ │    1977: 0000000003e1eaa0     1 FUNC    GLOBAL DEFAULT   12 github.com/telepresenceio/go-fuseftp/rpc.(*VersionInfo).ProtoMessage
│ │ │    1978: 00000000043635c0    96 OBJECT  GLOBAL DEFAULT   14 type:ORyBMTYe
│ │ │    1979: 0000000002346360    92 FUNC    GLOBAL DEFAULT   12 k8s.io/api/core/v1.(*VsphereVirtualDiskVolumeSource).Reset
│ │ │ @@ -53411,15 +53411,15 @@
│ │ │   53407: 0000000001ab69a0   123 FUNC    GLOBAL DEFAULT   12 net.(*UnixListener).SetDeadline
│ │ │   53408: 00000000044823e0   120 OBJECT  GLOBAL DEFAULT   14 type:PezIQyWT
│ │ │   53409: 0000000001aa3f40  1656 FUNC    GLOBAL DEFAULT   12 net.(*Resolver).goLookupMX
│ │ │   53410: 00000000040340fe    46 OBJECT  GLOBAL DEFAULT   14 type:.A/4zILV2
│ │ │   53411: 0000000004286267    76 OBJECT  GLOBAL DEFAULT   14 type:.BAiRL/Iv
│ │ │   53412: 0000000003942ec0   127 FUNC    GLOBAL DEFAULT   12 github.com/puzpuzpuz/xsync/v4.(*Map[string,github.com/telepresenceio/telepresence/v2/pkg/informer.GlobalFactory]).AllRelaxed
│ │ │   53413: 0000000001b3c880   445 FUNC    GLOBAL DEFAULT   12 regexp.(*Regexp).FindAllString.func1
│ │ │ + 53414: 0000000004c77fd8     8 OBJECT  GLOBAL DEFAULT   14 github.com/telepresenceio/telepresence/v2/pkg/version.Version.str
│ │ │ - 53414: 0000000004c77fd0     8 OBJECT  GLOBAL DEFAULT   14 github.com/telepresenceio/telepresence/v2/pkg/version.Version.str
│ │ │   53415: 0000000003d5b780   146 FUNC    GLOBAL DEFAULT   12 github.com/miekg/dns.(*compressionMap).find
│ │ │   53416: 0000000003aaafe0  2437 FUNC    GLOBAL DEFAULT   12 oras.land/oras-go/v2/registry/remote.(*manifestStore).indexReferrersForPush
│ │ │   53417: 0000000004184140    64 OBJECT  GLOBAL DEFAULT   14 type:H8topUPx
│ │ │   53418: 000000000455b440   144 OBJECT  GLOBAL DEFAULT   14 type:BrO7aSrZ
│ │ │   53419: 0000000003f38ee3    13 OBJECT  GLOBAL DEFAULT   14 type:.rIVKmi/r
│ │ │   53420: 0000000003f669a3    20 OBJECT  GLOBAL DEFAULT   14 type:.BWDE/gdD
│ │ │   53421: 00000000034cc580   453 FUNC    GLOBAL DEFAULT   12 gvisor.dev/gvisor/pkg/tcpip/stack.(*AddressableEndpointState).MainAddress
│ │ ├── readelf --wide --decompress --hex-dump=.rodata {}
│ │ │ @@ -877561,15 +877561,15 @@
│ │ │    0x04c77f60 383f4fd2 d892c9c0 96bc2a58 bc2734c1 8?O.......*X.'4.
│ │ │    0x04c77f70 769129d3 ea1f71c1 315abe3c e0af89c1 v.)...q.1Z.<....
│ │ │    0x04c77f80 c0e40f04 00000000 00e50f04 00000000 ................
│ │ │    0x04c77f90 40e50f04 00000000 80e50f04 00000000 @...............
│ │ │    0x04c77fa0 a06e3104 00000000 a06e3104 00000000 .n1......n1.....
│ │ │    0x04c77fb0 ffffffff ffff3f43 ffffffff ffff3fc3 ......?C......?.
│ │ │    0x04c77fc0 ffffffff ffffffff 00bc1004 00000000 ................
│ │ │ +  0x04c77fd0 76332e32 312e3300 76322e33 312e3200 v3.21.3.v2.31.2.
│ │ │ -  0x04c77fd0 76322e33 312e3200 76332e32 312e3300 v2.31.2.v3.21.3.
│ │ │    0x04c77fe0 e07cdb06 00000000 48e036d7 a7829b07 .|......H.6.....
│ │ │    0x04c77ff0 e2dc118d 572fccb2 38cf678f e5d80b5f ....W/..8.g...._
│ │ │    0x04c78000 1bca7fef 559e0103 180400d6 b911f16e ....U..........n
│ │ │    0x04c78010 56e727b5 d6db2529 874371c9 b75d311f V.'...%).Cq..]1.
│ │ │    0x04c78020 1d4b6641 4a20991f 5718e1c7 c7f7bc4a .KfAJ ..W......J
│ │ │    0x04c78030 22819c79 42e8b509 fe2812c2 e36ecc0e "..yB....(...n..
│ │ │    0x04c78040 15010e4c 837187fb 753bd38d dbf89f7a ...L.q..u;.....z
│ │ ├── readelf --wide --decompress --hex-dump=.data {}
│ │ │ @@ -561,16 +561,16 @@
│ │ │    0x06d732e0 e0cac804 00000000 1033d706 00000000 .........3......
│ │ │    0x06d732f0 e0cac804 00000000 2033d706 00000000 ........ 3......
│ │ │    0x06d73300 04a99f04 00000000 5b000000 00000000 ........[.......
│ │ │    0x06d73310 66ff9704 00000000 28000000 00000000 f.......(.......
│ │ │    0x06d73320 d2899604 00000000 21000000 00000000 ........!.......
│ │ │    0x06d73330 17989304 00000000 13000000 00000000 ................
│ │ │    0x06d73340 40586b04 00000000 00000000 00000000 @Xk.............
│ │ │ +  0x06d73350 d87fc704 00000000 07000000 00000000 ................
│ │ │ +  0x06d73360 d07fc704 00000000 07000000 00000000 ................
│ │ │ -  0x06d73350 d07fc704 00000000 07000000 00000000 ................
│ │ │ -  0x06d73360 d87fc704 00000000 07000000 00000000 ................
│ │ │    0x06d73370 20535704 00000000 00000000 00000000  SW.............
│ │ │    0x06d73380 b8a0c604 00000000 b0a0c604 00000000 ................
│ │ │    0x06d73390 e0cac804 00000000 b033d706 00000000 .........3......
│ │ │    0x06d733a0 e0cac804 00000000 c033d706 00000000 .........3......
│ │ │    0x06d733b0 b5ca9704 00000000 27000000 00000000 ........'.......
│ │ │    0x06d733c0 dcca9704 00000000 27000000 00000000 ........'.......
│ │ │    0x06d733d0 4fcd9404 00000000 19000000 00000000 O...............
```
## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/580937
base-commit: 086873f31aea9365cb77f2df5620aadd1ac74acc
