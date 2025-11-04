From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] lib.strings.escapePythonBytes: replace filesystem lookup with programmatic generation
Date: Tue, 04 Nov 2025 15:12:53 +0000
Message-ID: <458502.patch.01960fc9ab49@nixpkgs.nixlore.dev>
In-Reply-To: <458502@nixpkgs.nixlore.dev>
References: <458502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458502/commits/01960fc9ab4962068f4d988d3e2211ae8361327d
X-GitHub-Login: Jayman2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The previous implementation used 256 individual files (one per byte value
0x01-0xFF) to build the byte-to-hex lookup table. This filesystem-based
approach was difficult to maintain, required special .gitattributes handling,
and was an unusual pattern in the codebase.

The new implementation generates the lookup table programmatically by
reading from the existing test file (which was previously located at
lib/tests/python/all-bytes-except-null.bin) and using simple arithmetic
to compute hex representations.

This change also moves that test file from lib/tests/python/all-bytes-except-null.bin
to lib/byte-to-hex-table/all-bytes-except-null.bin since it is now used by more
than just the tests.

Co-authored-by: Jason Yundt <jason@jasonyundt.email>
---
 ci/default.nix                                |  8 ---
 lib/byte-to-hex-table/.gitattributes          |  5 --
 lib/byte-to-hex-table/01                      |  1 -
 lib/byte-to-hex-table/02                      |  1 -
 lib/byte-to-hex-table/03                      |  1 -
 lib/byte-to-hex-table/04                      |  1 -
 lib/byte-to-hex-table/05                      |  1 -
 lib/byte-to-hex-table/06                      |  1 -
 lib/byte-to-hex-table/07                      |  1 -
 lib/byte-to-hex-table/08                      |  1 -
 lib/byte-to-hex-table/09                      |  1 -
 lib/byte-to-hex-table/0A                      |  1 -
 lib/byte-to-hex-table/0B                      |  1 -
 lib/byte-to-hex-table/0C                      |  1 -
 lib/byte-to-hex-table/0D                      |  1 -
 lib/byte-to-hex-table/0E                      |  1 -
 lib/byte-to-hex-table/0F                      |  1 -
 lib/byte-to-hex-table/10                      |  1 -
 lib/byte-to-hex-table/11                      |  1 -
 lib/byte-to-hex-table/12                      |  1 -
 lib/byte-to-hex-table/13                      |  1 -
 lib/byte-to-hex-table/14                      |  1 -
 lib/byte-to-hex-table/15                      |  1 -
 lib/byte-to-hex-table/16                      |  1 -
 lib/byte-to-hex-table/17                      |  1 -
 lib/byte-to-hex-table/18                      |  1 -
 lib/byte-to-hex-table/19                      |  1 -
 lib/byte-to-hex-table/1A                      |  1 -
 lib/byte-to-hex-table/1B                      |  1 -
 lib/byte-to-hex-table/1C                      |  1 -
 lib/byte-to-hex-table/1D                      |  1 -
 lib/byte-to-hex-table/1E                      |  1 -
 lib/byte-to-hex-table/1F                      |  1 -
 lib/byte-to-hex-table/20                      |  1 -
 lib/byte-to-hex-table/21                      |  1 -
 lib/byte-to-hex-table/22                      |  1 -
 lib/byte-to-hex-table/23                      |  1 -
 lib/byte-to-hex-table/24                      |  1 -
 lib/byte-to-hex-table/25                      |  1 -
 lib/byte-to-hex-table/26                      |  1 -
 lib/byte-to-hex-table/27                      |  1 -
 lib/byte-to-hex-table/28                      |  1 -
 lib/byte-to-hex-table/29                      |  1 -
 lib/byte-to-hex-table/2A                      |  1 -
 lib/byte-to-hex-table/2B                      |  1 -
 lib/byte-to-hex-table/2C                      |  1 -
 lib/byte-to-hex-table/2D                      |  1 -
 lib/byte-to-hex-table/2E                      |  1 -
 lib/byte-to-hex-table/2F                      |  1 -
 lib/byte-to-hex-table/30                      |  1 -
 lib/byte-to-hex-table/31                      |  1 -
 lib/byte-to-hex-table/32                      |  1 -
 lib/byte-to-hex-table/33                      |  1 -
 lib/byte-to-hex-table/34                      |  1 -
 lib/byte-to-hex-table/35                      |  1 -
 lib/byte-to-hex-table/36                      |  1 -
 lib/byte-to-hex-table/37                      |  1 -
 lib/byte-to-hex-table/38                      |  1 -
 lib/byte-to-hex-table/39                      |  1 -
 lib/byte-to-hex-table/3A                      |  1 -
 lib/byte-to-hex-table/3B                      |  1 -
 lib/byte-to-hex-table/3C                      |  1 -
 lib/byte-to-hex-table/3D                      |  1 -
 lib/byte-to-hex-table/3E                      |  1 -
 lib/byte-to-hex-table/3F                      |  1 -
 lib/byte-to-hex-table/40                      |  1 -
 lib/byte-to-hex-table/41                      |  1 -
 lib/byte-to-hex-table/42                      |  1 -
 lib/byte-to-hex-table/43                      |  1 -
 lib/byte-to-hex-table/44                      |  1 -
 lib/byte-to-hex-table/45                      |  1 -
 lib/byte-to-hex-table/46                      |  1 -
 lib/byte-to-hex-table/47                      |  1 -
 lib/byte-to-hex-table/48                      |  1 -
 lib/byte-to-hex-table/49                      |  1 -
 lib/byte-to-hex-table/4A                      |  1 -
 lib/byte-to-hex-table/4B                      |  1 -
 lib/byte-to-hex-table/4C                      |  1 -
 lib/byte-to-hex-table/4D                      |  1 -
 lib/byte-to-hex-table/4E                      |  1 -
 lib/byte-to-hex-table/4F                      |  1 -
 lib/byte-to-hex-table/50                      |  1 -
 lib/byte-to-hex-table/51                      |  1 -
 lib/byte-to-hex-table/52                      |  1 -
 lib/byte-to-hex-table/53                      |  1 -
 lib/byte-to-hex-table/54                      |  1 -
 lib/byte-to-hex-table/55                      |  1 -
 lib/byte-to-hex-table/56                      |  1 -
 lib/byte-to-hex-table/57                      |  1 -
 lib/byte-to-hex-table/58                      |  1 -
 lib/byte-to-hex-table/59                      |  1 -
 lib/byte-to-hex-table/5A                      |  1 -
 lib/byte-to-hex-table/5B                      |  1 -
 lib/byte-to-hex-table/5C                      |  1 -
 lib/byte-to-hex-table/5D                      |  1 -
 lib/byte-to-hex-table/5E                      |  1 -
 lib/byte-to-hex-table/5F                      |  1 -
 lib/byte-to-hex-table/60                      |  1 -
 lib/byte-to-hex-table/61                      |  1 -
 lib/byte-to-hex-table/62                      |  1 -
 lib/byte-to-hex-table/63                      |  1 -
 lib/byte-to-hex-table/64                      |  1 -
 lib/byte-to-hex-table/65                      |  1 -
 lib/byte-to-hex-table/66                      |  1 -
 lib/byte-to-hex-table/67                      |  1 -
 lib/byte-to-hex-table/68                      |  1 -
 lib/byte-to-hex-table/69                      |  1 -
 lib/byte-to-hex-table/6A                      |  1 -
 lib/byte-to-hex-table/6B                      |  1 -
 lib/byte-to-hex-table/6C                      |  1 -
 lib/byte-to-hex-table/6D                      |  1 -
 lib/byte-to-hex-table/6E                      |  1 -
 lib/byte-to-hex-table/6F                      |  1 -
 lib/byte-to-hex-table/70                      |  1 -
 lib/byte-to-hex-table/71                      |  1 -
 lib/byte-to-hex-table/72                      |  1 -
 lib/byte-to-hex-table/73                      |  1 -
 lib/byte-to-hex-table/74                      |  1 -
 lib/byte-to-hex-table/75                      |  1 -
 lib/byte-to-hex-table/76                      |  1 -
 lib/byte-to-hex-table/77                      |  1 -
 lib/byte-to-hex-table/78                      |  1 -
 lib/byte-to-hex-table/79                      |  1 -
 lib/byte-to-hex-table/7A                      |  1 -
 lib/byte-to-hex-table/7B                      |  1 -
 lib/byte-to-hex-table/7C                      |  1 -
 lib/byte-to-hex-table/7D                      |  1 -
 lib/byte-to-hex-table/7E                      |  1 -
 lib/byte-to-hex-table/7F                      |  1 -
 lib/byte-to-hex-table/80                      |  1 -
 lib/byte-to-hex-table/81                      |  1 -
 lib/byte-to-hex-table/82                      |  1 -
 lib/byte-to-hex-table/83                      |  1 -
 lib/byte-to-hex-table/84                      |  1 -
 lib/byte-to-hex-table/85                      |  1 -
 lib/byte-to-hex-table/86                      |  1 -
 lib/byte-to-hex-table/87                      |  1 -
 lib/byte-to-hex-table/88                      |  1 -
 lib/byte-to-hex-table/89                      |  1 -
 lib/byte-to-hex-table/8A                      |  1 -
 lib/byte-to-hex-table/8B                      |  1 -
 lib/byte-to-hex-table/8C                      |  1 -
 lib/byte-to-hex-table/8D                      |  1 -
 lib/byte-to-hex-table/8E                      |  1 -
 lib/byte-to-hex-table/8F                      |  1 -
 lib/byte-to-hex-table/90                      |  1 -
 lib/byte-to-hex-table/91                      |  1 -
 lib/byte-to-hex-table/92                      |  1 -
 lib/byte-to-hex-table/93                      |  1 -
 lib/byte-to-hex-table/94                      |  1 -
 lib/byte-to-hex-table/95                      |  1 -
 lib/byte-to-hex-table/96                      |  1 -
 lib/byte-to-hex-table/97                      |  1 -
 lib/byte-to-hex-table/98                      |  1 -
 lib/byte-to-hex-table/99                      |  1 -
 lib/byte-to-hex-table/9A                      |  1 -
 lib/byte-to-hex-table/9B                      |  1 -
 lib/byte-to-hex-table/9C                      |  1 -
 lib/byte-to-hex-table/9D                      |  1 -
 lib/byte-to-hex-table/9E                      |  1 -
 lib/byte-to-hex-table/9F                      |  1 -
 lib/byte-to-hex-table/A0                      |  1 -
 lib/byte-to-hex-table/A1                      |  1 -
 lib/byte-to-hex-table/A2                      |  1 -
 lib/byte-to-hex-table/A3                      |  1 -
 lib/byte-to-hex-table/A4                      |  1 -
 lib/byte-to-hex-table/A5                      |  1 -
 lib/byte-to-hex-table/A6                      |  1 -
 lib/byte-to-hex-table/A7                      |  1 -
 lib/byte-to-hex-table/A8                      |  1 -
 lib/byte-to-hex-table/A9                      |  1 -
 lib/byte-to-hex-table/AA                      |  1 -
 lib/byte-to-hex-table/AB                      |  1 -
 lib/byte-to-hex-table/AC                      |  1 -
 lib/byte-to-hex-table/AD                      |  1 -
 lib/byte-to-hex-table/AE                      |  1 -
 lib/byte-to-hex-table/AF                      |  1 -
 lib/byte-to-hex-table/B0                      |  1 -
 lib/byte-to-hex-table/B1                      |  1 -
 lib/byte-to-hex-table/B2                      |  1 -
 lib/byte-to-hex-table/B3                      |  1 -
 lib/byte-to-hex-table/B4                      |  1 -
 lib/byte-to-hex-table/B5                      |  1 -
 lib/byte-to-hex-table/B6                      |  1 -
 lib/byte-to-hex-table/B7                      |  1 -
 lib/byte-to-hex-table/B8                      |  1 -
 lib/byte-to-hex-table/B9                      |  1 -
 lib/byte-to-hex-table/BA                      |  1 -
 lib/byte-to-hex-table/BB                      |  1 -
 lib/byte-to-hex-table/BC                      |  1 -
 lib/byte-to-hex-table/BD                      |  1 -
 lib/byte-to-hex-table/BE                      |  1 -
 lib/byte-to-hex-table/BF                      |  1 -
 lib/byte-to-hex-table/C0                      |  1 -
 lib/byte-to-hex-table/C1                      |  1 -
 lib/byte-to-hex-table/C2                      |  1 -
 lib/byte-to-hex-table/C3                      |  1 -
 lib/byte-to-hex-table/C4                      |  1 -
 lib/byte-to-hex-table/C5                      |  1 -
 lib/byte-to-hex-table/C6                      |  1 -
 lib/byte-to-hex-table/C7                      |  1 -
 lib/byte-to-hex-table/C8                      |  1 -
 lib/byte-to-hex-table/C9                      |  1 -
 lib/byte-to-hex-table/CA                      |  1 -
 lib/byte-to-hex-table/CB                      |  1 -
 lib/byte-to-hex-table/CC                      |  1 -
 lib/byte-to-hex-table/CD                      |  1 -
 lib/byte-to-hex-table/CE                      |  1 -
 lib/byte-to-hex-table/CF                      |  1 -
 lib/byte-to-hex-table/D0                      |  1 -
 lib/byte-to-hex-table/D1                      |  1 -
 lib/byte-to-hex-table/D2                      |  1 -
 lib/byte-to-hex-table/D3                      |  1 -
 lib/byte-to-hex-table/D4                      |  1 -
 lib/byte-to-hex-table/D5                      |  1 -
 lib/byte-to-hex-table/D6                      |  1 -
 lib/byte-to-hex-table/D7                      |  1 -
 lib/byte-to-hex-table/D8                      |  1 -
 lib/byte-to-hex-table/D9                      |  1 -
 lib/byte-to-hex-table/DA                      |  1 -
 lib/byte-to-hex-table/DB                      |  1 -
 lib/byte-to-hex-table/DC                      |  1 -
 lib/byte-to-hex-table/DD                      |  1 -
 lib/byte-to-hex-table/DE                      |  1 -
 lib/byte-to-hex-table/DF                      |  1 -
 lib/byte-to-hex-table/E0                      |  1 -
 lib/byte-to-hex-table/E1                      |  1 -
 lib/byte-to-hex-table/E2                      |  1 -
 lib/byte-to-hex-table/E3                      |  1 -
 lib/byte-to-hex-table/E4                      |  1 -
 lib/byte-to-hex-table/E5                      |  1 -
 lib/byte-to-hex-table/E6                      |  1 -
 lib/byte-to-hex-table/E7                      |  1 -
 lib/byte-to-hex-table/E8                      |  1 -
 lib/byte-to-hex-table/E9                      |  1 -
 lib/byte-to-hex-table/EA                      |  1 -
 lib/byte-to-hex-table/EB                      |  1 -
 lib/byte-to-hex-table/EC                      |  1 -
 lib/byte-to-hex-table/ED                      |  1 -
 lib/byte-to-hex-table/EE                      |  1 -
 lib/byte-to-hex-table/EF                      |  1 -
 lib/byte-to-hex-table/F0                      |  1 -
 lib/byte-to-hex-table/F1                      |  1 -
 lib/byte-to-hex-table/F2                      |  1 -
 lib/byte-to-hex-table/F3                      |  1 -
 lib/byte-to-hex-table/F4                      |  1 -
 lib/byte-to-hex-table/F5                      |  1 -
 lib/byte-to-hex-table/F6                      |  1 -
 lib/byte-to-hex-table/F7                      |  1 -
 lib/byte-to-hex-table/F8                      |  1 -
 lib/byte-to-hex-table/F9                      |  1 -
 lib/byte-to-hex-table/FA                      |  1 -
 lib/byte-to-hex-table/FB                      |  1 -
 lib/byte-to-hex-table/FC                      |  1 -
 lib/byte-to-hex-table/FD                      |  1 -
 lib/byte-to-hex-table/FE                      |  1 -
 lib/byte-to-hex-table/FF                      |  1 -
 .../all-bytes-except-null.bin                 |  2 +
 lib/byte-to-hex-table/default.nix             | 68 +++++++++++++++----
 lib/strings.nix                               |  2 +-
 lib/tests/python/all-bytes-except-null.bin    |  2 -
 lib/tests/python/default.nix                  |  2 +-
 262 files changed, 57 insertions(+), 287 deletions(-)
 delete mode 100644 lib/byte-to-hex-table/.gitattributes
 delete mode 100644 lib/byte-to-hex-table/01
 delete mode 100644 lib/byte-to-hex-table/02
 delete mode 100644 lib/byte-to-hex-table/03
 delete mode 100644 lib/byte-to-hex-table/04
 delete mode 100644 lib/byte-to-hex-table/05
 delete mode 100644 lib/byte-to-hex-table/06
 delete mode 100644 lib/byte-to-hex-table/07
 delete mode 100644 lib/byte-to-hex-table/08
 delete mode 100644 lib/byte-to-hex-table/09
 delete mode 100644 lib/byte-to-hex-table/0A
 delete mode 100644 lib/byte-to-hex-table/0B
 delete mode 100644 lib/byte-to-hex-table/0C
 delete mode 100644 lib/byte-to-hex-table/0D
 delete mode 100644 lib/byte-to-hex-table/0E
 delete mode 100644 lib/byte-to-hex-table/0F
 delete mode 100644 lib/byte-to-hex-table/10
 delete mode 100644 lib/byte-to-hex-table/11
 delete mode 100644 lib/byte-to-hex-table/12
 delete mode 100644 lib/byte-to-hex-table/13
 delete mode 100644 lib/byte-to-hex-table/14
 delete mode 100644 lib/byte-to-hex-table/15
 delete mode 100644 lib/byte-to-hex-table/16
 delete mode 100644 lib/byte-to-hex-table/17
 delete mode 100644 lib/byte-to-hex-table/18
 delete mode 100644 lib/byte-to-hex-table/19
 delete mode 100644 lib/byte-to-hex-table/1A
 delete mode 100644 lib/byte-to-hex-table/1B
 delete mode 100644 lib/byte-to-hex-table/1C
 delete mode 100644 lib/byte-to-hex-table/1D
 delete mode 100644 lib/byte-to-hex-table/1E
 delete mode 100644 lib/byte-to-hex-table/1F
 delete mode 100644 lib/byte-to-hex-table/20
 delete mode 100644 lib/byte-to-hex-table/21
 delete mode 100644 lib/byte-to-hex-table/22
 delete mode 100644 lib/byte-to-hex-table/23
 delete mode 100644 lib/byte-to-hex-table/24
 delete mode 100644 lib/byte-to-hex-table/25
 delete mode 100644 lib/byte-to-hex-table/26
 delete mode 100644 lib/byte-to-hex-table/27
 delete mode 100644 lib/byte-to-hex-table/28
 delete mode 100644 lib/byte-to-hex-table/29
 delete mode 100644 lib/byte-to-hex-table/2A
 delete mode 100644 lib/byte-to-hex-table/2B
 delete mode 100644 lib/byte-to-hex-table/2C
 delete mode 100644 lib/byte-to-hex-table/2D
 delete mode 100644 lib/byte-to-hex-table/2E
 delete mode 100644 lib/byte-to-hex-table/2F
 delete mode 100644 lib/byte-to-hex-table/30
 delete mode 100644 lib/byte-to-hex-table/31
 delete mode 100644 lib/byte-to-hex-table/32
 delete mode 100644 lib/byte-to-hex-table/33
 delete mode 100644 lib/byte-to-hex-table/34
 delete mode 100644 lib/byte-to-hex-table/35
 delete mode 100644 lib/byte-to-hex-table/36
 delete mode 100644 lib/byte-to-hex-table/37
 delete mode 100644 lib/byte-to-hex-table/38
 delete mode 100644 lib/byte-to-hex-table/39
 delete mode 100644 lib/byte-to-hex-table/3A
 delete mode 100644 lib/byte-to-hex-table/3B
 delete mode 100644 lib/byte-to-hex-table/3C
 delete mode 100644 lib/byte-to-hex-table/3D
 delete mode 100644 lib/byte-to-hex-table/3E
 delete mode 100644 lib/byte-to-hex-table/3F
 delete mode 100644 lib/byte-to-hex-table/40
 delete mode 100644 lib/byte-to-hex-table/41
 delete mode 100644 lib/byte-to-hex-table/42
 delete mode 100644 lib/byte-to-hex-table/43
 delete mode 100644 lib/byte-to-hex-table/44
 delete mode 100644 lib/byte-to-hex-table/45
 delete mode 100644 lib/byte-to-hex-table/46
 delete mode 100644 lib/byte-to-hex-table/47
 delete mode 100644 lib/byte-to-hex-table/48
 delete mode 100644 lib/byte-to-hex-table/49
 delete mode 100644 lib/byte-to-hex-table/4A
 delete mode 100644 lib/byte-to-hex-table/4B
 delete mode 100644 lib/byte-to-hex-table/4C
 delete mode 100644 lib/byte-to-hex-table/4D
 delete mode 100644 lib/byte-to-hex-table/4E
 delete mode 100644 lib/byte-to-hex-table/4F
 delete mode 100644 lib/byte-to-hex-table/50
 delete mode 100644 lib/byte-to-hex-table/51
 delete mode 100644 lib/byte-to-hex-table/52
 delete mode 100644 lib/byte-to-hex-table/53
 delete mode 100644 lib/byte-to-hex-table/54
 delete mode 100644 lib/byte-to-hex-table/55
 delete mode 100644 lib/byte-to-hex-table/56
 delete mode 100644 lib/byte-to-hex-table/57
 delete mode 100644 lib/byte-to-hex-table/58
 delete mode 100644 lib/byte-to-hex-table/59
 delete mode 100644 lib/byte-to-hex-table/5A
 delete mode 100644 lib/byte-to-hex-table/5B
 delete mode 100644 lib/byte-to-hex-table/5C
 delete mode 100644 lib/byte-to-hex-table/5D
 delete mode 100644 lib/byte-to-hex-table/5E
 delete mode 100644 lib/byte-to-hex-table/5F
 delete mode 100644 lib/byte-to-hex-table/60
 delete mode 100644 lib/byte-to-hex-table/61
 delete mode 100644 lib/byte-to-hex-table/62
 delete mode 100644 lib/byte-to-hex-table/63
 delete mode 100644 lib/byte-to-hex-table/64
 delete mode 100644 lib/byte-to-hex-table/65
 delete mode 100644 lib/byte-to-hex-table/66
 delete mode 100644 lib/byte-to-hex-table/67
 delete mode 100644 lib/byte-to-hex-table/68
 delete mode 100644 lib/byte-to-hex-table/69
 delete mode 100644 lib/byte-to-hex-table/6A
 delete mode 100644 lib/byte-to-hex-table/6B
 delete mode 100644 lib/byte-to-hex-table/6C
 delete mode 100644 lib/byte-to-hex-table/6D
 delete mode 100644 lib/byte-to-hex-table/6E
 delete mode 100644 lib/byte-to-hex-table/6F
 delete mode 100644 lib/byte-to-hex-table/70
 delete mode 100644 lib/byte-to-hex-table/71
 delete mode 100644 lib/byte-to-hex-table/72
 delete mode 100644 lib/byte-to-hex-table/73
 delete mode 100644 lib/byte-to-hex-table/74
 delete mode 100644 lib/byte-to-hex-table/75
 delete mode 100644 lib/byte-to-hex-table/76
 delete mode 100644 lib/byte-to-hex-table/77
 delete mode 100644 lib/byte-to-hex-table/78
 delete mode 100644 lib/byte-to-hex-table/79
 delete mode 100644 lib/byte-to-hex-table/7A
 delete mode 100644 lib/byte-to-hex-table/7B
 delete mode 100644 lib/byte-to-hex-table/7C
 delete mode 100644 lib/byte-to-hex-table/7D
 delete mode 100644 lib/byte-to-hex-table/7E
 delete mode 100644 lib/byte-to-hex-table/7F
 delete mode 100644 lib/byte-to-hex-table/80
 delete mode 100644 lib/byte-to-hex-table/81
 delete mode 100644 lib/byte-to-hex-table/82
 delete mode 100644 lib/byte-to-hex-table/83
 delete mode 100644 lib/byte-to-hex-table/84
 delete mode 100644 lib/byte-to-hex-table/85
 delete mode 100644 lib/byte-to-hex-table/86
 delete mode 100644 lib/byte-to-hex-table/87
 delete mode 100644 lib/byte-to-hex-table/88
 delete mode 100644 lib/byte-to-hex-table/89
 delete mode 100644 lib/byte-to-hex-table/8A
 delete mode 100644 lib/byte-to-hex-table/8B
 delete mode 100644 lib/byte-to-hex-table/8C
 delete mode 100644 lib/byte-to-hex-table/8D
 delete mode 100644 lib/byte-to-hex-table/8E
 delete mode 100644 lib/byte-to-hex-table/8F
 delete mode 100644 lib/byte-to-hex-table/90
 delete mode 100644 lib/byte-to-hex-table/91
 delete mode 100644 lib/byte-to-hex-table/92
 delete mode 100644 lib/byte-to-hex-table/93
 delete mode 100644 lib/byte-to-hex-table/94
 delete mode 100644 lib/byte-to-hex-table/95
 delete mode 100644 lib/byte-to-hex-table/96
 delete mode 100644 lib/byte-to-hex-table/97
 delete mode 100644 lib/byte-to-hex-table/98
 delete mode 100644 lib/byte-to-hex-table/99
 delete mode 100644 lib/byte-to-hex-table/9A
 delete mode 100644 lib/byte-to-hex-table/9B
 delete mode 100644 lib/byte-to-hex-table/9C
 delete mode 100644 lib/byte-to-hex-table/9D
 delete mode 100644 lib/byte-to-hex-table/9E
 delete mode 100644 lib/byte-to-hex-table/9F
 delete mode 100644 lib/byte-to-hex-table/A0
 delete mode 100644 lib/byte-to-hex-table/A1
 delete mode 100644 lib/byte-to-hex-table/A2
 delete mode 100644 lib/byte-to-hex-table/A3
 delete mode 100644 lib/byte-to-hex-table/A4
 delete mode 100644 lib/byte-to-hex-table/A5
 delete mode 100644 lib/byte-to-hex-table/A6
 delete mode 100644 lib/byte-to-hex-table/A7
 delete mode 100644 lib/byte-to-hex-table/A8
 delete mode 100644 lib/byte-to-hex-table/A9
 delete mode 100644 lib/byte-to-hex-table/AA
 delete mode 100644 lib/byte-to-hex-table/AB
 delete mode 100644 lib/byte-to-hex-table/AC
 delete mode 100644 lib/byte-to-hex-table/AD
 delete mode 100644 lib/byte-to-hex-table/AE
 delete mode 100644 lib/byte-to-hex-table/AF
 delete mode 100644 lib/byte-to-hex-table/B0
 delete mode 100644 lib/byte-to-hex-table/B1
 delete mode 100644 lib/byte-to-hex-table/B2
 delete mode 100644 lib/byte-to-hex-table/B3
 delete mode 100644 lib/byte-to-hex-table/B4
 delete mode 100644 lib/byte-to-hex-table/B5
 delete mode 100644 lib/byte-to-hex-table/B6
 delete mode 100644 lib/byte-to-hex-table/B7
 delete mode 100644 lib/byte-to-hex-table/B8
 delete mode 100644 lib/byte-to-hex-table/B9
 delete mode 100644 lib/byte-to-hex-table/BA
 delete mode 100644 lib/byte-to-hex-table/BB
 delete mode 100644 lib/byte-to-hex-table/BC
 delete mode 100644 lib/byte-to-hex-table/BD
 delete mode 100644 lib/byte-to-hex-table/BE
 delete mode 100644 lib/byte-to-hex-table/BF
 delete mode 100644 lib/byte-to-hex-table/C0
 delete mode 100644 lib/byte-to-hex-table/C1
 delete mode 100644 lib/byte-to-hex-table/C2
 delete mode 100644 lib/byte-to-hex-table/C3
 delete mode 100644 lib/byte-to-hex-table/C4
 delete mode 100644 lib/byte-to-hex-table/C5
 delete mode 100644 lib/byte-to-hex-table/C6
 delete mode 100644 lib/byte-to-hex-table/C7
 delete mode 100644 lib/byte-to-hex-table/C8
 delete mode 100644 lib/byte-to-hex-table/C9
 delete mode 100644 lib/byte-to-hex-table/CA
 delete mode 100644 lib/byte-to-hex-table/CB
 delete mode 100644 lib/byte-to-hex-table/CC
 delete mode 100644 lib/byte-to-hex-table/CD
 delete mode 100644 lib/byte-to-hex-table/CE
 delete mode 100644 lib/byte-to-hex-table/CF
 delete mode 100644 lib/byte-to-hex-table/D0
 delete mode 100644 lib/byte-to-hex-table/D1
 delete mode 100644 lib/byte-to-hex-table/D2
 delete mode 100644 lib/byte-to-hex-table/D3
 delete mode 100644 lib/byte-to-hex-table/D4
 delete mode 100644 lib/byte-to-hex-table/D5
 delete mode 100644 lib/byte-to-hex-table/D6
 delete mode 100644 lib/byte-to-hex-table/D7
 delete mode 100644 lib/byte-to-hex-table/D8
 delete mode 100644 lib/byte-to-hex-table/D9
 delete mode 100644 lib/byte-to-hex-table/DA
 delete mode 100644 lib/byte-to-hex-table/DB
 delete mode 100644 lib/byte-to-hex-table/DC
 delete mode 100644 lib/byte-to-hex-table/DD
 delete mode 100644 lib/byte-to-hex-table/DE
 delete mode 100644 lib/byte-to-hex-table/DF
 delete mode 100644 lib/byte-to-hex-table/E0
 delete mode 100644 lib/byte-to-hex-table/E1
 delete mode 100644 lib/byte-to-hex-table/E2
 delete mode 100644 lib/byte-to-hex-table/E3
 delete mode 100644 lib/byte-to-hex-table/E4
 delete mode 100644 lib/byte-to-hex-table/E5
 delete mode 100644 lib/byte-to-hex-table/E6
 delete mode 100644 lib/byte-to-hex-table/E7
 delete mode 100644 lib/byte-to-hex-table/E8
 delete mode 100644 lib/byte-to-hex-table/E9
 delete mode 100644 lib/byte-to-hex-table/EA
 delete mode 100644 lib/byte-to-hex-table/EB
 delete mode 100644 lib/byte-to-hex-table/EC
 delete mode 100644 lib/byte-to-hex-table/ED
 delete mode 100644 lib/byte-to-hex-table/EE
 delete mode 100644 lib/byte-to-hex-table/EF
 delete mode 100644 lib/byte-to-hex-table/F0
 delete mode 100644 lib/byte-to-hex-table/F1
 delete mode 100644 lib/byte-to-hex-table/F2
 delete mode 100644 lib/byte-to-hex-table/F3
 delete mode 100644 lib/byte-to-hex-table/F4
 delete mode 100644 lib/byte-to-hex-table/F5
 delete mode 100644 lib/byte-to-hex-table/F6
 delete mode 100644 lib/byte-to-hex-table/F7
 delete mode 100644 lib/byte-to-hex-table/F8
 delete mode 100644 lib/byte-to-hex-table/F9
 delete mode 100644 lib/byte-to-hex-table/FA
 delete mode 100644 lib/byte-to-hex-table/FB
 delete mode 100644 lib/byte-to-hex-table/FC
 delete mode 100644 lib/byte-to-hex-table/FD
 delete mode 100644 lib/byte-to-hex-table/FE
 delete mode 100644 lib/byte-to-hex-table/FF
 create mode 100644 lib/byte-to-hex-table/all-bytes-except-null.bin
 delete mode 100644 lib/tests/python/all-bytes-except-null.bin

diff --git a/ci/default.nix b/ci/default.nix
index c5d17d801619..73c05a3529f5 100644
--- a/ci/default.nix
+++ b/ci/default.nix
@@ -122,14 +122,6 @@ let
             "-disable-charset"
           ];
           includes = [ "*" ];
-          excludes = [
-            # These are binary files. Without this next exclude pattern, they
-            # would mistakenly be interpreted as text files, and
-            # editorconfig-checker would complain that it can‚Äôt detect the
-            # character encoding for some of them and that most of them don‚Äôt
-            # end with a newline.
-            "lib/byte-to-hex-table/??"
-          ];
           priority = 1;
         };
 
diff --git a/lib/byte-to-hex-table/.gitattributes b/lib/byte-to-hex-table/.gitattributes
deleted file mode 100644
index 1b1149333b8c..000000000000
--- a/lib/byte-to-hex-table/.gitattributes
+++ /dev/null
@@ -1,5 +0,0 @@
-# Git should never try to do any kind of line ending conversion on the 01‚ÄìFF
-# files that are in this directory. The 0A file should always contain only the
-# byte 0A (which is LF is ASCII). It should never contain the bytes 0D 0A
-# (which is CR LF in ASCII).
-?? -text
diff --git a/lib/byte-to-hex-table/01 b/lib/byte-to-hex-table/01
deleted file mode 100644
index 6b2aaa764072..000000000000
--- a/lib/byte-to-hex-table/01
+++ /dev/null
@@ -1 +0,0 @@
-
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/02 b/lib/byte-to-hex-table/02
deleted file mode 100644
index 25cb955ba235..000000000000
--- a/lib/byte-to-hex-table/02
+++ /dev/null
@@ -1 +0,0 @@
-
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/03 b/lib/byte-to-hex-table/03
deleted file mode 100644
index fc2b5693e00b..000000000000
--- a/lib/byte-to-hex-table/03
+++ /dev/null
@@ -1 +0,0 @@
-
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/04 b/lib/byte-to-hex-table/04
deleted file mode 100644
index 45a8ca02bfc8..000000000000
--- a/lib/byte-to-hex-table/04
+++ /dev/null
@@ -1 +0,0 @@
-
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/05 b/lib/byte-to-hex-table/05
deleted file mode 100644
index b0b2b1c8ddb2..000000000000
--- a/lib/byte-to-hex-table/05
+++ /dev/null
@@ -1 +0,0 @@
-
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/06 b/lib/byte-to-hex-table/06
deleted file mode 100644
index f8fa5a235408..000000000000
--- a/lib/byte-to-hex-table/06
+++ /dev/null
@@ -1 +0,0 @@
-
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/07 b/lib/byte-to-hex-table/07
deleted file mode 100644
index 303e398c82e8..000000000000
--- a/lib/byte-to-hex-table/07
+++ /dev/null
@@ -1 +0,0 @@
-
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/08 b/lib/byte-to-hex-table/08
deleted file mode 100644
index 5a77f05831a3..000000000000
--- a/lib/byte-to-hex-table/08
+++ /dev/null
@@ -1 +0,0 @@
-
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/09 b/lib/byte-to-hex-table/09
deleted file mode 100644
index 501a6bbaf1e2..000000000000
--- a/lib/byte-to-hex-table/09
+++ /dev/null
@@ -1 +0,0 @@
-	
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/0A b/lib/byte-to-hex-table/0A
deleted file mode 100644
index 8b137891791f..000000000000
--- a/lib/byte-to-hex-table/0A
+++ /dev/null
@@ -1 +0,0 @@
-
diff --git a/lib/byte-to-hex-table/0B b/lib/byte-to-hex-table/0B
deleted file mode 100644
index 2725bca0006d..000000000000
--- a/lib/byte-to-hex-table/0B
+++ /dev/null
@@ -1 +0,0 @@
-
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/0C b/lib/byte-to-hex-table/0C
deleted file mode 100644
index 8214d0ee0799..000000000000
--- a/lib/byte-to-hex-table/0C
+++ /dev/null
@@ -1 +0,0 @@
-
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/0D b/lib/byte-to-hex-table/0D
deleted file mode 100644
index 67c329761145..000000000000
--- a/lib/byte-to-hex-table/0D
+++ /dev/null
@@ -1 +0,0 @@
-
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/0E b/lib/byte-to-hex-table/0E
deleted file mode 100644
index 9280c0d31d5a..000000000000
--- a/lib/byte-to-hex-table/0E
+++ /dev/null
@@ -1 +0,0 @@
-
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/0F b/lib/byte-to-hex-table/0F
deleted file mode 100644
index c30d0581bfa3..000000000000
--- a/lib/byte-to-hex-table/0F
+++ /dev/null
@@ -1 +0,0 @@
-
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/10 b/lib/byte-to-hex-table/10
deleted file mode 100644
index 31f442a2f86c..000000000000
--- a/lib/byte-to-hex-table/10
+++ /dev/null
@@ -1 +0,0 @@
-
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/11 b/lib/byte-to-hex-table/11
deleted file mode 100644
index 3f1695f16139..000000000000
--- a/lib/byte-to-hex-table/11
+++ /dev/null
@@ -1 +0,0 @@
-
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/12 b/lib/byte-to-hex-table/12
deleted file mode 100644
index a4ceb359eba9..000000000000
--- a/lib/byte-to-hex-table/12
+++ /dev/null
@@ -1 +0,0 @@
-
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/13 b/lib/byte-to-hex-table/13
deleted file mode 100644
index 54a81dcac6cf..000000000000
--- a/lib/byte-to-hex-table/13
+++ /dev/null
@@ -1 +0,0 @@
-
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/14 b/lib/byte-to-hex-table/14
deleted file mode 100644
index 2a2a526d8c3f..000000000000
--- a/lib/byte-to-hex-table/14
+++ /dev/null
@@ -1 +0,0 @@
-
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/15 b/lib/byte-to-hex-table/15
deleted file mode 100644
index 46df076df476..000000000000
--- a/lib/byte-to-hex-table/15
+++ /dev/null
@@ -1 +0,0 @@
-
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/16 b/lib/byte-to-hex-table/16
deleted file mode 100644
index 127620c78a33..000000000000
--- a/lib/byte-to-hex-table/16
+++ /dev/null
@@ -1 +0,0 @@
-
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/17 b/lib/byte-to-hex-table/17
deleted file mode 100644
index c96ab3cc70e7..000000000000
--- a/lib/byte-to-hex-table/17
+++ /dev/null
@@ -1 +0,0 @@
-
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/18 b/lib/byte-to-hex-table/18
deleted file mode 100644
index 52e60b4495af..000000000000
--- a/lib/byte-to-hex-table/18
+++ /dev/null
@@ -1 +0,0 @@
-
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/19 b/lib/byte-to-hex-table/19
deleted file mode 100644
index 1de00ecd4fc9..000000000000
--- a/lib/byte-to-hex-table/19
+++ /dev/null
@@ -1 +0,0 @@
-
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/1A b/lib/byte-to-hex-table/1A
deleted file mode 100644
index 152f9ed5aa2d..000000000000
--- a/lib/byte-to-hex-table/1A
+++ /dev/null
@@ -1 +0,0 @@
-
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/1B b/lib/byte-to-hex-table/1B
deleted file mode 100644
index 7b71c6e67973..000000000000
--- a/lib/byte-to-hex-table/1B
+++ /dev/null
@@ -1 +0,0 @@
-
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/1C b/lib/byte-to-hex-table/1C
deleted file mode 100644
index 5d33882543d5..000000000000
--- a/lib/byte-to-hex-table/1C
+++ /dev/null
@@ -1 +0,0 @@
-
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/1D b/lib/byte-to-hex-table/1D
deleted file mode 100644
index 147efaa6d93d..000000000000
--- a/lib/byte-to-hex-table/1D
+++ /dev/null
@@ -1 +0,0 @@
-
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/1E b/lib/byte-to-hex-table/1E
deleted file mode 100644
index c2fb4f3370c4..000000000000
--- a/lib/byte-to-hex-table/1E
+++ /dev/null
@@ -1 +0,0 @@
-
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/1F b/lib/byte-to-hex-table/1F
deleted file mode 100644
index 1d7994978895..000000000000
--- a/lib/byte-to-hex-table/1F
+++ /dev/null
@@ -1 +0,0 @@
-
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/20 b/lib/byte-to-hex-table/20
deleted file mode 100644
index 0519ecba6ea9..000000000000
--- a/lib/byte-to-hex-table/20
+++ /dev/null
@@ -1 +0,0 @@
- 
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/21 b/lib/byte-to-hex-table/21
deleted file mode 100644
index 74e0f12e3246..000000000000
--- a/lib/byte-to-hex-table/21
+++ /dev/null
@@ -1 +0,0 @@
-!
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/22 b/lib/byte-to-hex-table/22
deleted file mode 100644
index 9d68933c44f1..000000000000
--- a/lib/byte-to-hex-table/22
+++ /dev/null
@@ -1 +0,0 @@
-"
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/23 b/lib/byte-to-hex-table/23
deleted file mode 100644
index 4287ca861797..000000000000
--- a/lib/byte-to-hex-table/23
+++ /dev/null
@@ -1 +0,0 @@
-#
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/24 b/lib/byte-to-hex-table/24
deleted file mode 100644
index 6f4f765ed699..000000000000
--- a/lib/byte-to-hex-table/24
+++ /dev/null
@@ -1 +0,0 @@
-$
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/25 b/lib/byte-to-hex-table/25
deleted file mode 100644
index 02691e3522cd..000000000000
--- a/lib/byte-to-hex-table/25
+++ /dev/null
@@ -1 +0,0 @@
-%
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/26 b/lib/byte-to-hex-table/26
deleted file mode 100644
index 00b15c0a321a..000000000000
--- a/lib/byte-to-hex-table/26
+++ /dev/null
@@ -1 +0,0 @@
-&
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/27 b/lib/byte-to-hex-table/27
deleted file mode 100644
index ad2823b48f78..000000000000
--- a/lib/byte-to-hex-table/27
+++ /dev/null
@@ -1 +0,0 @@
-'
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/28 b/lib/byte-to-hex-table/28
deleted file mode 100644
index f46d387bf94c..000000000000
--- a/lib/byte-to-hex-table/28
+++ /dev/null
@@ -1 +0,0 @@
-(
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/29 b/lib/byte-to-hex-table/29
deleted file mode 100644
index e8a0f87653d8..000000000000
--- a/lib/byte-to-hex-table/29
+++ /dev/null
@@ -1 +0,0 @@
-)
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/2A b/lib/byte-to-hex-table/2A
deleted file mode 100644
index f59ec20aabf5..000000000000
--- a/lib/byte-to-hex-table/2A
+++ /dev/null
@@ -1 +0,0 @@
-*
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/2B b/lib/byte-to-hex-table/2B
deleted file mode 100644
index 9b26e9b102ab..000000000000
--- a/lib/byte-to-hex-table/2B
+++ /dev/null
@@ -1 +0,0 @@
-+
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/2C b/lib/byte-to-hex-table/2C
deleted file mode 100644
index 41622b472098..000000000000
--- a/lib/byte-to-hex-table/2C
+++ /dev/null
@@ -1 +0,0 @@
-,
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/2D b/lib/byte-to-hex-table/2D
deleted file mode 100644
index 3cf20d57b0b8..000000000000
--- a/lib/byte-to-hex-table/2D
+++ /dev/null
@@ -1 +0,0 @@
--
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/2E b/lib/byte-to-hex-table/2E
deleted file mode 100644
index 945c9b46d684..000000000000
--- a/lib/byte-to-hex-table/2E
+++ /dev/null
@@ -1 +0,0 @@
-.
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/2F b/lib/byte-to-hex-table/2F
deleted file mode 100644
index 35ec3b9d7586..000000000000
--- a/lib/byte-to-hex-table/2F
+++ /dev/null
@@ -1 +0,0 @@
-/
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/30 b/lib/byte-to-hex-table/30
deleted file mode 100644
index c227083464fb..000000000000
--- a/lib/byte-to-hex-table/30
+++ /dev/null
@@ -1 +0,0 @@
-0
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/31 b/lib/byte-to-hex-table/31
deleted file mode 100644
index 56a6051ca2b0..000000000000
--- a/lib/byte-to-hex-table/31
+++ /dev/null
@@ -1 +0,0 @@
-1
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/32 b/lib/byte-to-hex-table/32
deleted file mode 100644
index d8263ee98605..000000000000
--- a/lib/byte-to-hex-table/32
+++ /dev/null
@@ -1 +0,0 @@
-2
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/33 b/lib/byte-to-hex-table/33
deleted file mode 100644
index e440e5c84258..000000000000
--- a/lib/byte-to-hex-table/33
+++ /dev/null
@@ -1 +0,0 @@
-3
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/34 b/lib/byte-to-hex-table/34
deleted file mode 100644
index bf0d87ab1b2b..000000000000
--- a/lib/byte-to-hex-table/34
+++ /dev/null
@@ -1 +0,0 @@
-4
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/35 b/lib/byte-to-hex-table/35
deleted file mode 100644
index 7813681f5b41..000000000000
--- a/lib/byte-to-hex-table/35
+++ /dev/null
@@ -1 +0,0 @@
-5
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/36 b/lib/byte-to-hex-table/36
deleted file mode 100644
index 62f9457511f8..000000000000
--- a/lib/byte-to-hex-table/36
+++ /dev/null
@@ -1 +0,0 @@
-6
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/37 b/lib/byte-to-hex-table/37
deleted file mode 100644
index c7930257dfef..000000000000
--- a/lib/byte-to-hex-table/37
+++ /dev/null
@@ -1 +0,0 @@
-7
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/38 b/lib/byte-to-hex-table/38
deleted file mode 100644
index 301160a93062..000000000000
--- a/lib/byte-to-hex-table/38
+++ /dev/null
@@ -1 +0,0 @@
-8
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/39 b/lib/byte-to-hex-table/39
deleted file mode 100644
index f11c82a4cb6c..000000000000
--- a/lib/byte-to-hex-table/39
+++ /dev/null
@@ -1 +0,0 @@
-9
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/3A b/lib/byte-to-hex-table/3A
deleted file mode 100644
index 22ded55aa2c1..000000000000
--- a/lib/byte-to-hex-table/3A
+++ /dev/null
@@ -1 +0,0 @@
-:
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/3B b/lib/byte-to-hex-table/3B
deleted file mode 100644
index 1c8a0e797620..000000000000
--- a/lib/byte-to-hex-table/3B
+++ /dev/null
@@ -1 +0,0 @@
-;
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/3C b/lib/byte-to-hex-table/3C
deleted file mode 100644
index c5fa78456dbd..000000000000
--- a/lib/byte-to-hex-table/3C
+++ /dev/null
@@ -1 +0,0 @@
-<
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/3D b/lib/byte-to-hex-table/3D
deleted file mode 100644
index 851c75cc5e74..000000000000
--- a/lib/byte-to-hex-table/3D
+++ /dev/null
@@ -1 +0,0 @@
-=
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/3E b/lib/byte-to-hex-table/3E
deleted file mode 100644
index 0817502b11d3..000000000000
--- a/lib/byte-to-hex-table/3E
+++ /dev/null
@@ -1 +0,0 @@
->
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/3F b/lib/byte-to-hex-table/3F
deleted file mode 100644
index 0d758c9c7bc0..000000000000
--- a/lib/byte-to-hex-table/3F
+++ /dev/null
@@ -1 +0,0 @@
-?
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/40 b/lib/byte-to-hex-table/40
deleted file mode 100644
index b516b2c489f1..000000000000
--- a/lib/byte-to-hex-table/40
+++ /dev/null
@@ -1 +0,0 @@
-@
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/41 b/lib/byte-to-hex-table/41
deleted file mode 100644
index 8c7e5a667f1b..000000000000
--- a/lib/byte-to-hex-table/41
+++ /dev/null
@@ -1 +0,0 @@
-A
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/42 b/lib/byte-to-hex-table/42
deleted file mode 100644
index 7371f47a6f8b..000000000000
--- a/lib/byte-to-hex-table/42
+++ /dev/null
@@ -1 +0,0 @@
-B
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/43 b/lib/byte-to-hex-table/43
deleted file mode 100644
index 96d80cd6c4e7..000000000000
--- a/lib/byte-to-hex-table/43
+++ /dev/null
@@ -1 +0,0 @@
-C
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/44 b/lib/byte-to-hex-table/44
deleted file mode 100644
index 02358d235865..000000000000
--- a/lib/byte-to-hex-table/44
+++ /dev/null
@@ -1 +0,0 @@
-D
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/45 b/lib/byte-to-hex-table/45
deleted file mode 100644
index 9fb75b8d4f4c..000000000000
--- a/lib/byte-to-hex-table/45
+++ /dev/null
@@ -1 +0,0 @@
-E
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/46 b/lib/byte-to-hex-table/46
deleted file mode 100644
index c137216fe167..000000000000
--- a/lib/byte-to-hex-table/46
+++ /dev/null
@@ -1 +0,0 @@
-F
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/47 b/lib/byte-to-hex-table/47
deleted file mode 100644
index 4fc3fe1ce587..000000000000
--- a/lib/byte-to-hex-table/47
+++ /dev/null
@@ -1 +0,0 @@
-G
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/48 b/lib/byte-to-hex-table/48
deleted file mode 100644
index 8ac2eb508956..000000000000
--- a/lib/byte-to-hex-table/48
+++ /dev/null
@@ -1 +0,0 @@
-H
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/49 b/lib/byte-to-hex-table/49
deleted file mode 100644
index b4158c40d296..000000000000
--- a/lib/byte-to-hex-table/49
+++ /dev/null
@@ -1 +0,0 @@
-I
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/4A b/lib/byte-to-hex-table/4A
deleted file mode 100644
index 22aac29bb31b..000000000000
--- a/lib/byte-to-hex-table/4A
+++ /dev/null
@@ -1 +0,0 @@
-J
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/4B b/lib/byte-to-hex-table/4B
deleted file mode 100644
index 449e49efc2a6..000000000000
--- a/lib/byte-to-hex-table/4B
+++ /dev/null
@@ -1 +0,0 @@
-K
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/4C b/lib/byte-to-hex-table/4C
deleted file mode 100644
index 083b700b2324..000000000000
--- a/lib/byte-to-hex-table/4C
+++ /dev/null
@@ -1 +0,0 @@
-L
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/4D b/lib/byte-to-hex-table/4D
deleted file mode 100644
index ef6bce1d1d15..000000000000
--- a/lib/byte-to-hex-table/4D
+++ /dev/null
@@ -1 +0,0 @@
-M
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/4E b/lib/byte-to-hex-table/4E
deleted file mode 100644
index 2f94675b7cc5..000000000000
--- a/lib/byte-to-hex-table/4E
+++ /dev/null
@@ -1 +0,0 @@
-N
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/4F b/lib/byte-to-hex-table/4F
deleted file mode 100644
index 60a89ed23544..000000000000
--- a/lib/byte-to-hex-table/4F
+++ /dev/null
@@ -1 +0,0 @@
-O
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/50 b/lib/byte-to-hex-table/50
deleted file mode 100644
index 675f43ab433f..000000000000
--- a/lib/byte-to-hex-table/50
+++ /dev/null
@@ -1 +0,0 @@
-P
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/51 b/lib/byte-to-hex-table/51
deleted file mode 100644
index 866ad4749eb5..000000000000
--- a/lib/byte-to-hex-table/51
+++ /dev/null
@@ -1 +0,0 @@
-Q
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/52 b/lib/byte-to-hex-table/52
deleted file mode 100644
index ac044e5e4649..000000000000
--- a/lib/byte-to-hex-table/52
+++ /dev/null
@@ -1 +0,0 @@
-R
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/53 b/lib/byte-to-hex-table/53
deleted file mode 100644
index 1db515f9a160..000000000000
--- a/lib/byte-to-hex-table/53
+++ /dev/null
@@ -1 +0,0 @@
-S
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/54 b/lib/byte-to-hex-table/54
deleted file mode 100644
index 96583aabf5a1..000000000000
--- a/lib/byte-to-hex-table/54
+++ /dev/null
@@ -1 +0,0 @@
-T
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/55 b/lib/byte-to-hex-table/55
deleted file mode 100644
index 4f0734cbe3ae..000000000000
--- a/lib/byte-to-hex-table/55
+++ /dev/null
@@ -1 +0,0 @@
-U
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/56 b/lib/byte-to-hex-table/56
deleted file mode 100644
index d426ba8a32b9..000000000000
--- a/lib/byte-to-hex-table/56
+++ /dev/null
@@ -1 +0,0 @@
-V
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/57 b/lib/byte-to-hex-table/57
deleted file mode 100644
index 05fdf94240dd..000000000000
--- a/lib/byte-to-hex-table/57
+++ /dev/null
@@ -1 +0,0 @@
-W
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/58 b/lib/byte-to-hex-table/58
deleted file mode 100644
index 500c0709ca24..000000000000
--- a/lib/byte-to-hex-table/58
+++ /dev/null
@@ -1 +0,0 @@
-X
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/59 b/lib/byte-to-hex-table/59
deleted file mode 100644
index 24de910c13bb..000000000000
--- a/lib/byte-to-hex-table/59
+++ /dev/null
@@ -1 +0,0 @@
-Y
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/5A b/lib/byte-to-hex-table/5A
deleted file mode 100644
index 0f137124110a..000000000000
--- a/lib/byte-to-hex-table/5A
+++ /dev/null
@@ -1 +0,0 @@
-Z
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/5B b/lib/byte-to-hex-table/5B
deleted file mode 100644
index 8e2f0bef135b..000000000000
--- a/lib/byte-to-hex-table/5B
+++ /dev/null
@@ -1 +0,0 @@
-[
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/5C b/lib/byte-to-hex-table/5C
deleted file mode 100644
index b7d5379f9e3b..000000000000
--- a/lib/byte-to-hex-table/5C
+++ /dev/null
@@ -1 +0,0 @@
-\
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/5D b/lib/byte-to-hex-table/5D
deleted file mode 100644
index 54caf60b1367..000000000000
--- a/lib/byte-to-hex-table/5D
+++ /dev/null
@@ -1 +0,0 @@
-]
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/5E b/lib/byte-to-hex-table/5E
deleted file mode 100644
index e0aa8a9ce724..000000000000
--- a/lib/byte-to-hex-table/5E
+++ /dev/null
@@ -1 +0,0 @@
-^
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/5F b/lib/byte-to-hex-table/5F
deleted file mode 100644
index c9cdc63b0701..000000000000
--- a/lib/byte-to-hex-table/5F
+++ /dev/null
@@ -1 +0,0 @@
-_
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/60 b/lib/byte-to-hex-table/60
deleted file mode 100644
index 64845fb7679e..000000000000
--- a/lib/byte-to-hex-table/60
+++ /dev/null
@@ -1 +0,0 @@
-`
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/61 b/lib/byte-to-hex-table/61
deleted file mode 100644
index 2e65efe2a145..000000000000
--- a/lib/byte-to-hex-table/61
+++ /dev/null
@@ -1 +0,0 @@
-a
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/62 b/lib/byte-to-hex-table/62
deleted file mode 100644
index 63d8dbd40c23..000000000000
--- a/lib/byte-to-hex-table/62
+++ /dev/null
@@ -1 +0,0 @@
-b
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/63 b/lib/byte-to-hex-table/63
deleted file mode 100644
index 3410062ba67c..000000000000
--- a/lib/byte-to-hex-table/63
+++ /dev/null
@@ -1 +0,0 @@
-c
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/64 b/lib/byte-to-hex-table/64
deleted file mode 100644
index c59d9b6344f1..000000000000
--- a/lib/byte-to-hex-table/64
+++ /dev/null
@@ -1 +0,0 @@
-d
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/65 b/lib/byte-to-hex-table/65
deleted file mode 100644
index 9cbe6ea56f22..000000000000
--- a/lib/byte-to-hex-table/65
+++ /dev/null
@@ -1 +0,0 @@
-e
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/66 b/lib/byte-to-hex-table/66
deleted file mode 100644
index 4d1ae35ba2c8..000000000000
--- a/lib/byte-to-hex-table/66
+++ /dev/null
@@ -1 +0,0 @@
-f
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/67 b/lib/byte-to-hex-table/67
deleted file mode 100644
index 7937c68fbcf7..000000000000
--- a/lib/byte-to-hex-table/67
+++ /dev/null
@@ -1 +0,0 @@
-g
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/68 b/lib/byte-to-hex-table/68
deleted file mode 100644
index be54354a9433..000000000000
--- a/lib/byte-to-hex-table/68
+++ /dev/null
@@ -1 +0,0 @@
-h
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/69 b/lib/byte-to-hex-table/69
deleted file mode 100644
index 597a6db294cb..000000000000
--- a/lib/byte-to-hex-table/69
+++ /dev/null
@@ -1 +0,0 @@
-i
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/6A b/lib/byte-to-hex-table/6A
deleted file mode 100644
index 0fe2fa50e8e7..000000000000
--- a/lib/byte-to-hex-table/6A
+++ /dev/null
@@ -1 +0,0 @@
-j
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/6B b/lib/byte-to-hex-table/6B
deleted file mode 100644
index 23fa7d31a729..000000000000
--- a/lib/byte-to-hex-table/6B
+++ /dev/null
@@ -1 +0,0 @@
-k
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/6C b/lib/byte-to-hex-table/6C
deleted file mode 100644
index baf72b1da3ee..000000000000
--- a/lib/byte-to-hex-table/6C
+++ /dev/null
@@ -1 +0,0 @@
-l
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/6D b/lib/byte-to-hex-table/6D
deleted file mode 100644
index 08b9811c98f0..000000000000
--- a/lib/byte-to-hex-table/6D
+++ /dev/null
@@ -1 +0,0 @@
-m
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/6E b/lib/byte-to-hex-table/6E
deleted file mode 100644
index ef073cc45ccc..000000000000
--- a/lib/byte-to-hex-table/6E
+++ /dev/null
@@ -1 +0,0 @@
-n
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/6F b/lib/byte-to-hex-table/6F
deleted file mode 100644
index 883ad6e8ef9a..000000000000
--- a/lib/byte-to-hex-table/6F
+++ /dev/null
@@ -1 +0,0 @@
-o
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/70 b/lib/byte-to-hex-table/70
deleted file mode 100644
index 4f6c4ee9d928..000000000000
--- a/lib/byte-to-hex-table/70
+++ /dev/null
@@ -1 +0,0 @@
-p
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/71 b/lib/byte-to-hex-table/71
deleted file mode 100644
index ea0c8a85cb72..000000000000
--- a/lib/byte-to-hex-table/71
+++ /dev/null
@@ -1 +0,0 @@
-q
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/72 b/lib/byte-to-hex-table/72
deleted file mode 100644
index 1d2f01491f78..000000000000
--- a/lib/byte-to-hex-table/72
+++ /dev/null
@@ -1 +0,0 @@
-r
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/73 b/lib/byte-to-hex-table/73
deleted file mode 100644
index 2f259b79aa7e..000000000000
--- a/lib/byte-to-hex-table/73
+++ /dev/null
@@ -1 +0,0 @@
-s
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/74 b/lib/byte-to-hex-table/74
deleted file mode 100644
index 32f64f4d8367..000000000000
--- a/lib/byte-to-hex-table/74
+++ /dev/null
@@ -1 +0,0 @@
-t
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/75 b/lib/byte-to-hex-table/75
deleted file mode 100644
index f3c6c3c68af4..000000000000
--- a/lib/byte-to-hex-table/75
+++ /dev/null
@@ -1 +0,0 @@
-u
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/76 b/lib/byte-to-hex-table/76
deleted file mode 100644
index bb79ec2de591..000000000000
--- a/lib/byte-to-hex-table/76
+++ /dev/null
@@ -1 +0,0 @@
-v
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/77 b/lib/byte-to-hex-table/77
deleted file mode 100644
index 6bf0c97a7f84..000000000000
--- a/lib/byte-to-hex-table/77
+++ /dev/null
@@ -1 +0,0 @@
-w
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/78 b/lib/byte-to-hex-table/78
deleted file mode 100644
index c1b0730e0133..000000000000
--- a/lib/byte-to-hex-table/78
+++ /dev/null
@@ -1 +0,0 @@
-x
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/79 b/lib/byte-to-hex-table/79
deleted file mode 100644
index e25f1814e515..000000000000
--- a/lib/byte-to-hex-table/79
+++ /dev/null
@@ -1 +0,0 @@
-y
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/7A b/lib/byte-to-hex-table/7A
deleted file mode 100644
index fa7af8bf5fdd..000000000000
--- a/lib/byte-to-hex-table/7A
+++ /dev/null
@@ -1 +0,0 @@
-z
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/7B b/lib/byte-to-hex-table/7B
deleted file mode 100644
index 81750b96f9d8..000000000000
--- a/lib/byte-to-hex-table/7B
+++ /dev/null
@@ -1 +0,0 @@
-{
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/7C b/lib/byte-to-hex-table/7C
deleted file mode 100644
index a3871d450825..000000000000
--- a/lib/byte-to-hex-table/7C
+++ /dev/null
@@ -1 +0,0 @@
-|
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/7D b/lib/byte-to-hex-table/7D
deleted file mode 100644
index ff30235f076b..000000000000
--- a/lib/byte-to-hex-table/7D
+++ /dev/null
@@ -1 +0,0 @@
-}
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/7E b/lib/byte-to-hex-table/7E
deleted file mode 100644
index 4977bc62c0e5..000000000000
--- a/lib/byte-to-hex-table/7E
+++ /dev/null
@@ -1 +0,0 @@
-~
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/7F b/lib/byte-to-hex-table/7F
deleted file mode 100644
index 16e0e90df089..000000000000
--- a/lib/byte-to-hex-table/7F
+++ /dev/null
@@ -1 +0,0 @@
-
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/80 b/lib/byte-to-hex-table/80
deleted file mode 100644
index 5416677bc7da..000000000000
--- a/lib/byte-to-hex-table/80
+++ /dev/null
@@ -1 +0,0 @@
-Ä
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/81 b/lib/byte-to-hex-table/81
deleted file mode 100644
index e7a5832a4361..000000000000
--- a/lib/byte-to-hex-table/81
+++ /dev/null
@@ -1 +0,0 @@
-Å
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/82 b/lib/byte-to-hex-table/82
deleted file mode 100644
index 013d565bb405..000000000000
--- a/lib/byte-to-hex-table/82
+++ /dev/null
@@ -1 +0,0 @@
-Ç
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/83 b/lib/byte-to-hex-table/83
deleted file mode 100644
index f327b9acc7ff..000000000000
--- a/lib/byte-to-hex-table/83
+++ /dev/null
@@ -1 +0,0 @@
-É
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/84 b/lib/byte-to-hex-table/84
deleted file mode 100644
index 8f7462996850..000000000000
--- a/lib/byte-to-hex-table/84
+++ /dev/null
@@ -1 +0,0 @@
-Ñ
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/85 b/lib/byte-to-hex-table/85
deleted file mode 100644
index 3ea63c2ccdc4..000000000000
--- a/lib/byte-to-hex-table/85
+++ /dev/null
@@ -1 +0,0 @@
-Ö
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/86 b/lib/byte-to-hex-table/86
deleted file mode 100644
index caad53371783..000000000000
--- a/lib/byte-to-hex-table/86
+++ /dev/null
@@ -1 +0,0 @@
-Ü
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/87 b/lib/byte-to-hex-table/87
deleted file mode 100644
index e515dc1cf237..000000000000
--- a/lib/byte-to-hex-table/87
+++ /dev/null
@@ -1 +0,0 @@
-á
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/88 b/lib/byte-to-hex-table/88
deleted file mode 100644
index ae9780bc629e..000000000000
--- a/lib/byte-to-hex-table/88
+++ /dev/null
@@ -1 +0,0 @@
-à
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/89 b/lib/byte-to-hex-table/89
deleted file mode 100644
index 84f8fe2f54c9..000000000000
--- a/lib/byte-to-hex-table/89
+++ /dev/null
@@ -1 +0,0 @@
-â
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/8A b/lib/byte-to-hex-table/8A
deleted file mode 100644
index c32b65a02039..000000000000
--- a/lib/byte-to-hex-table/8A
+++ /dev/null
@@ -1 +0,0 @@
-ä
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/8B b/lib/byte-to-hex-table/8B
deleted file mode 100644
index f4c82dc4e83c..000000000000
--- a/lib/byte-to-hex-table/8B
+++ /dev/null
@@ -1 +0,0 @@
-ã
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/8C b/lib/byte-to-hex-table/8C
deleted file mode 100644
index d6c11f4cd0a1..000000000000
--- a/lib/byte-to-hex-table/8C
+++ /dev/null
@@ -1 +0,0 @@
-å
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/8D b/lib/byte-to-hex-table/8D
deleted file mode 100644
index 1bd8bf605731..000000000000
--- a/lib/byte-to-hex-table/8D
+++ /dev/null
@@ -1 +0,0 @@
-ç
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/8E b/lib/byte-to-hex-table/8E
deleted file mode 100644
index b15531f5dd7f..000000000000
--- a/lib/byte-to-hex-table/8E
+++ /dev/null
@@ -1 +0,0 @@
-é
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/8F b/lib/byte-to-hex-table/8F
deleted file mode 100644
index 8cbf1afc66d0..000000000000
--- a/lib/byte-to-hex-table/8F
+++ /dev/null
@@ -1 +0,0 @@
-è
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/90 b/lib/byte-to-hex-table/90
deleted file mode 100644
index 9e99dd5ec98f..000000000000
--- a/lib/byte-to-hex-table/90
+++ /dev/null
@@ -1 +0,0 @@
-ê
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/91 b/lib/byte-to-hex-table/91
deleted file mode 100644
index aa91d5c03e20..000000000000
--- a/lib/byte-to-hex-table/91
+++ /dev/null
@@ -1 +0,0 @@
-ë
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/92 b/lib/byte-to-hex-table/92
deleted file mode 100644
index 3818ded670e4..000000000000
--- a/lib/byte-to-hex-table/92
+++ /dev/null
@@ -1 +0,0 @@
-í
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/93 b/lib/byte-to-hex-table/93
deleted file mode 100644
index 2882b1818ef4..000000000000
--- a/lib/byte-to-hex-table/93
+++ /dev/null
@@ -1 +0,0 @@
-ì
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/94 b/lib/byte-to-hex-table/94
deleted file mode 100644
index 16e45d390712..000000000000
--- a/lib/byte-to-hex-table/94
+++ /dev/null
@@ -1 +0,0 @@
-î
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/95 b/lib/byte-to-hex-table/95
deleted file mode 100644
index 45c30f49c0da..000000000000
--- a/lib/byte-to-hex-table/95
+++ /dev/null
@@ -1 +0,0 @@
-ï
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/96 b/lib/byte-to-hex-table/96
deleted file mode 100644
index a8e73b1b7c22..000000000000
--- a/lib/byte-to-hex-table/96
+++ /dev/null
@@ -1 +0,0 @@
-ñ
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/97 b/lib/byte-to-hex-table/97
deleted file mode 100644
index 52d0524746f7..000000000000
--- a/lib/byte-to-hex-table/97
+++ /dev/null
@@ -1 +0,0 @@
-ó
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/98 b/lib/byte-to-hex-table/98
deleted file mode 100644
index df3d21358f56..000000000000
--- a/lib/byte-to-hex-table/98
+++ /dev/null
@@ -1 +0,0 @@
-ò
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/99 b/lib/byte-to-hex-table/99
deleted file mode 100644
index b59c5945f9f6..000000000000
--- a/lib/byte-to-hex-table/99
+++ /dev/null
@@ -1 +0,0 @@
-ô
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/9A b/lib/byte-to-hex-table/9A
deleted file mode 100644
index 1578e7b311ac..000000000000
--- a/lib/byte-to-hex-table/9A
+++ /dev/null
@@ -1 +0,0 @@
-ö
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/9B b/lib/byte-to-hex-table/9B
deleted file mode 100644
index d133603777a8..000000000000
--- a/lib/byte-to-hex-table/9B
+++ /dev/null
@@ -1 +0,0 @@
-õ
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/9C b/lib/byte-to-hex-table/9C
deleted file mode 100644
index 0015308348bf..000000000000
--- a/lib/byte-to-hex-table/9C
+++ /dev/null
@@ -1 +0,0 @@
-ú
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/9D b/lib/byte-to-hex-table/9D
deleted file mode 100644
index fe1990c57a84..000000000000
--- a/lib/byte-to-hex-table/9D
+++ /dev/null
@@ -1 +0,0 @@
-ù
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/9E b/lib/byte-to-hex-table/9E
deleted file mode 100644
index ff7dbb100623..000000000000
--- a/lib/byte-to-hex-table/9E
+++ /dev/null
@@ -1 +0,0 @@
-û
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/9F b/lib/byte-to-hex-table/9F
deleted file mode 100644
index b1d81e79354c..000000000000
--- a/lib/byte-to-hex-table/9F
+++ /dev/null
@@ -1 +0,0 @@
-ü
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/A0 b/lib/byte-to-hex-table/A0
deleted file mode 100644
index eea1bf0c31f3..000000000000
--- a/lib/byte-to-hex-table/A0
+++ /dev/null
@@ -1 +0,0 @@
-†
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/A1 b/lib/byte-to-hex-table/A1
deleted file mode 100644
index 57814dd0025f..000000000000
--- a/lib/byte-to-hex-table/A1
+++ /dev/null
@@ -1 +0,0 @@
-°
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/A2 b/lib/byte-to-hex-table/A2
deleted file mode 100644
index a2344cdfa5b8..000000000000
--- a/lib/byte-to-hex-table/A2
+++ /dev/null
@@ -1 +0,0 @@
-¢
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/A3 b/lib/byte-to-hex-table/A3
deleted file mode 100644
index c471733217fd..000000000000
--- a/lib/byte-to-hex-table/A3
+++ /dev/null
@@ -1 +0,0 @@
-£
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/A4 b/lib/byte-to-hex-table/A4
deleted file mode 100644
index a5a349891590..000000000000
--- a/lib/byte-to-hex-table/A4
+++ /dev/null
@@ -1 +0,0 @@
-§
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/A5 b/lib/byte-to-hex-table/A5
deleted file mode 100644
index dd67376917e5..000000000000
--- a/lib/byte-to-hex-table/A5
+++ /dev/null
@@ -1 +0,0 @@
-•
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/A6 b/lib/byte-to-hex-table/A6
deleted file mode 100644
index 384f448f22e6..000000000000
--- a/lib/byte-to-hex-table/A6
+++ /dev/null
@@ -1 +0,0 @@
-¶
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/A7 b/lib/byte-to-hex-table/A7
deleted file mode 100644
index 59cd9bddc043..000000000000
--- a/lib/byte-to-hex-table/A7
+++ /dev/null
@@ -1 +0,0 @@
-ß
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/A8 b/lib/byte-to-hex-table/A8
deleted file mode 100644
index e49435269d33..000000000000
--- a/lib/byte-to-hex-table/A8
+++ /dev/null
@@ -1 +0,0 @@
-®
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/A9 b/lib/byte-to-hex-table/A9
deleted file mode 100644
index 8b43ca9ac41e..000000000000
--- a/lib/byte-to-hex-table/A9
+++ /dev/null
@@ -1 +0,0 @@
-©
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/AA b/lib/byte-to-hex-table/AA
deleted file mode 100644
index 5cd813e5c5f3..000000000000
--- a/lib/byte-to-hex-table/AA
+++ /dev/null
@@ -1 +0,0 @@
-™
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/AB b/lib/byte-to-hex-table/AB
deleted file mode 100644
index f9825866e00f..000000000000
--- a/lib/byte-to-hex-table/AB
+++ /dev/null
@@ -1 +0,0 @@
-´
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/AC b/lib/byte-to-hex-table/AC
deleted file mode 100644
index d77740a55759..000000000000
--- a/lib/byte-to-hex-table/AC
+++ /dev/null
@@ -1 +0,0 @@
-¨
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/AD b/lib/byte-to-hex-table/AD
deleted file mode 100644
index bd0fd3594223..000000000000
--- a/lib/byte-to-hex-table/AD
+++ /dev/null
@@ -1 +0,0 @@
-≠
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/AE b/lib/byte-to-hex-table/AE
deleted file mode 100644
index 9d3cd6889873..000000000000
--- a/lib/byte-to-hex-table/AE
+++ /dev/null
@@ -1 +0,0 @@
-Æ
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/AF b/lib/byte-to-hex-table/AF
deleted file mode 100644
index bd97d75340e4..000000000000
--- a/lib/byte-to-hex-table/AF
+++ /dev/null
@@ -1 +0,0 @@
-Ø
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/B0 b/lib/byte-to-hex-table/B0
deleted file mode 100644
index 8b0e2fb7fa3d..000000000000
--- a/lib/byte-to-hex-table/B0
+++ /dev/null
@@ -1 +0,0 @@
-∞
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/B1 b/lib/byte-to-hex-table/B1
deleted file mode 100644
index 8c53a7f5f36f..000000000000
--- a/lib/byte-to-hex-table/B1
+++ /dev/null
@@ -1 +0,0 @@
-±
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/B2 b/lib/byte-to-hex-table/B2
deleted file mode 100644
index 4489a6500354..000000000000
--- a/lib/byte-to-hex-table/B2
+++ /dev/null
@@ -1 +0,0 @@
-≤
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/B3 b/lib/byte-to-hex-table/B3
deleted file mode 100644
index 79b7e4bad2a1..000000000000
--- a/lib/byte-to-hex-table/B3
+++ /dev/null
@@ -1 +0,0 @@
-≥
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/B4 b/lib/byte-to-hex-table/B4
deleted file mode 100644
index b66e5558e5a6..000000000000
--- a/lib/byte-to-hex-table/B4
+++ /dev/null
@@ -1 +0,0 @@
-¥
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/B5 b/lib/byte-to-hex-table/B5
deleted file mode 100644
index 1987bbd3f002..000000000000
--- a/lib/byte-to-hex-table/B5
+++ /dev/null
@@ -1 +0,0 @@
-µ
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/B6 b/lib/byte-to-hex-table/B6
deleted file mode 100644
index 5bd7dea14b4c..000000000000
--- a/lib/byte-to-hex-table/B6
+++ /dev/null
@@ -1 +0,0 @@
-∂
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/B7 b/lib/byte-to-hex-table/B7
deleted file mode 100644
index ec5fd4221a9d..000000000000
--- a/lib/byte-to-hex-table/B7
+++ /dev/null
@@ -1 +0,0 @@
-∑
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/B8 b/lib/byte-to-hex-table/B8
deleted file mode 100644
index 13c603768561..000000000000
--- a/lib/byte-to-hex-table/B8
+++ /dev/null
@@ -1 +0,0 @@
-∏
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/B9 b/lib/byte-to-hex-table/B9
deleted file mode 100644
index 14ceb3ee12a1..000000000000
--- a/lib/byte-to-hex-table/B9
+++ /dev/null
@@ -1 +0,0 @@
-π
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/BA b/lib/byte-to-hex-table/BA
deleted file mode 100644
index 12183abc9e3e..000000000000
--- a/lib/byte-to-hex-table/BA
+++ /dev/null
@@ -1 +0,0 @@
-∫
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/BB b/lib/byte-to-hex-table/BB
deleted file mode 100644
index 1d8c7673ef78..000000000000
--- a/lib/byte-to-hex-table/BB
+++ /dev/null
@@ -1 +0,0 @@
-ª
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/BC b/lib/byte-to-hex-table/BC
deleted file mode 100644
index 9fc8861321f1..000000000000
--- a/lib/byte-to-hex-table/BC
+++ /dev/null
@@ -1 +0,0 @@
-º
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/BD b/lib/byte-to-hex-table/BD
deleted file mode 100644
index 9c95a6ba6af7..000000000000
--- a/lib/byte-to-hex-table/BD
+++ /dev/null
@@ -1 +0,0 @@
-Ω
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/BE b/lib/byte-to-hex-table/BE
deleted file mode 100644
index eec1a4233f3f..000000000000
--- a/lib/byte-to-hex-table/BE
+++ /dev/null
@@ -1 +0,0 @@
-æ
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/BF b/lib/byte-to-hex-table/BF
deleted file mode 100644
index 08e5b85ed7d8..000000000000
--- a/lib/byte-to-hex-table/BF
+++ /dev/null
@@ -1 +0,0 @@
-ø
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/C0 b/lib/byte-to-hex-table/C0
deleted file mode 100644
index e7754cae5ade..000000000000
--- a/lib/byte-to-hex-table/C0
+++ /dev/null
@@ -1 +0,0 @@
-¿
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/C1 b/lib/byte-to-hex-table/C1
deleted file mode 100644
index 825026bf2f91..000000000000
--- a/lib/byte-to-hex-table/C1
+++ /dev/null
@@ -1 +0,0 @@
-¡
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/C2 b/lib/byte-to-hex-table/C2
deleted file mode 100644
index 52771883833a..000000000000
--- a/lib/byte-to-hex-table/C2
+++ /dev/null
@@ -1 +0,0 @@
-¬
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/C3 b/lib/byte-to-hex-table/C3
deleted file mode 100644
index 6b10f9584314..000000000000
--- a/lib/byte-to-hex-table/C3
+++ /dev/null
@@ -1 +0,0 @@
-√
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/C4 b/lib/byte-to-hex-table/C4
deleted file mode 100644
index ef6080906700..000000000000
--- a/lib/byte-to-hex-table/C4
+++ /dev/null
@@ -1 +0,0 @@
-ƒ
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/C5 b/lib/byte-to-hex-table/C5
deleted file mode 100644
index 27f1d22a655c..000000000000
--- a/lib/byte-to-hex-table/C5
+++ /dev/null
@@ -1 +0,0 @@
-≈
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/C6 b/lib/byte-to-hex-table/C6
deleted file mode 100644
index 566d900abb9a..000000000000
--- a/lib/byte-to-hex-table/C6
+++ /dev/null
@@ -1 +0,0 @@
-∆
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/C7 b/lib/byte-to-hex-table/C7
deleted file mode 100644
index 6cc8370785d2..000000000000
--- a/lib/byte-to-hex-table/C7
+++ /dev/null
@@ -1 +0,0 @@
-«
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/C8 b/lib/byte-to-hex-table/C8
deleted file mode 100644
index 195ee38114e6..000000000000
--- a/lib/byte-to-hex-table/C8
+++ /dev/null
@@ -1 +0,0 @@
-»
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/C9 b/lib/byte-to-hex-table/C9
deleted file mode 100644
index f7cb26f07be1..000000000000
--- a/lib/byte-to-hex-table/C9
+++ /dev/null
@@ -1 +0,0 @@
-…
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/CA b/lib/byte-to-hex-table/CA
deleted file mode 100644
index cd571f464ed4..000000000000
--- a/lib/byte-to-hex-table/CA
+++ /dev/null
@@ -1 +0,0 @@
- 
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/CB b/lib/byte-to-hex-table/CB
deleted file mode 100644
index 9de294132dec..000000000000
--- a/lib/byte-to-hex-table/CB
+++ /dev/null
@@ -1 +0,0 @@
-À
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/CC b/lib/byte-to-hex-table/CC
deleted file mode 100644
index d50394efdf1c..000000000000
--- a/lib/byte-to-hex-table/CC
+++ /dev/null
@@ -1 +0,0 @@
-Ã
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/CD b/lib/byte-to-hex-table/CD
deleted file mode 100644
index 301792a3a0f4..000000000000
--- a/lib/byte-to-hex-table/CD
+++ /dev/null
@@ -1 +0,0 @@
-Õ
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/CE b/lib/byte-to-hex-table/CE
deleted file mode 100644
index 680fc5115355..000000000000
--- a/lib/byte-to-hex-table/CE
+++ /dev/null
@@ -1 +0,0 @@
-Œ
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/CF b/lib/byte-to-hex-table/CF
deleted file mode 100644
index 50c8be35f778..000000000000
--- a/lib/byte-to-hex-table/CF
+++ /dev/null
@@ -1 +0,0 @@
-œ
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/D0 b/lib/byte-to-hex-table/D0
deleted file mode 100644
index ea9ed43d2b24..000000000000
--- a/lib/byte-to-hex-table/D0
+++ /dev/null
@@ -1 +0,0 @@
-–
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/D1 b/lib/byte-to-hex-table/D1
deleted file mode 100644
index 2b8e128b91d3..000000000000
--- a/lib/byte-to-hex-table/D1
+++ /dev/null
@@ -1 +0,0 @@
-—
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/D2 b/lib/byte-to-hex-table/D2
deleted file mode 100644
index 080c324fec6a..000000000000
--- a/lib/byte-to-hex-table/D2
+++ /dev/null
@@ -1 +0,0 @@
-“
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/D3 b/lib/byte-to-hex-table/D3
deleted file mode 100644
index e5db411da00f..000000000000
--- a/lib/byte-to-hex-table/D3
+++ /dev/null
@@ -1 +0,0 @@
-”
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/D4 b/lib/byte-to-hex-table/D4
deleted file mode 100644
index 4be246088981..000000000000
--- a/lib/byte-to-hex-table/D4
+++ /dev/null
@@ -1 +0,0 @@
-‘
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/D5 b/lib/byte-to-hex-table/D5
deleted file mode 100644
index 9beacf8e6f5c..000000000000
--- a/lib/byte-to-hex-table/D5
+++ /dev/null
@@ -1 +0,0 @@
-’
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/D6 b/lib/byte-to-hex-table/D6
deleted file mode 100644
index afb09b4e6d0e..000000000000
--- a/lib/byte-to-hex-table/D6
+++ /dev/null
@@ -1 +0,0 @@
-÷
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/D7 b/lib/byte-to-hex-table/D7
deleted file mode 100644
index 34164076ecce..000000000000
--- a/lib/byte-to-hex-table/D7
+++ /dev/null
@@ -1 +0,0 @@
-◊
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/D8 b/lib/byte-to-hex-table/D8
deleted file mode 100644
index 07e2dac48ff6..000000000000
--- a/lib/byte-to-hex-table/D8
+++ /dev/null
@@ -1 +0,0 @@
-ÿ
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/D9 b/lib/byte-to-hex-table/D9
deleted file mode 100644
index 265ee26ceb27..000000000000
--- a/lib/byte-to-hex-table/D9
+++ /dev/null
@@ -1 +0,0 @@
-Ÿ
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/DA b/lib/byte-to-hex-table/DA
deleted file mode 100644
index b9798c2427e7..000000000000
--- a/lib/byte-to-hex-table/DA
+++ /dev/null
@@ -1 +0,0 @@
-⁄
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/DB b/lib/byte-to-hex-table/DB
deleted file mode 100644
index 05de4782e137..000000000000
--- a/lib/byte-to-hex-table/DB
+++ /dev/null
@@ -1 +0,0 @@
-€
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/DC b/lib/byte-to-hex-table/DC
deleted file mode 100644
index 4238428a9eac..000000000000
--- a/lib/byte-to-hex-table/DC
+++ /dev/null
@@ -1 +0,0 @@
-‹
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/DD b/lib/byte-to-hex-table/DD
deleted file mode 100644
index 4e3bc519eef7..000000000000
--- a/lib/byte-to-hex-table/DD
+++ /dev/null
@@ -1 +0,0 @@
-›
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/DE b/lib/byte-to-hex-table/DE
deleted file mode 100644
index b54b8e79bb8d..000000000000
--- a/lib/byte-to-hex-table/DE
+++ /dev/null
@@ -1 +0,0 @@
-ﬁ
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/DF b/lib/byte-to-hex-table/DF
deleted file mode 100644
index 7136b4c89bbc..000000000000
--- a/lib/byte-to-hex-table/DF
+++ /dev/null
@@ -1 +0,0 @@
-ﬂ
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/E0 b/lib/byte-to-hex-table/E0
deleted file mode 100644
index eda5949cbef3..000000000000
--- a/lib/byte-to-hex-table/E0
+++ /dev/null
@@ -1 +0,0 @@
-‡
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/E1 b/lib/byte-to-hex-table/E1
deleted file mode 100644
index 6d7ce64fb8c0..000000000000
--- a/lib/byte-to-hex-table/E1
+++ /dev/null
@@ -1 +0,0 @@
-·
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/E2 b/lib/byte-to-hex-table/E2
deleted file mode 100644
index 8a908eccd273..000000000000
--- a/lib/byte-to-hex-table/E2
+++ /dev/null
@@ -1 +0,0 @@
-‚
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/E3 b/lib/byte-to-hex-table/E3
deleted file mode 100644
index 2105af1f86eb..000000000000
--- a/lib/byte-to-hex-table/E3
+++ /dev/null
@@ -1 +0,0 @@
-„
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/E4 b/lib/byte-to-hex-table/E4
deleted file mode 100644
index 1bbf238cfb85..000000000000
--- a/lib/byte-to-hex-table/E4
+++ /dev/null
@@ -1 +0,0 @@
-‰
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/E5 b/lib/byte-to-hex-table/E5
deleted file mode 100644
index 8b1296cad20a..000000000000
--- a/lib/byte-to-hex-table/E5
+++ /dev/null
@@ -1 +0,0 @@
-Â
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/E6 b/lib/byte-to-hex-table/E6
deleted file mode 100644
index e2cd95fdbf76..000000000000
--- a/lib/byte-to-hex-table/E6
+++ /dev/null
@@ -1 +0,0 @@
-Ê
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/E7 b/lib/byte-to-hex-table/E7
deleted file mode 100644
index 148a7b00c194..000000000000
--- a/lib/byte-to-hex-table/E7
+++ /dev/null
@@ -1 +0,0 @@
-Á
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/E8 b/lib/byte-to-hex-table/E8
deleted file mode 100644
index 7c4234569027..000000000000
--- a/lib/byte-to-hex-table/E8
+++ /dev/null
@@ -1 +0,0 @@
-Ë
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/E9 b/lib/byte-to-hex-table/E9
deleted file mode 100644
index 92a39f398b80..000000000000
--- a/lib/byte-to-hex-table/E9
+++ /dev/null
@@ -1 +0,0 @@
-È
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/EA b/lib/byte-to-hex-table/EA
deleted file mode 100644
index 40a2dbb37b14..000000000000
--- a/lib/byte-to-hex-table/EA
+++ /dev/null
@@ -1 +0,0 @@
-Í
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/EB b/lib/byte-to-hex-table/EB
deleted file mode 100644
index b8635bcf0d86..000000000000
--- a/lib/byte-to-hex-table/EB
+++ /dev/null
@@ -1 +0,0 @@
-Î
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/EC b/lib/byte-to-hex-table/EC
deleted file mode 100644
index 0901ffdd0da4..000000000000
--- a/lib/byte-to-hex-table/EC
+++ /dev/null
@@ -1 +0,0 @@
-Ï
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/ED b/lib/byte-to-hex-table/ED
deleted file mode 100644
index 6d0b7ebde95e..000000000000
--- a/lib/byte-to-hex-table/ED
+++ /dev/null
@@ -1 +0,0 @@
-Ì
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/EE b/lib/byte-to-hex-table/EE
deleted file mode 100644
index 835a58163545..000000000000
--- a/lib/byte-to-hex-table/EE
+++ /dev/null
@@ -1 +0,0 @@
-Ó
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/EF b/lib/byte-to-hex-table/EF
deleted file mode 100644
index a4a063a15732..000000000000
--- a/lib/byte-to-hex-table/EF
+++ /dev/null
@@ -1 +0,0 @@
-Ô
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/F0 b/lib/byte-to-hex-table/F0
deleted file mode 100644
index 04f7b5be6987..000000000000
--- a/lib/byte-to-hex-table/F0
+++ /dev/null
@@ -1 +0,0 @@
-
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/F1 b/lib/byte-to-hex-table/F1
deleted file mode 100644
index 7de85f863158..000000000000
--- a/lib/byte-to-hex-table/F1
+++ /dev/null
@@ -1 +0,0 @@
-Ò
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/F2 b/lib/byte-to-hex-table/F2
deleted file mode 100644
index ddf3b06abfe0..000000000000
--- a/lib/byte-to-hex-table/F2
+++ /dev/null
@@ -1 +0,0 @@
-Ú
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/F3 b/lib/byte-to-hex-table/F3
deleted file mode 100644
index f1b38290cdf3..000000000000
--- a/lib/byte-to-hex-table/F3
+++ /dev/null
@@ -1 +0,0 @@
-Û
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/F4 b/lib/byte-to-hex-table/F4
deleted file mode 100644
index 3a6e607aa5ab..000000000000
--- a/lib/byte-to-hex-table/F4
+++ /dev/null
@@ -1 +0,0 @@
-Ù
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/F5 b/lib/byte-to-hex-table/F5
deleted file mode 100644
index bb7d13c5e9ac..000000000000
--- a/lib/byte-to-hex-table/F5
+++ /dev/null
@@ -1 +0,0 @@
-ı
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/F6 b/lib/byte-to-hex-table/F6
deleted file mode 100644
index f7a8cadeb57c..000000000000
--- a/lib/byte-to-hex-table/F6
+++ /dev/null
@@ -1 +0,0 @@
-ˆ
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/F7 b/lib/byte-to-hex-table/F7
deleted file mode 100644
index 009080e8e0bf..000000000000
--- a/lib/byte-to-hex-table/F7
+++ /dev/null
@@ -1 +0,0 @@
-˜
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/F8 b/lib/byte-to-hex-table/F8
deleted file mode 100644
index 0022a3ee843f..000000000000
--- a/lib/byte-to-hex-table/F8
+++ /dev/null
@@ -1 +0,0 @@
-¯
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/F9 b/lib/byte-to-hex-table/F9
deleted file mode 100644
index 395831125cab..000000000000
--- a/lib/byte-to-hex-table/F9
+++ /dev/null
@@ -1 +0,0 @@
-˘
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/FA b/lib/byte-to-hex-table/FA
deleted file mode 100644
index e0074173a81d..000000000000
--- a/lib/byte-to-hex-table/FA
+++ /dev/null
@@ -1 +0,0 @@
-˙
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/FB b/lib/byte-to-hex-table/FB
deleted file mode 100644
index 5639b6ddcf62..000000000000
--- a/lib/byte-to-hex-table/FB
+++ /dev/null
@@ -1 +0,0 @@
-˚
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/FC b/lib/byte-to-hex-table/FC
deleted file mode 100644
index 0f0f3e3b1ff2..000000000000
--- a/lib/byte-to-hex-table/FC
+++ /dev/null
@@ -1 +0,0 @@
-¸
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/FD b/lib/byte-to-hex-table/FD
deleted file mode 100644
index 39e8d6602517..000000000000
--- a/lib/byte-to-hex-table/FD
+++ /dev/null
@@ -1 +0,0 @@
-˝
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/FE b/lib/byte-to-hex-table/FE
deleted file mode 100644
index 050ac90ecbd9..000000000000
--- a/lib/byte-to-hex-table/FE
+++ /dev/null
@@ -1 +0,0 @@
-˛
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/FF b/lib/byte-to-hex-table/FF
deleted file mode 100644
index ce542efaa512..000000000000
--- a/lib/byte-to-hex-table/FF
+++ /dev/null
@@ -1 +0,0 @@
-ˇ
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/all-bytes-except-null.bin b/lib/byte-to-hex-table/all-bytes-except-null.bin
new file mode 100644
index 000000000000..017b909e8e8e
--- /dev/null
+++ b/lib/byte-to-hex-table/all-bytes-except-null.bin
@@ -0,0 +1,2 @@
+	
+ !"#$%&'()*+,-./0123456789:;<=>?@ABCDEFGHIJKLMNOPQRSTUVWXYZ[\]^_`abcdefghijklmnopqrstuvwxyz{|}~ÄÅÇÉÑÖÜáàâäãåçéèêëíìîïñóòôöõúùûü†°¢£§•¶ß®©™´¨≠ÆØ∞±≤≥¥µ∂∑∏π∫ªºΩæø¿¡¬√ƒ≈∆«»… ÀÃÕŒœ–—“”‘’÷◊ÿŸ⁄€‹›ﬁﬂ‡·‚„‰ÂÊÁËÈÍÎÏÌÓÔÒÚÛÙıˆ˜¯˘˙˚¸˝˛ˇ
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/default.nix b/lib/byte-to-hex-table/default.nix
index 111fff3e45c7..6bba02546e8a 100644
--- a/lib/byte-to-hex-table/default.nix
+++ b/lib/byte-to-hex-table/default.nix
@@ -1,18 +1,56 @@
-lib:
+# Generates a lookup table mapping bytes (as single-byte strings) to their
+# hexadecimal representation (as two-character uppercase strings).
+#
+# This is used by lib.strings.escapePythonBytes to convert arbitrary byte
+# sequences into Python bytes literals.
+
 let
-  dir = ./.;
-  dirListing = builtins.readDir dir;
-  getFileContents = name: value: builtins.readFile "${dir}/${name}";
-  filenameToContents = builtins.mapAttrs getFileContents dirListing;
+  # Hex digits
+  hexDigits = [
+    "0"
+    "1"
+    "2"
+    "3"
+    "4"
+    "5"
+    "6"
+    "7"
+    "8"
+    "9"
+    "A"
+    "B"
+    "C"
+    "D"
+    "E"
+    "F"
+  ];
+
+  # Generate a two-digit hex string from a number (0-255).
+  toHex =
+    n:
+    let
+      high = n / 16;
+      low = n - (high * 16);
+    in
+    builtins.elemAt hexDigits high + builtins.elemAt hexDigits low;
+
+  # Create a string containing all bytes from 0x01 to 0xFF.
+  # We do this by reading a pre-generated binary file that contains all these bytes.
+  # This is necessary because Nix doesn't provide a way to construct arbitrary
+  # byte values programmatically - we can only work with strings that come from
+  # external sources (files, environment variables, etc.).
+  allBytesFile = ./all-bytes-except-null.bin;
+  allBytes = builtins.readFile allBytesFile;
+
+  # Split the string into individual bytes.
+  byteList = builtins.genList (i: builtins.substring i 1 allBytes) (builtins.stringLength allBytes);
+
+  # Create attribute set mapping each byte to its hex representation.
+  # We know the file contains bytes 0x01 through 0xFF in order.
+  byteAttrs = builtins.genList (i: {
+    name = builtins.elemAt byteList i;
+    value = toHex (i + 1);
+  }) 255;
 
-  filenameToContentsAsList = lib.attrsets.attrsToList filenameToContents;
-  swapNameAndValue =
-    { name, value }:
-    {
-      name = value;
-      value = name;
-    };
-  contentsToFilenameAsList = builtins.map swapNameAndValue filenameToContentsAsList;
-  contentsToFilename = builtins.listToAttrs contentsToFilenameAsList;
 in
-contentsToFilename
+builtins.listToAttrs byteAttrs
diff --git a/lib/strings.nix b/lib/strings.nix
index 65aa2d800aa3..19a381bcb527 100644
--- a/lib/strings.nix
+++ b/lib/strings.nix
@@ -1544,7 +1544,7 @@ rec {
   escapePythonBytes =
     s:
     let
-      byteToHexTable = import ./byte-to-hex-table lib;
+      byteToHexTable = import ./byte-to-hex-table;
       byteToEscapedHex = byte: "\\x${builtins.getAttr byte byteToHexTable}";
 
       argumentWithoutContext = unsafeDiscardStringContext s;
diff --git a/lib/tests/python/all-bytes-except-null.bin b/lib/tests/python/all-bytes-except-null.bin
deleted file mode 100644
index 017b909e8e8e..000000000000
--- a/lib/tests/python/all-bytes-except-null.bin
+++ /dev/null
@@ -1,2 +0,0 @@
-	
- !"#$%&'()*+,-./0123456789:;<=>?@ABCDEFGHIJKLMNOPQRSTUVWXYZ[\]^_`abcdefghijklmnopqrstuvwxyz{|}~ÄÅÇÉÑÖÜáàâäãåçéèêëíìîïñóòôöõúùûü†°¢£§•¶ß®©™´¨≠ÆØ∞±≤≥¥µ∂∑∏π∫ªºΩæø¿¡¬√ƒ≈∆«»… ÀÃÕŒœ–—“”‘’÷◊ÿŸ⁄€‹›ﬁﬂ‡·‚„‰ÂÊÁËÈÍÎÏÌÓÔÒÚÛÙıˆ˜¯˘˙˚¸˝˛ˇ
\ No newline at end of file
diff --git a/lib/tests/python/default.nix b/lib/tests/python/default.nix
index e0591adc4a8f..3d0b7e2c4463 100644
--- a/lib/tests/python/default.nix
+++ b/lib/tests/python/default.nix
@@ -15,7 +15,7 @@
   lib ? pkgs.lib,
 }:
 let
-  allBytesExceptNullPath = ./all-bytes-except-null.bin;
+  allBytesExceptNullPath = ../../byte-to-hex-table/all-bytes-except-null.bin;
   allBytesExceptNullData = lib.strings.readFile allBytesExceptNullPath;
   emptyFilePath = ./empty-file.bin;
   emptyFileData = lib.strings.readFile emptyFilePath;
