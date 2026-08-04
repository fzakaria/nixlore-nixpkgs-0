From: "vietNGit" <vietNGit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Obsidian: Cannot build obsidian-1.13.4 on aarch64-darwin
Date: Tue, 04 Aug 2026 16:46:04 +0000
Message-ID: <549208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/549208
X-GitHub-Login: vietNGit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

Cannot build nix darwin system after updating nixpkgs lock on unstable branch

### Steps to reproduce

Given I already have obsidian pkg in environment.systemPackages option, run `nix flake update` then run `darwin-rebuild switch`, the error then appear as follows:
```
error: Cannot build '/nix/store/shvirpm1ydxby4npkbbw4ij33p9dgbjz-obsidian-1.13.4.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/0d1d7w874fhw3cw3zmlcc9lp3611a8n0-obsidian-1.13.4
       Last 25 log lines:
       > Method = Copy Zero2 ZLIB CRC
       > Blocks = 524
       > Cluster Size = 1048576
       > Checksum = 54D3BD1F
       > ID = 4
       > --
       > Path = 4.hfs
       > Type = HFS
       > Physical Size = 546324480
       > Method = HFS+
       > Cluster Size = 4096
       > Free Space = 3080192
       > Created = 2026-07-29 12:51:08
       > Modified = 2026-07-29 19:51:16
       >
       > Everything is Ok
       >
       > Folders: 326
       > Files: 296
       > Alternate Streams: 920
       > Alternate Streams Size: 2189899
       > Size:       538795457
       > Compressed: 228041400
       > source root is Obsidian.app
       > chmod: cannot access 'Obsidian.app': No such file or directory
       For full logs, run:
         nix log /nix/store/shvirpm1ydxby4npkbbw4ij33p9dgbjz-obsidian-1.13.4.drv
error: Cannot build '/nix/store/661czzqgb7br7lgvdhxv6xvapsl55r0y-system-applications.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/c53hfwlpr51wyk5iiq8xvknncfcb66a0-system-applications
error: Cannot build '/nix/store/nzv25ah4gimlgwlwlk119bd609acgf4i-system-path.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/gr6zm7n5cv9i4dr1k12k9f2ilnlc910k-system-path
error: Cannot build '/nix/store/qfajd6cy3l4rwh88p7nrirry5qdz498m-darwin-system-26.11.15abb8c.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/2s3yn6h3xvjvkmxj12vmkksdyxpjv5gs-darwin-system-26.11.15abb8c
```

### Expected behaviour

I should be able to run `darwin-rebuild switch` without any error since I only update the lock

### Screenshots

_No response_

### Relevant log output

```console
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/w4cpwv0cxxrrqg3gx51a4xx05jdyghgn-Obsidian-1.13.4.dmg

7-Zip (z) 26.02 (arm64) : Copyright (c) 1999-2026 Igor Pavlov : 2026-06-25
 64-bit arm_v:8-A locale=en_US.UTF-8 Threads:18 OPEN_MAX:1048576, ASM

Scanning the drive for archives:
  0M Scan /nix/store/                     1 file, 228041400 bytes (218 MiB)

Extracting archive: /nix/store/w4cpwv0cxxrrqg3gx51a4xx05jdyghgn-Obsidian-1.13.4.dmg
  7% Open         --
Path = /nix/store/w4cpwv0cxxrrqg3gx51a4xx05jdyghgn-Obsidian-1.13.4.dmg
Type = Dmg
Physical Size = 228041400
Method = Copy Zero2 ZLIB CRC
Blocks = 531
Cluster Size = 1048576
Comment = 
{
unpack-size: 546365440
ID: f53fa461d187418e990125198b7020c0
master-checksum: CRC: 52624E8A
pack-checksum: CRC: C1DF9820
pack-offset: 0
pack-length: 228001917
xml-offset: 228001917
xml-length: 38971
}
----
Path = 4.hfs
Size = 546324480
Packed Size = 228001515
Comment = disk image (Apple_HFS : 4)
Method = Copy Zero2 ZLIB CRC
Blocks = 524
Cluster Size = 1048576
Checksum = 54D3BD1F
ID = 4
--
Path = 4.hfs
Type = HFS
Physical Size = 546324480
Method = HFS+
Cluster Size = 4096
Free Space = 3080192
Created = 2026-07-29 12:51:08
Modified = 2026-07-29 19:51:16

  0%     10% 111 - Obsidian 1.13.4-universal/Obsid . k/Versions/A/Electron Framework                                                                             20% 111 - Obsidian 1.13.4-universal/Obsid . k/Versions/A/Electron Framework                                                                             31% 111 - Obsidian 1.13.4-universal/Obsid . k/Versions/A/Electron Framework                                                                             44% 111 - Obsidian 1.13.4-universal/Obsid . k/Versions/A/Electron Framework                                                                             55% 111 - Obsidian 1.13.4-universal/Obsid . k/Versions/A/Electron Framework                                                                             66% 111 - Obsidian 1.13.4-universal/Obsid . k/Versions/A/Electron Framework                                                                             79% 214 - Obsidian 1.13.4-universal/Obsid . /Versions/A/Resources/icudtl.dat                                                                              93% 566 - Obsidian 1.13.4-universal/Obsidi . sions/A/Libraries/libGLESv2.dylib                                                                               Everything is Ok

Folders: 326
Files: 296
Alternate Streams: 920
Alternate Streams Size: 2189899
Size:       538795457
Compressed: 228041400
source root is Obsidian.app
chmod: cannot access 'Obsidian.app': No such file or directory
```

### Additional context

_No response_

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 25.6.0, macOS 26.6`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.34.8`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/store/p9br0y2kmil5j5k85jczva3kdqy6hmnj-source`

### Are you using nix-darwin?

Yes, I am using nix-darwin.

### Notify maintainers

@ConradMearns @zaninime @kashw2 @w-lfchen @Prince213

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+darwin%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/549208
