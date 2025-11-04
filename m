From: "Jason Yundt" <jason@jasonyundt.email>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] lib.strings: init escapePythonBytes
Date: Tue, 04 Nov 2025 15:12:52 +0000
Message-ID: <458502.patch.78c1892117cc@nixpkgs.nixlore.dev>
In-Reply-To: <458502@nixpkgs.nixlore.dev>
References: <458502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458502/commits/78c1892117ccd17a71d831782488cfb50e3d390c
X-GitHub-Login: Jayman2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I often write Nix expressions that produce scripts that have Nix strings
embedded in them. In other words, I often do stuff like this:

  { pkgs }:
  pkgs.writeShellScriptBin "example-script" ''
    printf 'Location of hello: %q\n' ${pkgs.lib.strings.escapeShellArg "${pkgs.hello}"}
  ''

When I find myself wanting to embed a Nix string into a script, I use
lib.strings.escapeShellArg most of the time because I write most of
those script in Bash. Sometimes though, I write those scripts in the
Python programming language so I can‚Äôt use lib.strings.escapeShellArg.

The first time that I remember running into this situation was when I
was working on #289653. I had originally tried writing ecwolf‚Äôs update
script in Bash, but I found it difficult to write Bash code that would
parse the data that the script would download from debian.drdteam.org. I
then found a Python library that would do most of the parsing for me so
I switched to using the Python programming language, but that meant that
I could no longer use lib.strings.escapeShellArg. I ended up finding a
workaround (passing the Nix string as a command-line argument to the
Python script), but using workarounds is not ideal.

I recently started working on a Disko [1] pull request, and I ran into
the same problem again. I was writing a NixOS test for the functionality
that my pull request adds, and I found myself wanting to embed a Nix
string into a testScript [2]. I looked in Nixpkgs‚Äôs nixos/tests
directory to try and find a workaround. I did not find a workaround.
Instead, I found stuff like this (quote from nixos/tests/3proxy.nix):

>     peer0.succeed(
>         "${pkgs.wget}/bin/wget -e use_proxy=yes -e http_proxy=http://192.168.0.2:3128 -S -O /dev/null http://216.58.211.112:9999"
>     )

Code written like that will break if the path to the Nix store contains
certain characters. For example, in the future, someone‚Äôs Nix store
might be located at C:\nix\store [3]. In that situation, that previously
quoted chunk of code would turn into something like this:

>     peer0.succeed(
>         "C:\nix\store\<hash>-wget-<version>/bin/wget -e use_proxy=yes -e http_proxy=http://192.168.0.2:3128 -S -O /dev/null http://216.58.211.112:9999"
>     )

The ‚Äú\n‚Äù in that line of code would be interpreted as a newline which is
clearly not what that author of that code intended.

---

This issue seems to come up often enough that we ought to have a proper
solution for it. This change adds a new lib.strings.escapePythonBytes
Nix function so that we don‚Äôt have to work around or ignore this problem
anymore.

---

In order to avoid Import From Derivation [4], this change adds some
automatically generated files. I generated those files by building this
Nix expression:

  let
    nixpkgsCommit = "32ac3bd1104493f70a7ad3449abfc4723a1313f3";
    nixpkgsDirectory = builtins.fetchTarball {
      url = "https://github.com/NixOS/nixpkgs/archive/${nixpkgsCommit}.tar.gz";
      sha256 = "08bmaiakl1lygwjgzfxsnb6027vahsvr6vh314kgyx500qbzqqch";
    };
    pkgs = import nixpkgsDirectory { };
  in
  pkgs.runCommandWith
    {
      name = "auto-generated-files-for-escape-python-bytes";
    }
    ''
      mkdir --parents "$out/byte-to-hex-table"
      # We‚Äôre skiping 0 here because Nix strings can‚Äôt contain null bytes [1].
      #
      # [1]: <https://github.com/NixOS/nix/issues/1307>
      for (( i=1; i < 256; i++))
      do
        printf -v iInHex '%02X' "$i"
        printf "\\x$iInHex" | tee "$out/byte-to-hex-table/$iInHex" >> "$out/all-bytes-except-null.bin"
      done
    ''

---

[1]: <https://github.com/nix-community/disko>
[2]: <https://nixos.org/manual/nixos/unstable/#test-opt-testScript>
[3]: <https://github.com/NixOS/nix/issues/9389>
[4]: <https://github.com/NixOS/nixpkgs/blob/32ac3bd1104493f70a7ad3449abfc4723a1313f3/pkgs/README.md#import-from-derivation>
---
 ci/default.nix                             |  8 +++
 lib/README.md                              |  2 +
 lib/byte-to-hex-table/.gitattributes       |  5 ++
 lib/byte-to-hex-table/01                   |  1 +
 lib/byte-to-hex-table/02                   |  1 +
 lib/byte-to-hex-table/03                   |  1 +
 lib/byte-to-hex-table/04                   |  1 +
 lib/byte-to-hex-table/05                   |  1 +
 lib/byte-to-hex-table/06                   |  1 +
 lib/byte-to-hex-table/07                   |  1 +
 lib/byte-to-hex-table/08                   |  1 +
 lib/byte-to-hex-table/09                   |  1 +
 lib/byte-to-hex-table/0A                   |  1 +
 lib/byte-to-hex-table/0B                   |  1 +
 lib/byte-to-hex-table/0C                   |  1 +
 lib/byte-to-hex-table/0D                   |  1 +
 lib/byte-to-hex-table/0E                   |  1 +
 lib/byte-to-hex-table/0F                   |  1 +
 lib/byte-to-hex-table/10                   |  1 +
 lib/byte-to-hex-table/11                   |  1 +
 lib/byte-to-hex-table/12                   |  1 +
 lib/byte-to-hex-table/13                   |  1 +
 lib/byte-to-hex-table/14                   |  1 +
 lib/byte-to-hex-table/15                   |  1 +
 lib/byte-to-hex-table/16                   |  1 +
 lib/byte-to-hex-table/17                   |  1 +
 lib/byte-to-hex-table/18                   |  1 +
 lib/byte-to-hex-table/19                   |  1 +
 lib/byte-to-hex-table/1A                   |  1 +
 lib/byte-to-hex-table/1B                   |  1 +
 lib/byte-to-hex-table/1C                   |  1 +
 lib/byte-to-hex-table/1D                   |  1 +
 lib/byte-to-hex-table/1E                   |  1 +
 lib/byte-to-hex-table/1F                   |  1 +
 lib/byte-to-hex-table/20                   |  1 +
 lib/byte-to-hex-table/21                   |  1 +
 lib/byte-to-hex-table/22                   |  1 +
 lib/byte-to-hex-table/23                   |  1 +
 lib/byte-to-hex-table/24                   |  1 +
 lib/byte-to-hex-table/25                   |  1 +
 lib/byte-to-hex-table/26                   |  1 +
 lib/byte-to-hex-table/27                   |  1 +
 lib/byte-to-hex-table/28                   |  1 +
 lib/byte-to-hex-table/29                   |  1 +
 lib/byte-to-hex-table/2A                   |  1 +
 lib/byte-to-hex-table/2B                   |  1 +
 lib/byte-to-hex-table/2C                   |  1 +
 lib/byte-to-hex-table/2D                   |  1 +
 lib/byte-to-hex-table/2E                   |  1 +
 lib/byte-to-hex-table/2F                   |  1 +
 lib/byte-to-hex-table/30                   |  1 +
 lib/byte-to-hex-table/31                   |  1 +
 lib/byte-to-hex-table/32                   |  1 +
 lib/byte-to-hex-table/33                   |  1 +
 lib/byte-to-hex-table/34                   |  1 +
 lib/byte-to-hex-table/35                   |  1 +
 lib/byte-to-hex-table/36                   |  1 +
 lib/byte-to-hex-table/37                   |  1 +
 lib/byte-to-hex-table/38                   |  1 +
 lib/byte-to-hex-table/39                   |  1 +
 lib/byte-to-hex-table/3A                   |  1 +
 lib/byte-to-hex-table/3B                   |  1 +
 lib/byte-to-hex-table/3C                   |  1 +
 lib/byte-to-hex-table/3D                   |  1 +
 lib/byte-to-hex-table/3E                   |  1 +
 lib/byte-to-hex-table/3F                   |  1 +
 lib/byte-to-hex-table/40                   |  1 +
 lib/byte-to-hex-table/41                   |  1 +
 lib/byte-to-hex-table/42                   |  1 +
 lib/byte-to-hex-table/43                   |  1 +
 lib/byte-to-hex-table/44                   |  1 +
 lib/byte-to-hex-table/45                   |  1 +
 lib/byte-to-hex-table/46                   |  1 +
 lib/byte-to-hex-table/47                   |  1 +
 lib/byte-to-hex-table/48                   |  1 +
 lib/byte-to-hex-table/49                   |  1 +
 lib/byte-to-hex-table/4A                   |  1 +
 lib/byte-to-hex-table/4B                   |  1 +
 lib/byte-to-hex-table/4C                   |  1 +
 lib/byte-to-hex-table/4D                   |  1 +
 lib/byte-to-hex-table/4E                   |  1 +
 lib/byte-to-hex-table/4F                   |  1 +
 lib/byte-to-hex-table/50                   |  1 +
 lib/byte-to-hex-table/51                   |  1 +
 lib/byte-to-hex-table/52                   |  1 +
 lib/byte-to-hex-table/53                   |  1 +
 lib/byte-to-hex-table/54                   |  1 +
 lib/byte-to-hex-table/55                   |  1 +
 lib/byte-to-hex-table/56                   |  1 +
 lib/byte-to-hex-table/57                   |  1 +
 lib/byte-to-hex-table/58                   |  1 +
 lib/byte-to-hex-table/59                   |  1 +
 lib/byte-to-hex-table/5A                   |  1 +
 lib/byte-to-hex-table/5B                   |  1 +
 lib/byte-to-hex-table/5C                   |  1 +
 lib/byte-to-hex-table/5D                   |  1 +
 lib/byte-to-hex-table/5E                   |  1 +
 lib/byte-to-hex-table/5F                   |  1 +
 lib/byte-to-hex-table/60                   |  1 +
 lib/byte-to-hex-table/61                   |  1 +
 lib/byte-to-hex-table/62                   |  1 +
 lib/byte-to-hex-table/63                   |  1 +
 lib/byte-to-hex-table/64                   |  1 +
 lib/byte-to-hex-table/65                   |  1 +
 lib/byte-to-hex-table/66                   |  1 +
 lib/byte-to-hex-table/67                   |  1 +
 lib/byte-to-hex-table/68                   |  1 +
 lib/byte-to-hex-table/69                   |  1 +
 lib/byte-to-hex-table/6A                   |  1 +
 lib/byte-to-hex-table/6B                   |  1 +
 lib/byte-to-hex-table/6C                   |  1 +
 lib/byte-to-hex-table/6D                   |  1 +
 lib/byte-to-hex-table/6E                   |  1 +
 lib/byte-to-hex-table/6F                   |  1 +
 lib/byte-to-hex-table/70                   |  1 +
 lib/byte-to-hex-table/71                   |  1 +
 lib/byte-to-hex-table/72                   |  1 +
 lib/byte-to-hex-table/73                   |  1 +
 lib/byte-to-hex-table/74                   |  1 +
 lib/byte-to-hex-table/75                   |  1 +
 lib/byte-to-hex-table/76                   |  1 +
 lib/byte-to-hex-table/77                   |  1 +
 lib/byte-to-hex-table/78                   |  1 +
 lib/byte-to-hex-table/79                   |  1 +
 lib/byte-to-hex-table/7A                   |  1 +
 lib/byte-to-hex-table/7B                   |  1 +
 lib/byte-to-hex-table/7C                   |  1 +
 lib/byte-to-hex-table/7D                   |  1 +
 lib/byte-to-hex-table/7E                   |  1 +
 lib/byte-to-hex-table/7F                   |  1 +
 lib/byte-to-hex-table/80                   |  1 +
 lib/byte-to-hex-table/81                   |  1 +
 lib/byte-to-hex-table/82                   |  1 +
 lib/byte-to-hex-table/83                   |  1 +
 lib/byte-to-hex-table/84                   |  1 +
 lib/byte-to-hex-table/85                   |  1 +
 lib/byte-to-hex-table/86                   |  1 +
 lib/byte-to-hex-table/87                   |  1 +
 lib/byte-to-hex-table/88                   |  1 +
 lib/byte-to-hex-table/89                   |  1 +
 lib/byte-to-hex-table/8A                   |  1 +
 lib/byte-to-hex-table/8B                   |  1 +
 lib/byte-to-hex-table/8C                   |  1 +
 lib/byte-to-hex-table/8D                   |  1 +
 lib/byte-to-hex-table/8E                   |  1 +
 lib/byte-to-hex-table/8F                   |  1 +
 lib/byte-to-hex-table/90                   |  1 +
 lib/byte-to-hex-table/91                   |  1 +
 lib/byte-to-hex-table/92                   |  1 +
 lib/byte-to-hex-table/93                   |  1 +
 lib/byte-to-hex-table/94                   |  1 +
 lib/byte-to-hex-table/95                   |  1 +
 lib/byte-to-hex-table/96                   |  1 +
 lib/byte-to-hex-table/97                   |  1 +
 lib/byte-to-hex-table/98                   |  1 +
 lib/byte-to-hex-table/99                   |  1 +
 lib/byte-to-hex-table/9A                   |  1 +
 lib/byte-to-hex-table/9B                   |  1 +
 lib/byte-to-hex-table/9C                   |  1 +
 lib/byte-to-hex-table/9D                   |  1 +
 lib/byte-to-hex-table/9E                   |  1 +
 lib/byte-to-hex-table/9F                   |  1 +
 lib/byte-to-hex-table/A0                   |  1 +
 lib/byte-to-hex-table/A1                   |  1 +
 lib/byte-to-hex-table/A2                   |  1 +
 lib/byte-to-hex-table/A3                   |  1 +
 lib/byte-to-hex-table/A4                   |  1 +
 lib/byte-to-hex-table/A5                   |  1 +
 lib/byte-to-hex-table/A6                   |  1 +
 lib/byte-to-hex-table/A7                   |  1 +
 lib/byte-to-hex-table/A8                   |  1 +
 lib/byte-to-hex-table/A9                   |  1 +
 lib/byte-to-hex-table/AA                   |  1 +
 lib/byte-to-hex-table/AB                   |  1 +
 lib/byte-to-hex-table/AC                   |  1 +
 lib/byte-to-hex-table/AD                   |  1 +
 lib/byte-to-hex-table/AE                   |  1 +
 lib/byte-to-hex-table/AF                   |  1 +
 lib/byte-to-hex-table/B0                   |  1 +
 lib/byte-to-hex-table/B1                   |  1 +
 lib/byte-to-hex-table/B2                   |  1 +
 lib/byte-to-hex-table/B3                   |  1 +
 lib/byte-to-hex-table/B4                   |  1 +
 lib/byte-to-hex-table/B5                   |  1 +
 lib/byte-to-hex-table/B6                   |  1 +
 lib/byte-to-hex-table/B7                   |  1 +
 lib/byte-to-hex-table/B8                   |  1 +
 lib/byte-to-hex-table/B9                   |  1 +
 lib/byte-to-hex-table/BA                   |  1 +
 lib/byte-to-hex-table/BB                   |  1 +
 lib/byte-to-hex-table/BC                   |  1 +
 lib/byte-to-hex-table/BD                   |  1 +
 lib/byte-to-hex-table/BE                   |  1 +
 lib/byte-to-hex-table/BF                   |  1 +
 lib/byte-to-hex-table/C0                   |  1 +
 lib/byte-to-hex-table/C1                   |  1 +
 lib/byte-to-hex-table/C2                   |  1 +
 lib/byte-to-hex-table/C3                   |  1 +
 lib/byte-to-hex-table/C4                   |  1 +
 lib/byte-to-hex-table/C5                   |  1 +
 lib/byte-to-hex-table/C6                   |  1 +
 lib/byte-to-hex-table/C7                   |  1 +
 lib/byte-to-hex-table/C8                   |  1 +
 lib/byte-to-hex-table/C9                   |  1 +
 lib/byte-to-hex-table/CA                   |  1 +
 lib/byte-to-hex-table/CB                   |  1 +
 lib/byte-to-hex-table/CC                   |  1 +
 lib/byte-to-hex-table/CD                   |  1 +
 lib/byte-to-hex-table/CE                   |  1 +
 lib/byte-to-hex-table/CF                   |  1 +
 lib/byte-to-hex-table/D0                   |  1 +
 lib/byte-to-hex-table/D1                   |  1 +
 lib/byte-to-hex-table/D2                   |  1 +
 lib/byte-to-hex-table/D3                   |  1 +
 lib/byte-to-hex-table/D4                   |  1 +
 lib/byte-to-hex-table/D5                   |  1 +
 lib/byte-to-hex-table/D6                   |  1 +
 lib/byte-to-hex-table/D7                   |  1 +
 lib/byte-to-hex-table/D8                   |  1 +
 lib/byte-to-hex-table/D9                   |  1 +
 lib/byte-to-hex-table/DA                   |  1 +
 lib/byte-to-hex-table/DB                   |  1 +
 lib/byte-to-hex-table/DC                   |  1 +
 lib/byte-to-hex-table/DD                   |  1 +
 lib/byte-to-hex-table/DE                   |  1 +
 lib/byte-to-hex-table/DF                   |  1 +
 lib/byte-to-hex-table/E0                   |  1 +
 lib/byte-to-hex-table/E1                   |  1 +
 lib/byte-to-hex-table/E2                   |  1 +
 lib/byte-to-hex-table/E3                   |  1 +
 lib/byte-to-hex-table/E4                   |  1 +
 lib/byte-to-hex-table/E5                   |  1 +
 lib/byte-to-hex-table/E6                   |  1 +
 lib/byte-to-hex-table/E7                   |  1 +
 lib/byte-to-hex-table/E8                   |  1 +
 lib/byte-to-hex-table/E9                   |  1 +
 lib/byte-to-hex-table/EA                   |  1 +
 lib/byte-to-hex-table/EB                   |  1 +
 lib/byte-to-hex-table/EC                   |  1 +
 lib/byte-to-hex-table/ED                   |  1 +
 lib/byte-to-hex-table/EE                   |  1 +
 lib/byte-to-hex-table/EF                   |  1 +
 lib/byte-to-hex-table/F0                   |  1 +
 lib/byte-to-hex-table/F1                   |  1 +
 lib/byte-to-hex-table/F2                   |  1 +
 lib/byte-to-hex-table/F3                   |  1 +
 lib/byte-to-hex-table/F4                   |  1 +
 lib/byte-to-hex-table/F5                   |  1 +
 lib/byte-to-hex-table/F6                   |  1 +
 lib/byte-to-hex-table/F7                   |  1 +
 lib/byte-to-hex-table/F8                   |  1 +
 lib/byte-to-hex-table/F9                   |  1 +
 lib/byte-to-hex-table/FA                   |  1 +
 lib/byte-to-hex-table/FB                   |  1 +
 lib/byte-to-hex-table/FC                   |  1 +
 lib/byte-to-hex-table/FD                   |  1 +
 lib/byte-to-hex-table/FE                   |  1 +
 lib/byte-to-hex-table/FF                   |  1 +
 lib/byte-to-hex-table/default.nix          | 18 ++++++
 lib/default.nix                            |  1 +
 lib/strings.nix                            | 67 ++++++++++++++++++++++
 lib/tests/python/all-bytes-except-null.bin |  2 +
 lib/tests/python/default.nix               | 66 +++++++++++++++++++++
 lib/tests/python/empty-file.bin            |  0
 lib/tests/release.nix                      |  3 +
 265 files changed, 427 insertions(+)
 create mode 100644 lib/byte-to-hex-table/.gitattributes
 create mode 100644 lib/byte-to-hex-table/01
 create mode 100644 lib/byte-to-hex-table/02
 create mode 100644 lib/byte-to-hex-table/03
 create mode 100644 lib/byte-to-hex-table/04
 create mode 100644 lib/byte-to-hex-table/05
 create mode 100644 lib/byte-to-hex-table/06
 create mode 100644 lib/byte-to-hex-table/07
 create mode 100644 lib/byte-to-hex-table/08
 create mode 100644 lib/byte-to-hex-table/09
 create mode 100644 lib/byte-to-hex-table/0A
 create mode 100644 lib/byte-to-hex-table/0B
 create mode 100644 lib/byte-to-hex-table/0C
 create mode 100644 lib/byte-to-hex-table/0D
 create mode 100644 lib/byte-to-hex-table/0E
 create mode 100644 lib/byte-to-hex-table/0F
 create mode 100644 lib/byte-to-hex-table/10
 create mode 100644 lib/byte-to-hex-table/11
 create mode 100644 lib/byte-to-hex-table/12
 create mode 100644 lib/byte-to-hex-table/13
 create mode 100644 lib/byte-to-hex-table/14
 create mode 100644 lib/byte-to-hex-table/15
 create mode 100644 lib/byte-to-hex-table/16
 create mode 100644 lib/byte-to-hex-table/17
 create mode 100644 lib/byte-to-hex-table/18
 create mode 100644 lib/byte-to-hex-table/19
 create mode 100644 lib/byte-to-hex-table/1A
 create mode 100644 lib/byte-to-hex-table/1B
 create mode 100644 lib/byte-to-hex-table/1C
 create mode 100644 lib/byte-to-hex-table/1D
 create mode 100644 lib/byte-to-hex-table/1E
 create mode 100644 lib/byte-to-hex-table/1F
 create mode 100644 lib/byte-to-hex-table/20
 create mode 100644 lib/byte-to-hex-table/21
 create mode 100644 lib/byte-to-hex-table/22
 create mode 100644 lib/byte-to-hex-table/23
 create mode 100644 lib/byte-to-hex-table/24
 create mode 100644 lib/byte-to-hex-table/25
 create mode 100644 lib/byte-to-hex-table/26
 create mode 100644 lib/byte-to-hex-table/27
 create mode 100644 lib/byte-to-hex-table/28
 create mode 100644 lib/byte-to-hex-table/29
 create mode 100644 lib/byte-to-hex-table/2A
 create mode 100644 lib/byte-to-hex-table/2B
 create mode 100644 lib/byte-to-hex-table/2C
 create mode 100644 lib/byte-to-hex-table/2D
 create mode 100644 lib/byte-to-hex-table/2E
 create mode 100644 lib/byte-to-hex-table/2F
 create mode 100644 lib/byte-to-hex-table/30
 create mode 100644 lib/byte-to-hex-table/31
 create mode 100644 lib/byte-to-hex-table/32
 create mode 100644 lib/byte-to-hex-table/33
 create mode 100644 lib/byte-to-hex-table/34
 create mode 100644 lib/byte-to-hex-table/35
 create mode 100644 lib/byte-to-hex-table/36
 create mode 100644 lib/byte-to-hex-table/37
 create mode 100644 lib/byte-to-hex-table/38
 create mode 100644 lib/byte-to-hex-table/39
 create mode 100644 lib/byte-to-hex-table/3A
 create mode 100644 lib/byte-to-hex-table/3B
 create mode 100644 lib/byte-to-hex-table/3C
 create mode 100644 lib/byte-to-hex-table/3D
 create mode 100644 lib/byte-to-hex-table/3E
 create mode 100644 lib/byte-to-hex-table/3F
 create mode 100644 lib/byte-to-hex-table/40
 create mode 100644 lib/byte-to-hex-table/41
 create mode 100644 lib/byte-to-hex-table/42
 create mode 100644 lib/byte-to-hex-table/43
 create mode 100644 lib/byte-to-hex-table/44
 create mode 100644 lib/byte-to-hex-table/45
 create mode 100644 lib/byte-to-hex-table/46
 create mode 100644 lib/byte-to-hex-table/47
 create mode 100644 lib/byte-to-hex-table/48
 create mode 100644 lib/byte-to-hex-table/49
 create mode 100644 lib/byte-to-hex-table/4A
 create mode 100644 lib/byte-to-hex-table/4B
 create mode 100644 lib/byte-to-hex-table/4C
 create mode 100644 lib/byte-to-hex-table/4D
 create mode 100644 lib/byte-to-hex-table/4E
 create mode 100644 lib/byte-to-hex-table/4F
 create mode 100644 lib/byte-to-hex-table/50
 create mode 100644 lib/byte-to-hex-table/51
 create mode 100644 lib/byte-to-hex-table/52
 create mode 100644 lib/byte-to-hex-table/53
 create mode 100644 lib/byte-to-hex-table/54
 create mode 100644 lib/byte-to-hex-table/55
 create mode 100644 lib/byte-to-hex-table/56
 create mode 100644 lib/byte-to-hex-table/57
 create mode 100644 lib/byte-to-hex-table/58
 create mode 100644 lib/byte-to-hex-table/59
 create mode 100644 lib/byte-to-hex-table/5A
 create mode 100644 lib/byte-to-hex-table/5B
 create mode 100644 lib/byte-to-hex-table/5C
 create mode 100644 lib/byte-to-hex-table/5D
 create mode 100644 lib/byte-to-hex-table/5E
 create mode 100644 lib/byte-to-hex-table/5F
 create mode 100644 lib/byte-to-hex-table/60
 create mode 100644 lib/byte-to-hex-table/61
 create mode 100644 lib/byte-to-hex-table/62
 create mode 100644 lib/byte-to-hex-table/63
 create mode 100644 lib/byte-to-hex-table/64
 create mode 100644 lib/byte-to-hex-table/65
 create mode 100644 lib/byte-to-hex-table/66
 create mode 100644 lib/byte-to-hex-table/67
 create mode 100644 lib/byte-to-hex-table/68
 create mode 100644 lib/byte-to-hex-table/69
 create mode 100644 lib/byte-to-hex-table/6A
 create mode 100644 lib/byte-to-hex-table/6B
 create mode 100644 lib/byte-to-hex-table/6C
 create mode 100644 lib/byte-to-hex-table/6D
 create mode 100644 lib/byte-to-hex-table/6E
 create mode 100644 lib/byte-to-hex-table/6F
 create mode 100644 lib/byte-to-hex-table/70
 create mode 100644 lib/byte-to-hex-table/71
 create mode 100644 lib/byte-to-hex-table/72
 create mode 100644 lib/byte-to-hex-table/73
 create mode 100644 lib/byte-to-hex-table/74
 create mode 100644 lib/byte-to-hex-table/75
 create mode 100644 lib/byte-to-hex-table/76
 create mode 100644 lib/byte-to-hex-table/77
 create mode 100644 lib/byte-to-hex-table/78
 create mode 100644 lib/byte-to-hex-table/79
 create mode 100644 lib/byte-to-hex-table/7A
 create mode 100644 lib/byte-to-hex-table/7B
 create mode 100644 lib/byte-to-hex-table/7C
 create mode 100644 lib/byte-to-hex-table/7D
 create mode 100644 lib/byte-to-hex-table/7E
 create mode 100644 lib/byte-to-hex-table/7F
 create mode 100644 lib/byte-to-hex-table/80
 create mode 100644 lib/byte-to-hex-table/81
 create mode 100644 lib/byte-to-hex-table/82
 create mode 100644 lib/byte-to-hex-table/83
 create mode 100644 lib/byte-to-hex-table/84
 create mode 100644 lib/byte-to-hex-table/85
 create mode 100644 lib/byte-to-hex-table/86
 create mode 100644 lib/byte-to-hex-table/87
 create mode 100644 lib/byte-to-hex-table/88
 create mode 100644 lib/byte-to-hex-table/89
 create mode 100644 lib/byte-to-hex-table/8A
 create mode 100644 lib/byte-to-hex-table/8B
 create mode 100644 lib/byte-to-hex-table/8C
 create mode 100644 lib/byte-to-hex-table/8D
 create mode 100644 lib/byte-to-hex-table/8E
 create mode 100644 lib/byte-to-hex-table/8F
 create mode 100644 lib/byte-to-hex-table/90
 create mode 100644 lib/byte-to-hex-table/91
 create mode 100644 lib/byte-to-hex-table/92
 create mode 100644 lib/byte-to-hex-table/93
 create mode 100644 lib/byte-to-hex-table/94
 create mode 100644 lib/byte-to-hex-table/95
 create mode 100644 lib/byte-to-hex-table/96
 create mode 100644 lib/byte-to-hex-table/97
 create mode 100644 lib/byte-to-hex-table/98
 create mode 100644 lib/byte-to-hex-table/99
 create mode 100644 lib/byte-to-hex-table/9A
 create mode 100644 lib/byte-to-hex-table/9B
 create mode 100644 lib/byte-to-hex-table/9C
 create mode 100644 lib/byte-to-hex-table/9D
 create mode 100644 lib/byte-to-hex-table/9E
 create mode 100644 lib/byte-to-hex-table/9F
 create mode 100644 lib/byte-to-hex-table/A0
 create mode 100644 lib/byte-to-hex-table/A1
 create mode 100644 lib/byte-to-hex-table/A2
 create mode 100644 lib/byte-to-hex-table/A3
 create mode 100644 lib/byte-to-hex-table/A4
 create mode 100644 lib/byte-to-hex-table/A5
 create mode 100644 lib/byte-to-hex-table/A6
 create mode 100644 lib/byte-to-hex-table/A7
 create mode 100644 lib/byte-to-hex-table/A8
 create mode 100644 lib/byte-to-hex-table/A9
 create mode 100644 lib/byte-to-hex-table/AA
 create mode 100644 lib/byte-to-hex-table/AB
 create mode 100644 lib/byte-to-hex-table/AC
 create mode 100644 lib/byte-to-hex-table/AD
 create mode 100644 lib/byte-to-hex-table/AE
 create mode 100644 lib/byte-to-hex-table/AF
 create mode 100644 lib/byte-to-hex-table/B0
 create mode 100644 lib/byte-to-hex-table/B1
 create mode 100644 lib/byte-to-hex-table/B2
 create mode 100644 lib/byte-to-hex-table/B3
 create mode 100644 lib/byte-to-hex-table/B4
 create mode 100644 lib/byte-to-hex-table/B5
 create mode 100644 lib/byte-to-hex-table/B6
 create mode 100644 lib/byte-to-hex-table/B7
 create mode 100644 lib/byte-to-hex-table/B8
 create mode 100644 lib/byte-to-hex-table/B9
 create mode 100644 lib/byte-to-hex-table/BA
 create mode 100644 lib/byte-to-hex-table/BB
 create mode 100644 lib/byte-to-hex-table/BC
 create mode 100644 lib/byte-to-hex-table/BD
 create mode 100644 lib/byte-to-hex-table/BE
 create mode 100644 lib/byte-to-hex-table/BF
 create mode 100644 lib/byte-to-hex-table/C0
 create mode 100644 lib/byte-to-hex-table/C1
 create mode 100644 lib/byte-to-hex-table/C2
 create mode 100644 lib/byte-to-hex-table/C3
 create mode 100644 lib/byte-to-hex-table/C4
 create mode 100644 lib/byte-to-hex-table/C5
 create mode 100644 lib/byte-to-hex-table/C6
 create mode 100644 lib/byte-to-hex-table/C7
 create mode 100644 lib/byte-to-hex-table/C8
 create mode 100644 lib/byte-to-hex-table/C9
 create mode 100644 lib/byte-to-hex-table/CA
 create mode 100644 lib/byte-to-hex-table/CB
 create mode 100644 lib/byte-to-hex-table/CC
 create mode 100644 lib/byte-to-hex-table/CD
 create mode 100644 lib/byte-to-hex-table/CE
 create mode 100644 lib/byte-to-hex-table/CF
 create mode 100644 lib/byte-to-hex-table/D0
 create mode 100644 lib/byte-to-hex-table/D1
 create mode 100644 lib/byte-to-hex-table/D2
 create mode 100644 lib/byte-to-hex-table/D3
 create mode 100644 lib/byte-to-hex-table/D4
 create mode 100644 lib/byte-to-hex-table/D5
 create mode 100644 lib/byte-to-hex-table/D6
 create mode 100644 lib/byte-to-hex-table/D7
 create mode 100644 lib/byte-to-hex-table/D8
 create mode 100644 lib/byte-to-hex-table/D9
 create mode 100644 lib/byte-to-hex-table/DA
 create mode 100644 lib/byte-to-hex-table/DB
 create mode 100644 lib/byte-to-hex-table/DC
 create mode 100644 lib/byte-to-hex-table/DD
 create mode 100644 lib/byte-to-hex-table/DE
 create mode 100644 lib/byte-to-hex-table/DF
 create mode 100644 lib/byte-to-hex-table/E0
 create mode 100644 lib/byte-to-hex-table/E1
 create mode 100644 lib/byte-to-hex-table/E2
 create mode 100644 lib/byte-to-hex-table/E3
 create mode 100644 lib/byte-to-hex-table/E4
 create mode 100644 lib/byte-to-hex-table/E5
 create mode 100644 lib/byte-to-hex-table/E6
 create mode 100644 lib/byte-to-hex-table/E7
 create mode 100644 lib/byte-to-hex-table/E8
 create mode 100644 lib/byte-to-hex-table/E9
 create mode 100644 lib/byte-to-hex-table/EA
 create mode 100644 lib/byte-to-hex-table/EB
 create mode 100644 lib/byte-to-hex-table/EC
 create mode 100644 lib/byte-to-hex-table/ED
 create mode 100644 lib/byte-to-hex-table/EE
 create mode 100644 lib/byte-to-hex-table/EF
 create mode 100644 lib/byte-to-hex-table/F0
 create mode 100644 lib/byte-to-hex-table/F1
 create mode 100644 lib/byte-to-hex-table/F2
 create mode 100644 lib/byte-to-hex-table/F3
 create mode 100644 lib/byte-to-hex-table/F4
 create mode 100644 lib/byte-to-hex-table/F5
 create mode 100644 lib/byte-to-hex-table/F6
 create mode 100644 lib/byte-to-hex-table/F7
 create mode 100644 lib/byte-to-hex-table/F8
 create mode 100644 lib/byte-to-hex-table/F9
 create mode 100644 lib/byte-to-hex-table/FA
 create mode 100644 lib/byte-to-hex-table/FB
 create mode 100644 lib/byte-to-hex-table/FC
 create mode 100644 lib/byte-to-hex-table/FD
 create mode 100644 lib/byte-to-hex-table/FE
 create mode 100644 lib/byte-to-hex-table/FF
 create mode 100644 lib/byte-to-hex-table/default.nix
 create mode 100644 lib/tests/python/all-bytes-except-null.bin
 create mode 100644 lib/tests/python/default.nix
 create mode 100644 lib/tests/python/empty-file.bin

diff --git a/ci/default.nix b/ci/default.nix
index 73c05a3529f5..c5d17d801619 100644
--- a/ci/default.nix
+++ b/ci/default.nix
@@ -122,6 +122,14 @@ let
             "-disable-charset"
           ];
           includes = [ "*" ];
+          excludes = [
+            # These are binary files. Without this next exclude pattern, they
+            # would mistakenly be interpreted as text files, and
+            # editorconfig-checker would complain that it can‚Äôt detect the
+            # character encoding for some of them and that most of them don‚Äôt
+            # end with a newline.
+            "lib/byte-to-hex-table/??"
+          ];
           priority = 1;
         };
 
diff --git a/lib/README.md b/lib/README.md
index d7c757a15c8c..9c356222656e 100644
--- a/lib/README.md
+++ b/lib/README.md
@@ -23,10 +23,12 @@ Most files in this directory are definitions of sub-libraries, but there are a f
 - [`tests`](tests): Tests, see [Running tests](#running-tests)
   - [`release.nix`](tests/release.nix): A derivation aggregating all tests
   - [`misc.nix`](tests/misc.nix): Evaluation unit tests for most sub-libraries
+  - [`python`](tests/python): Tests that depend on a Python interpreter
   - `*.sh`: Bash scripts that run tests for specific sub-libraries
   - All other files in this directory exist to support the tests
 - [`systems`](systems): The `lib.systems` sub-library, structured into a directory instead of a file due to its complexity
 - [`path`](path): The `lib.path` sub-library, which includes tests as well as a document describing the design goals of `lib.path`
+- [`byte-to-hex-table`](byte-to-hex-table): Helper files for the implementation of `lib.strings.escapePythonBytes`
 - All other files in this directory are sub-libraries
 
 ### Module system
diff --git a/lib/byte-to-hex-table/.gitattributes b/lib/byte-to-hex-table/.gitattributes
new file mode 100644
index 000000000000..1b1149333b8c
--- /dev/null
+++ b/lib/byte-to-hex-table/.gitattributes
@@ -0,0 +1,5 @@
+# Git should never try to do any kind of line ending conversion on the 01‚ÄìFF
+# files that are in this directory. The 0A file should always contain only the
+# byte 0A (which is LF is ASCII). It should never contain the bytes 0D 0A
+# (which is CR LF in ASCII).
+?? -text
diff --git a/lib/byte-to-hex-table/01 b/lib/byte-to-hex-table/01
new file mode 100644
index 000000000000..6b2aaa764072
--- /dev/null
+++ b/lib/byte-to-hex-table/01
@@ -0,0 +1 @@
+
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/02 b/lib/byte-to-hex-table/02
new file mode 100644
index 000000000000..25cb955ba235
--- /dev/null
+++ b/lib/byte-to-hex-table/02
@@ -0,0 +1 @@
+
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/03 b/lib/byte-to-hex-table/03
new file mode 100644
index 000000000000..fc2b5693e00b
--- /dev/null
+++ b/lib/byte-to-hex-table/03
@@ -0,0 +1 @@
+
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/04 b/lib/byte-to-hex-table/04
new file mode 100644
index 000000000000..45a8ca02bfc8
--- /dev/null
+++ b/lib/byte-to-hex-table/04
@@ -0,0 +1 @@
+
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/05 b/lib/byte-to-hex-table/05
new file mode 100644
index 000000000000..b0b2b1c8ddb2
--- /dev/null
+++ b/lib/byte-to-hex-table/05
@@ -0,0 +1 @@
+
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/06 b/lib/byte-to-hex-table/06
new file mode 100644
index 000000000000..f8fa5a235408
--- /dev/null
+++ b/lib/byte-to-hex-table/06
@@ -0,0 +1 @@
+
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/07 b/lib/byte-to-hex-table/07
new file mode 100644
index 000000000000..303e398c82e8
--- /dev/null
+++ b/lib/byte-to-hex-table/07
@@ -0,0 +1 @@
+
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/08 b/lib/byte-to-hex-table/08
new file mode 100644
index 000000000000..5a77f05831a3
--- /dev/null
+++ b/lib/byte-to-hex-table/08
@@ -0,0 +1 @@
+
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/09 b/lib/byte-to-hex-table/09
new file mode 100644
index 000000000000..501a6bbaf1e2
--- /dev/null
+++ b/lib/byte-to-hex-table/09
@@ -0,0 +1 @@
+	
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/0A b/lib/byte-to-hex-table/0A
new file mode 100644
index 000000000000..8b137891791f
--- /dev/null
+++ b/lib/byte-to-hex-table/0A
@@ -0,0 +1 @@
+
diff --git a/lib/byte-to-hex-table/0B b/lib/byte-to-hex-table/0B
new file mode 100644
index 000000000000..2725bca0006d
--- /dev/null
+++ b/lib/byte-to-hex-table/0B
@@ -0,0 +1 @@
+
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/0C b/lib/byte-to-hex-table/0C
new file mode 100644
index 000000000000..8214d0ee0799
--- /dev/null
+++ b/lib/byte-to-hex-table/0C
@@ -0,0 +1 @@
+
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/0D b/lib/byte-to-hex-table/0D
new file mode 100644
index 000000000000..67c329761145
--- /dev/null
+++ b/lib/byte-to-hex-table/0D
@@ -0,0 +1 @@
+
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/0E b/lib/byte-to-hex-table/0E
new file mode 100644
index 000000000000..9280c0d31d5a
--- /dev/null
+++ b/lib/byte-to-hex-table/0E
@@ -0,0 +1 @@
+
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/0F b/lib/byte-to-hex-table/0F
new file mode 100644
index 000000000000..c30d0581bfa3
--- /dev/null
+++ b/lib/byte-to-hex-table/0F
@@ -0,0 +1 @@
+
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/10 b/lib/byte-to-hex-table/10
new file mode 100644
index 000000000000..31f442a2f86c
--- /dev/null
+++ b/lib/byte-to-hex-table/10
@@ -0,0 +1 @@
+
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/11 b/lib/byte-to-hex-table/11
new file mode 100644
index 000000000000..3f1695f16139
--- /dev/null
+++ b/lib/byte-to-hex-table/11
@@ -0,0 +1 @@
+
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/12 b/lib/byte-to-hex-table/12
new file mode 100644
index 000000000000..a4ceb359eba9
--- /dev/null
+++ b/lib/byte-to-hex-table/12
@@ -0,0 +1 @@
+
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/13 b/lib/byte-to-hex-table/13
new file mode 100644
index 000000000000..54a81dcac6cf
--- /dev/null
+++ b/lib/byte-to-hex-table/13
@@ -0,0 +1 @@
+
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/14 b/lib/byte-to-hex-table/14
new file mode 100644
index 000000000000..2a2a526d8c3f
--- /dev/null
+++ b/lib/byte-to-hex-table/14
@@ -0,0 +1 @@
+
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/15 b/lib/byte-to-hex-table/15
new file mode 100644
index 000000000000..46df076df476
--- /dev/null
+++ b/lib/byte-to-hex-table/15
@@ -0,0 +1 @@
+
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/16 b/lib/byte-to-hex-table/16
new file mode 100644
index 000000000000..127620c78a33
--- /dev/null
+++ b/lib/byte-to-hex-table/16
@@ -0,0 +1 @@
+
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/17 b/lib/byte-to-hex-table/17
new file mode 100644
index 000000000000..c96ab3cc70e7
--- /dev/null
+++ b/lib/byte-to-hex-table/17
@@ -0,0 +1 @@
+
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/18 b/lib/byte-to-hex-table/18
new file mode 100644
index 000000000000..52e60b4495af
--- /dev/null
+++ b/lib/byte-to-hex-table/18
@@ -0,0 +1 @@
+
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/19 b/lib/byte-to-hex-table/19
new file mode 100644
index 000000000000..1de00ecd4fc9
--- /dev/null
+++ b/lib/byte-to-hex-table/19
@@ -0,0 +1 @@
+
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/1A b/lib/byte-to-hex-table/1A
new file mode 100644
index 000000000000..152f9ed5aa2d
--- /dev/null
+++ b/lib/byte-to-hex-table/1A
@@ -0,0 +1 @@
+
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/1B b/lib/byte-to-hex-table/1B
new file mode 100644
index 000000000000..7b71c6e67973
--- /dev/null
+++ b/lib/byte-to-hex-table/1B
@@ -0,0 +1 @@
+
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/1C b/lib/byte-to-hex-table/1C
new file mode 100644
index 000000000000..5d33882543d5
--- /dev/null
+++ b/lib/byte-to-hex-table/1C
@@ -0,0 +1 @@
+
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/1D b/lib/byte-to-hex-table/1D
new file mode 100644
index 000000000000..147efaa6d93d
--- /dev/null
+++ b/lib/byte-to-hex-table/1D
@@ -0,0 +1 @@
+
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/1E b/lib/byte-to-hex-table/1E
new file mode 100644
index 000000000000..c2fb4f3370c4
--- /dev/null
+++ b/lib/byte-to-hex-table/1E
@@ -0,0 +1 @@
+
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/1F b/lib/byte-to-hex-table/1F
new file mode 100644
index 000000000000..1d7994978895
--- /dev/null
+++ b/lib/byte-to-hex-table/1F
@@ -0,0 +1 @@
+
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/20 b/lib/byte-to-hex-table/20
new file mode 100644
index 000000000000..0519ecba6ea9
--- /dev/null
+++ b/lib/byte-to-hex-table/20
@@ -0,0 +1 @@
+ 
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/21 b/lib/byte-to-hex-table/21
new file mode 100644
index 000000000000..74e0f12e3246
--- /dev/null
+++ b/lib/byte-to-hex-table/21
@@ -0,0 +1 @@
+!
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/22 b/lib/byte-to-hex-table/22
new file mode 100644
index 000000000000..9d68933c44f1
--- /dev/null
+++ b/lib/byte-to-hex-table/22
@@ -0,0 +1 @@
+"
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/23 b/lib/byte-to-hex-table/23
new file mode 100644
index 000000000000..4287ca861797
--- /dev/null
+++ b/lib/byte-to-hex-table/23
@@ -0,0 +1 @@
+#
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/24 b/lib/byte-to-hex-table/24
new file mode 100644
index 000000000000..6f4f765ed699
--- /dev/null
+++ b/lib/byte-to-hex-table/24
@@ -0,0 +1 @@
+$
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/25 b/lib/byte-to-hex-table/25
new file mode 100644
index 000000000000..02691e3522cd
--- /dev/null
+++ b/lib/byte-to-hex-table/25
@@ -0,0 +1 @@
+%
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/26 b/lib/byte-to-hex-table/26
new file mode 100644
index 000000000000..00b15c0a321a
--- /dev/null
+++ b/lib/byte-to-hex-table/26
@@ -0,0 +1 @@
+&
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/27 b/lib/byte-to-hex-table/27
new file mode 100644
index 000000000000..ad2823b48f78
--- /dev/null
+++ b/lib/byte-to-hex-table/27
@@ -0,0 +1 @@
+'
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/28 b/lib/byte-to-hex-table/28
new file mode 100644
index 000000000000..f46d387bf94c
--- /dev/null
+++ b/lib/byte-to-hex-table/28
@@ -0,0 +1 @@
+(
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/29 b/lib/byte-to-hex-table/29
new file mode 100644
index 000000000000..e8a0f87653d8
--- /dev/null
+++ b/lib/byte-to-hex-table/29
@@ -0,0 +1 @@
+)
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/2A b/lib/byte-to-hex-table/2A
new file mode 100644
index 000000000000..f59ec20aabf5
--- /dev/null
+++ b/lib/byte-to-hex-table/2A
@@ -0,0 +1 @@
+*
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/2B b/lib/byte-to-hex-table/2B
new file mode 100644
index 000000000000..9b26e9b102ab
--- /dev/null
+++ b/lib/byte-to-hex-table/2B
@@ -0,0 +1 @@
++
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/2C b/lib/byte-to-hex-table/2C
new file mode 100644
index 000000000000..41622b472098
--- /dev/null
+++ b/lib/byte-to-hex-table/2C
@@ -0,0 +1 @@
+,
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/2D b/lib/byte-to-hex-table/2D
new file mode 100644
index 000000000000..3cf20d57b0b8
--- /dev/null
+++ b/lib/byte-to-hex-table/2D
@@ -0,0 +1 @@
+-
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/2E b/lib/byte-to-hex-table/2E
new file mode 100644
index 000000000000..945c9b46d684
--- /dev/null
+++ b/lib/byte-to-hex-table/2E
@@ -0,0 +1 @@
+.
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/2F b/lib/byte-to-hex-table/2F
new file mode 100644
index 000000000000..35ec3b9d7586
--- /dev/null
+++ b/lib/byte-to-hex-table/2F
@@ -0,0 +1 @@
+/
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/30 b/lib/byte-to-hex-table/30
new file mode 100644
index 000000000000..c227083464fb
--- /dev/null
+++ b/lib/byte-to-hex-table/30
@@ -0,0 +1 @@
+0
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/31 b/lib/byte-to-hex-table/31
new file mode 100644
index 000000000000..56a6051ca2b0
--- /dev/null
+++ b/lib/byte-to-hex-table/31
@@ -0,0 +1 @@
+1
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/32 b/lib/byte-to-hex-table/32
new file mode 100644
index 000000000000..d8263ee98605
--- /dev/null
+++ b/lib/byte-to-hex-table/32
@@ -0,0 +1 @@
+2
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/33 b/lib/byte-to-hex-table/33
new file mode 100644
index 000000000000..e440e5c84258
--- /dev/null
+++ b/lib/byte-to-hex-table/33
@@ -0,0 +1 @@
+3
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/34 b/lib/byte-to-hex-table/34
new file mode 100644
index 000000000000..bf0d87ab1b2b
--- /dev/null
+++ b/lib/byte-to-hex-table/34
@@ -0,0 +1 @@
+4
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/35 b/lib/byte-to-hex-table/35
new file mode 100644
index 000000000000..7813681f5b41
--- /dev/null
+++ b/lib/byte-to-hex-table/35
@@ -0,0 +1 @@
+5
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/36 b/lib/byte-to-hex-table/36
new file mode 100644
index 000000000000..62f9457511f8
--- /dev/null
+++ b/lib/byte-to-hex-table/36
@@ -0,0 +1 @@
+6
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/37 b/lib/byte-to-hex-table/37
new file mode 100644
index 000000000000..c7930257dfef
--- /dev/null
+++ b/lib/byte-to-hex-table/37
@@ -0,0 +1 @@
+7
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/38 b/lib/byte-to-hex-table/38
new file mode 100644
index 000000000000..301160a93062
--- /dev/null
+++ b/lib/byte-to-hex-table/38
@@ -0,0 +1 @@
+8
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/39 b/lib/byte-to-hex-table/39
new file mode 100644
index 000000000000..f11c82a4cb6c
--- /dev/null
+++ b/lib/byte-to-hex-table/39
@@ -0,0 +1 @@
+9
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/3A b/lib/byte-to-hex-table/3A
new file mode 100644
index 000000000000..22ded55aa2c1
--- /dev/null
+++ b/lib/byte-to-hex-table/3A
@@ -0,0 +1 @@
+:
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/3B b/lib/byte-to-hex-table/3B
new file mode 100644
index 000000000000..1c8a0e797620
--- /dev/null
+++ b/lib/byte-to-hex-table/3B
@@ -0,0 +1 @@
+;
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/3C b/lib/byte-to-hex-table/3C
new file mode 100644
index 000000000000..c5fa78456dbd
--- /dev/null
+++ b/lib/byte-to-hex-table/3C
@@ -0,0 +1 @@
+<
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/3D b/lib/byte-to-hex-table/3D
new file mode 100644
index 000000000000..851c75cc5e74
--- /dev/null
+++ b/lib/byte-to-hex-table/3D
@@ -0,0 +1 @@
+=
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/3E b/lib/byte-to-hex-table/3E
new file mode 100644
index 000000000000..0817502b11d3
--- /dev/null
+++ b/lib/byte-to-hex-table/3E
@@ -0,0 +1 @@
+>
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/3F b/lib/byte-to-hex-table/3F
new file mode 100644
index 000000000000..0d758c9c7bc0
--- /dev/null
+++ b/lib/byte-to-hex-table/3F
@@ -0,0 +1 @@
+?
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/40 b/lib/byte-to-hex-table/40
new file mode 100644
index 000000000000..b516b2c489f1
--- /dev/null
+++ b/lib/byte-to-hex-table/40
@@ -0,0 +1 @@
+@
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/41 b/lib/byte-to-hex-table/41
new file mode 100644
index 000000000000..8c7e5a667f1b
--- /dev/null
+++ b/lib/byte-to-hex-table/41
@@ -0,0 +1 @@
+A
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/42 b/lib/byte-to-hex-table/42
new file mode 100644
index 000000000000..7371f47a6f8b
--- /dev/null
+++ b/lib/byte-to-hex-table/42
@@ -0,0 +1 @@
+B
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/43 b/lib/byte-to-hex-table/43
new file mode 100644
index 000000000000..96d80cd6c4e7
--- /dev/null
+++ b/lib/byte-to-hex-table/43
@@ -0,0 +1 @@
+C
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/44 b/lib/byte-to-hex-table/44
new file mode 100644
index 000000000000..02358d235865
--- /dev/null
+++ b/lib/byte-to-hex-table/44
@@ -0,0 +1 @@
+D
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/45 b/lib/byte-to-hex-table/45
new file mode 100644
index 000000000000..9fb75b8d4f4c
--- /dev/null
+++ b/lib/byte-to-hex-table/45
@@ -0,0 +1 @@
+E
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/46 b/lib/byte-to-hex-table/46
new file mode 100644
index 000000000000..c137216fe167
--- /dev/null
+++ b/lib/byte-to-hex-table/46
@@ -0,0 +1 @@
+F
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/47 b/lib/byte-to-hex-table/47
new file mode 100644
index 000000000000..4fc3fe1ce587
--- /dev/null
+++ b/lib/byte-to-hex-table/47
@@ -0,0 +1 @@
+G
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/48 b/lib/byte-to-hex-table/48
new file mode 100644
index 000000000000..8ac2eb508956
--- /dev/null
+++ b/lib/byte-to-hex-table/48
@@ -0,0 +1 @@
+H
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/49 b/lib/byte-to-hex-table/49
new file mode 100644
index 000000000000..b4158c40d296
--- /dev/null
+++ b/lib/byte-to-hex-table/49
@@ -0,0 +1 @@
+I
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/4A b/lib/byte-to-hex-table/4A
new file mode 100644
index 000000000000..22aac29bb31b
--- /dev/null
+++ b/lib/byte-to-hex-table/4A
@@ -0,0 +1 @@
+J
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/4B b/lib/byte-to-hex-table/4B
new file mode 100644
index 000000000000..449e49efc2a6
--- /dev/null
+++ b/lib/byte-to-hex-table/4B
@@ -0,0 +1 @@
+K
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/4C b/lib/byte-to-hex-table/4C
new file mode 100644
index 000000000000..083b700b2324
--- /dev/null
+++ b/lib/byte-to-hex-table/4C
@@ -0,0 +1 @@
+L
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/4D b/lib/byte-to-hex-table/4D
new file mode 100644
index 000000000000..ef6bce1d1d15
--- /dev/null
+++ b/lib/byte-to-hex-table/4D
@@ -0,0 +1 @@
+M
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/4E b/lib/byte-to-hex-table/4E
new file mode 100644
index 000000000000..2f94675b7cc5
--- /dev/null
+++ b/lib/byte-to-hex-table/4E
@@ -0,0 +1 @@
+N
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/4F b/lib/byte-to-hex-table/4F
new file mode 100644
index 000000000000..60a89ed23544
--- /dev/null
+++ b/lib/byte-to-hex-table/4F
@@ -0,0 +1 @@
+O
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/50 b/lib/byte-to-hex-table/50
new file mode 100644
index 000000000000..675f43ab433f
--- /dev/null
+++ b/lib/byte-to-hex-table/50
@@ -0,0 +1 @@
+P
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/51 b/lib/byte-to-hex-table/51
new file mode 100644
index 000000000000..866ad4749eb5
--- /dev/null
+++ b/lib/byte-to-hex-table/51
@@ -0,0 +1 @@
+Q
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/52 b/lib/byte-to-hex-table/52
new file mode 100644
index 000000000000..ac044e5e4649
--- /dev/null
+++ b/lib/byte-to-hex-table/52
@@ -0,0 +1 @@
+R
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/53 b/lib/byte-to-hex-table/53
new file mode 100644
index 000000000000..1db515f9a160
--- /dev/null
+++ b/lib/byte-to-hex-table/53
@@ -0,0 +1 @@
+S
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/54 b/lib/byte-to-hex-table/54
new file mode 100644
index 000000000000..96583aabf5a1
--- /dev/null
+++ b/lib/byte-to-hex-table/54
@@ -0,0 +1 @@
+T
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/55 b/lib/byte-to-hex-table/55
new file mode 100644
index 000000000000..4f0734cbe3ae
--- /dev/null
+++ b/lib/byte-to-hex-table/55
@@ -0,0 +1 @@
+U
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/56 b/lib/byte-to-hex-table/56
new file mode 100644
index 000000000000..d426ba8a32b9
--- /dev/null
+++ b/lib/byte-to-hex-table/56
@@ -0,0 +1 @@
+V
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/57 b/lib/byte-to-hex-table/57
new file mode 100644
index 000000000000..05fdf94240dd
--- /dev/null
+++ b/lib/byte-to-hex-table/57
@@ -0,0 +1 @@
+W
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/58 b/lib/byte-to-hex-table/58
new file mode 100644
index 000000000000..500c0709ca24
--- /dev/null
+++ b/lib/byte-to-hex-table/58
@@ -0,0 +1 @@
+X
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/59 b/lib/byte-to-hex-table/59
new file mode 100644
index 000000000000..24de910c13bb
--- /dev/null
+++ b/lib/byte-to-hex-table/59
@@ -0,0 +1 @@
+Y
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/5A b/lib/byte-to-hex-table/5A
new file mode 100644
index 000000000000..0f137124110a
--- /dev/null
+++ b/lib/byte-to-hex-table/5A
@@ -0,0 +1 @@
+Z
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/5B b/lib/byte-to-hex-table/5B
new file mode 100644
index 000000000000..8e2f0bef135b
--- /dev/null
+++ b/lib/byte-to-hex-table/5B
@@ -0,0 +1 @@
+[
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/5C b/lib/byte-to-hex-table/5C
new file mode 100644
index 000000000000..b7d5379f9e3b
--- /dev/null
+++ b/lib/byte-to-hex-table/5C
@@ -0,0 +1 @@
+\
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/5D b/lib/byte-to-hex-table/5D
new file mode 100644
index 000000000000..54caf60b1367
--- /dev/null
+++ b/lib/byte-to-hex-table/5D
@@ -0,0 +1 @@
+]
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/5E b/lib/byte-to-hex-table/5E
new file mode 100644
index 000000000000..e0aa8a9ce724
--- /dev/null
+++ b/lib/byte-to-hex-table/5E
@@ -0,0 +1 @@
+^
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/5F b/lib/byte-to-hex-table/5F
new file mode 100644
index 000000000000..c9cdc63b0701
--- /dev/null
+++ b/lib/byte-to-hex-table/5F
@@ -0,0 +1 @@
+_
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/60 b/lib/byte-to-hex-table/60
new file mode 100644
index 000000000000..64845fb7679e
--- /dev/null
+++ b/lib/byte-to-hex-table/60
@@ -0,0 +1 @@
+`
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/61 b/lib/byte-to-hex-table/61
new file mode 100644
index 000000000000..2e65efe2a145
--- /dev/null
+++ b/lib/byte-to-hex-table/61
@@ -0,0 +1 @@
+a
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/62 b/lib/byte-to-hex-table/62
new file mode 100644
index 000000000000..63d8dbd40c23
--- /dev/null
+++ b/lib/byte-to-hex-table/62
@@ -0,0 +1 @@
+b
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/63 b/lib/byte-to-hex-table/63
new file mode 100644
index 000000000000..3410062ba67c
--- /dev/null
+++ b/lib/byte-to-hex-table/63
@@ -0,0 +1 @@
+c
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/64 b/lib/byte-to-hex-table/64
new file mode 100644
index 000000000000..c59d9b6344f1
--- /dev/null
+++ b/lib/byte-to-hex-table/64
@@ -0,0 +1 @@
+d
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/65 b/lib/byte-to-hex-table/65
new file mode 100644
index 000000000000..9cbe6ea56f22
--- /dev/null
+++ b/lib/byte-to-hex-table/65
@@ -0,0 +1 @@
+e
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/66 b/lib/byte-to-hex-table/66
new file mode 100644
index 000000000000..4d1ae35ba2c8
--- /dev/null
+++ b/lib/byte-to-hex-table/66
@@ -0,0 +1 @@
+f
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/67 b/lib/byte-to-hex-table/67
new file mode 100644
index 000000000000..7937c68fbcf7
--- /dev/null
+++ b/lib/byte-to-hex-table/67
@@ -0,0 +1 @@
+g
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/68 b/lib/byte-to-hex-table/68
new file mode 100644
index 000000000000..be54354a9433
--- /dev/null
+++ b/lib/byte-to-hex-table/68
@@ -0,0 +1 @@
+h
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/69 b/lib/byte-to-hex-table/69
new file mode 100644
index 000000000000..597a6db294cb
--- /dev/null
+++ b/lib/byte-to-hex-table/69
@@ -0,0 +1 @@
+i
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/6A b/lib/byte-to-hex-table/6A
new file mode 100644
index 000000000000..0fe2fa50e8e7
--- /dev/null
+++ b/lib/byte-to-hex-table/6A
@@ -0,0 +1 @@
+j
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/6B b/lib/byte-to-hex-table/6B
new file mode 100644
index 000000000000..23fa7d31a729
--- /dev/null
+++ b/lib/byte-to-hex-table/6B
@@ -0,0 +1 @@
+k
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/6C b/lib/byte-to-hex-table/6C
new file mode 100644
index 000000000000..baf72b1da3ee
--- /dev/null
+++ b/lib/byte-to-hex-table/6C
@@ -0,0 +1 @@
+l
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/6D b/lib/byte-to-hex-table/6D
new file mode 100644
index 000000000000..08b9811c98f0
--- /dev/null
+++ b/lib/byte-to-hex-table/6D
@@ -0,0 +1 @@
+m
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/6E b/lib/byte-to-hex-table/6E
new file mode 100644
index 000000000000..ef073cc45ccc
--- /dev/null
+++ b/lib/byte-to-hex-table/6E
@@ -0,0 +1 @@
+n
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/6F b/lib/byte-to-hex-table/6F
new file mode 100644
index 000000000000..883ad6e8ef9a
--- /dev/null
+++ b/lib/byte-to-hex-table/6F
@@ -0,0 +1 @@
+o
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/70 b/lib/byte-to-hex-table/70
new file mode 100644
index 000000000000..4f6c4ee9d928
--- /dev/null
+++ b/lib/byte-to-hex-table/70
@@ -0,0 +1 @@
+p
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/71 b/lib/byte-to-hex-table/71
new file mode 100644
index 000000000000..ea0c8a85cb72
--- /dev/null
+++ b/lib/byte-to-hex-table/71
@@ -0,0 +1 @@
+q
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/72 b/lib/byte-to-hex-table/72
new file mode 100644
index 000000000000..1d2f01491f78
--- /dev/null
+++ b/lib/byte-to-hex-table/72
@@ -0,0 +1 @@
+r
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/73 b/lib/byte-to-hex-table/73
new file mode 100644
index 000000000000..2f259b79aa7e
--- /dev/null
+++ b/lib/byte-to-hex-table/73
@@ -0,0 +1 @@
+s
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/74 b/lib/byte-to-hex-table/74
new file mode 100644
index 000000000000..32f64f4d8367
--- /dev/null
+++ b/lib/byte-to-hex-table/74
@@ -0,0 +1 @@
+t
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/75 b/lib/byte-to-hex-table/75
new file mode 100644
index 000000000000..f3c6c3c68af4
--- /dev/null
+++ b/lib/byte-to-hex-table/75
@@ -0,0 +1 @@
+u
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/76 b/lib/byte-to-hex-table/76
new file mode 100644
index 000000000000..bb79ec2de591
--- /dev/null
+++ b/lib/byte-to-hex-table/76
@@ -0,0 +1 @@
+v
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/77 b/lib/byte-to-hex-table/77
new file mode 100644
index 000000000000..6bf0c97a7f84
--- /dev/null
+++ b/lib/byte-to-hex-table/77
@@ -0,0 +1 @@
+w
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/78 b/lib/byte-to-hex-table/78
new file mode 100644
index 000000000000..c1b0730e0133
--- /dev/null
+++ b/lib/byte-to-hex-table/78
@@ -0,0 +1 @@
+x
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/79 b/lib/byte-to-hex-table/79
new file mode 100644
index 000000000000..e25f1814e515
--- /dev/null
+++ b/lib/byte-to-hex-table/79
@@ -0,0 +1 @@
+y
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/7A b/lib/byte-to-hex-table/7A
new file mode 100644
index 000000000000..fa7af8bf5fdd
--- /dev/null
+++ b/lib/byte-to-hex-table/7A
@@ -0,0 +1 @@
+z
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/7B b/lib/byte-to-hex-table/7B
new file mode 100644
index 000000000000..81750b96f9d8
--- /dev/null
+++ b/lib/byte-to-hex-table/7B
@@ -0,0 +1 @@
+{
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/7C b/lib/byte-to-hex-table/7C
new file mode 100644
index 000000000000..a3871d450825
--- /dev/null
+++ b/lib/byte-to-hex-table/7C
@@ -0,0 +1 @@
+|
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/7D b/lib/byte-to-hex-table/7D
new file mode 100644
index 000000000000..ff30235f076b
--- /dev/null
+++ b/lib/byte-to-hex-table/7D
@@ -0,0 +1 @@
+}
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/7E b/lib/byte-to-hex-table/7E
new file mode 100644
index 000000000000..4977bc62c0e5
--- /dev/null
+++ b/lib/byte-to-hex-table/7E
@@ -0,0 +1 @@
+~
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/7F b/lib/byte-to-hex-table/7F
new file mode 100644
index 000000000000..16e0e90df089
--- /dev/null
+++ b/lib/byte-to-hex-table/7F
@@ -0,0 +1 @@
+
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/80 b/lib/byte-to-hex-table/80
new file mode 100644
index 000000000000..5416677bc7da
--- /dev/null
+++ b/lib/byte-to-hex-table/80
@@ -0,0 +1 @@
+Ä
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/81 b/lib/byte-to-hex-table/81
new file mode 100644
index 000000000000..e7a5832a4361
--- /dev/null
+++ b/lib/byte-to-hex-table/81
@@ -0,0 +1 @@
+Å
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/82 b/lib/byte-to-hex-table/82
new file mode 100644
index 000000000000..013d565bb405
--- /dev/null
+++ b/lib/byte-to-hex-table/82
@@ -0,0 +1 @@
+Ç
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/83 b/lib/byte-to-hex-table/83
new file mode 100644
index 000000000000..f327b9acc7ff
--- /dev/null
+++ b/lib/byte-to-hex-table/83
@@ -0,0 +1 @@
+É
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/84 b/lib/byte-to-hex-table/84
new file mode 100644
index 000000000000..8f7462996850
--- /dev/null
+++ b/lib/byte-to-hex-table/84
@@ -0,0 +1 @@
+Ñ
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/85 b/lib/byte-to-hex-table/85
new file mode 100644
index 000000000000..3ea63c2ccdc4
--- /dev/null
+++ b/lib/byte-to-hex-table/85
@@ -0,0 +1 @@
+Ö
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/86 b/lib/byte-to-hex-table/86
new file mode 100644
index 000000000000..caad53371783
--- /dev/null
+++ b/lib/byte-to-hex-table/86
@@ -0,0 +1 @@
+Ü
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/87 b/lib/byte-to-hex-table/87
new file mode 100644
index 000000000000..e515dc1cf237
--- /dev/null
+++ b/lib/byte-to-hex-table/87
@@ -0,0 +1 @@
+á
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/88 b/lib/byte-to-hex-table/88
new file mode 100644
index 000000000000..ae9780bc629e
--- /dev/null
+++ b/lib/byte-to-hex-table/88
@@ -0,0 +1 @@
+à
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/89 b/lib/byte-to-hex-table/89
new file mode 100644
index 000000000000..84f8fe2f54c9
--- /dev/null
+++ b/lib/byte-to-hex-table/89
@@ -0,0 +1 @@
+â
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/8A b/lib/byte-to-hex-table/8A
new file mode 100644
index 000000000000..c32b65a02039
--- /dev/null
+++ b/lib/byte-to-hex-table/8A
@@ -0,0 +1 @@
+ä
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/8B b/lib/byte-to-hex-table/8B
new file mode 100644
index 000000000000..f4c82dc4e83c
--- /dev/null
+++ b/lib/byte-to-hex-table/8B
@@ -0,0 +1 @@
+ã
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/8C b/lib/byte-to-hex-table/8C
new file mode 100644
index 000000000000..d6c11f4cd0a1
--- /dev/null
+++ b/lib/byte-to-hex-table/8C
@@ -0,0 +1 @@
+å
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/8D b/lib/byte-to-hex-table/8D
new file mode 100644
index 000000000000..1bd8bf605731
--- /dev/null
+++ b/lib/byte-to-hex-table/8D
@@ -0,0 +1 @@
+ç
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/8E b/lib/byte-to-hex-table/8E
new file mode 100644
index 000000000000..b15531f5dd7f
--- /dev/null
+++ b/lib/byte-to-hex-table/8E
@@ -0,0 +1 @@
+é
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/8F b/lib/byte-to-hex-table/8F
new file mode 100644
index 000000000000..8cbf1afc66d0
--- /dev/null
+++ b/lib/byte-to-hex-table/8F
@@ -0,0 +1 @@
+è
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/90 b/lib/byte-to-hex-table/90
new file mode 100644
index 000000000000..9e99dd5ec98f
--- /dev/null
+++ b/lib/byte-to-hex-table/90
@@ -0,0 +1 @@
+ê
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/91 b/lib/byte-to-hex-table/91
new file mode 100644
index 000000000000..aa91d5c03e20
--- /dev/null
+++ b/lib/byte-to-hex-table/91
@@ -0,0 +1 @@
+ë
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/92 b/lib/byte-to-hex-table/92
new file mode 100644
index 000000000000..3818ded670e4
--- /dev/null
+++ b/lib/byte-to-hex-table/92
@@ -0,0 +1 @@
+í
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/93 b/lib/byte-to-hex-table/93
new file mode 100644
index 000000000000..2882b1818ef4
--- /dev/null
+++ b/lib/byte-to-hex-table/93
@@ -0,0 +1 @@
+ì
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/94 b/lib/byte-to-hex-table/94
new file mode 100644
index 000000000000..16e45d390712
--- /dev/null
+++ b/lib/byte-to-hex-table/94
@@ -0,0 +1 @@
+î
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/95 b/lib/byte-to-hex-table/95
new file mode 100644
index 000000000000..45c30f49c0da
--- /dev/null
+++ b/lib/byte-to-hex-table/95
@@ -0,0 +1 @@
+ï
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/96 b/lib/byte-to-hex-table/96
new file mode 100644
index 000000000000..a8e73b1b7c22
--- /dev/null
+++ b/lib/byte-to-hex-table/96
@@ -0,0 +1 @@
+ñ
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/97 b/lib/byte-to-hex-table/97
new file mode 100644
index 000000000000..52d0524746f7
--- /dev/null
+++ b/lib/byte-to-hex-table/97
@@ -0,0 +1 @@
+ó
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/98 b/lib/byte-to-hex-table/98
new file mode 100644
index 000000000000..df3d21358f56
--- /dev/null
+++ b/lib/byte-to-hex-table/98
@@ -0,0 +1 @@
+ò
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/99 b/lib/byte-to-hex-table/99
new file mode 100644
index 000000000000..b59c5945f9f6
--- /dev/null
+++ b/lib/byte-to-hex-table/99
@@ -0,0 +1 @@
+ô
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/9A b/lib/byte-to-hex-table/9A
new file mode 100644
index 000000000000..1578e7b311ac
--- /dev/null
+++ b/lib/byte-to-hex-table/9A
@@ -0,0 +1 @@
+ö
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/9B b/lib/byte-to-hex-table/9B
new file mode 100644
index 000000000000..d133603777a8
--- /dev/null
+++ b/lib/byte-to-hex-table/9B
@@ -0,0 +1 @@
+õ
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/9C b/lib/byte-to-hex-table/9C
new file mode 100644
index 000000000000..0015308348bf
--- /dev/null
+++ b/lib/byte-to-hex-table/9C
@@ -0,0 +1 @@
+ú
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/9D b/lib/byte-to-hex-table/9D
new file mode 100644
index 000000000000..fe1990c57a84
--- /dev/null
+++ b/lib/byte-to-hex-table/9D
@@ -0,0 +1 @@
+ù
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/9E b/lib/byte-to-hex-table/9E
new file mode 100644
index 000000000000..ff7dbb100623
--- /dev/null
+++ b/lib/byte-to-hex-table/9E
@@ -0,0 +1 @@
+û
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/9F b/lib/byte-to-hex-table/9F
new file mode 100644
index 000000000000..b1d81e79354c
--- /dev/null
+++ b/lib/byte-to-hex-table/9F
@@ -0,0 +1 @@
+ü
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/A0 b/lib/byte-to-hex-table/A0
new file mode 100644
index 000000000000..eea1bf0c31f3
--- /dev/null
+++ b/lib/byte-to-hex-table/A0
@@ -0,0 +1 @@
+†
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/A1 b/lib/byte-to-hex-table/A1
new file mode 100644
index 000000000000..57814dd0025f
--- /dev/null
+++ b/lib/byte-to-hex-table/A1
@@ -0,0 +1 @@
+°
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/A2 b/lib/byte-to-hex-table/A2
new file mode 100644
index 000000000000..a2344cdfa5b8
--- /dev/null
+++ b/lib/byte-to-hex-table/A2
@@ -0,0 +1 @@
+¢
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/A3 b/lib/byte-to-hex-table/A3
new file mode 100644
index 000000000000..c471733217fd
--- /dev/null
+++ b/lib/byte-to-hex-table/A3
@@ -0,0 +1 @@
+£
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/A4 b/lib/byte-to-hex-table/A4
new file mode 100644
index 000000000000..a5a349891590
--- /dev/null
+++ b/lib/byte-to-hex-table/A4
@@ -0,0 +1 @@
+§
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/A5 b/lib/byte-to-hex-table/A5
new file mode 100644
index 000000000000..dd67376917e5
--- /dev/null
+++ b/lib/byte-to-hex-table/A5
@@ -0,0 +1 @@
+•
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/A6 b/lib/byte-to-hex-table/A6
new file mode 100644
index 000000000000..384f448f22e6
--- /dev/null
+++ b/lib/byte-to-hex-table/A6
@@ -0,0 +1 @@
+¶
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/A7 b/lib/byte-to-hex-table/A7
new file mode 100644
index 000000000000..59cd9bddc043
--- /dev/null
+++ b/lib/byte-to-hex-table/A7
@@ -0,0 +1 @@
+ß
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/A8 b/lib/byte-to-hex-table/A8
new file mode 100644
index 000000000000..e49435269d33
--- /dev/null
+++ b/lib/byte-to-hex-table/A8
@@ -0,0 +1 @@
+®
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/A9 b/lib/byte-to-hex-table/A9
new file mode 100644
index 000000000000..8b43ca9ac41e
--- /dev/null
+++ b/lib/byte-to-hex-table/A9
@@ -0,0 +1 @@
+©
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/AA b/lib/byte-to-hex-table/AA
new file mode 100644
index 000000000000..5cd813e5c5f3
--- /dev/null
+++ b/lib/byte-to-hex-table/AA
@@ -0,0 +1 @@
+™
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/AB b/lib/byte-to-hex-table/AB
new file mode 100644
index 000000000000..f9825866e00f
--- /dev/null
+++ b/lib/byte-to-hex-table/AB
@@ -0,0 +1 @@
+´
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/AC b/lib/byte-to-hex-table/AC
new file mode 100644
index 000000000000..d77740a55759
--- /dev/null
+++ b/lib/byte-to-hex-table/AC
@@ -0,0 +1 @@
+¨
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/AD b/lib/byte-to-hex-table/AD
new file mode 100644
index 000000000000..bd0fd3594223
--- /dev/null
+++ b/lib/byte-to-hex-table/AD
@@ -0,0 +1 @@
+≠
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/AE b/lib/byte-to-hex-table/AE
new file mode 100644
index 000000000000..9d3cd6889873
--- /dev/null
+++ b/lib/byte-to-hex-table/AE
@@ -0,0 +1 @@
+Æ
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/AF b/lib/byte-to-hex-table/AF
new file mode 100644
index 000000000000..bd97d75340e4
--- /dev/null
+++ b/lib/byte-to-hex-table/AF
@@ -0,0 +1 @@
+Ø
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/B0 b/lib/byte-to-hex-table/B0
new file mode 100644
index 000000000000..8b0e2fb7fa3d
--- /dev/null
+++ b/lib/byte-to-hex-table/B0
@@ -0,0 +1 @@
+∞
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/B1 b/lib/byte-to-hex-table/B1
new file mode 100644
index 000000000000..8c53a7f5f36f
--- /dev/null
+++ b/lib/byte-to-hex-table/B1
@@ -0,0 +1 @@
+±
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/B2 b/lib/byte-to-hex-table/B2
new file mode 100644
index 000000000000..4489a6500354
--- /dev/null
+++ b/lib/byte-to-hex-table/B2
@@ -0,0 +1 @@
+≤
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/B3 b/lib/byte-to-hex-table/B3
new file mode 100644
index 000000000000..79b7e4bad2a1
--- /dev/null
+++ b/lib/byte-to-hex-table/B3
@@ -0,0 +1 @@
+≥
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/B4 b/lib/byte-to-hex-table/B4
new file mode 100644
index 000000000000..b66e5558e5a6
--- /dev/null
+++ b/lib/byte-to-hex-table/B4
@@ -0,0 +1 @@
+¥
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/B5 b/lib/byte-to-hex-table/B5
new file mode 100644
index 000000000000..1987bbd3f002
--- /dev/null
+++ b/lib/byte-to-hex-table/B5
@@ -0,0 +1 @@
+µ
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/B6 b/lib/byte-to-hex-table/B6
new file mode 100644
index 000000000000..5bd7dea14b4c
--- /dev/null
+++ b/lib/byte-to-hex-table/B6
@@ -0,0 +1 @@
+∂
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/B7 b/lib/byte-to-hex-table/B7
new file mode 100644
index 000000000000..ec5fd4221a9d
--- /dev/null
+++ b/lib/byte-to-hex-table/B7
@@ -0,0 +1 @@
+∑
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/B8 b/lib/byte-to-hex-table/B8
new file mode 100644
index 000000000000..13c603768561
--- /dev/null
+++ b/lib/byte-to-hex-table/B8
@@ -0,0 +1 @@
+∏
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/B9 b/lib/byte-to-hex-table/B9
new file mode 100644
index 000000000000..14ceb3ee12a1
--- /dev/null
+++ b/lib/byte-to-hex-table/B9
@@ -0,0 +1 @@
+π
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/BA b/lib/byte-to-hex-table/BA
new file mode 100644
index 000000000000..12183abc9e3e
--- /dev/null
+++ b/lib/byte-to-hex-table/BA
@@ -0,0 +1 @@
+∫
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/BB b/lib/byte-to-hex-table/BB
new file mode 100644
index 000000000000..1d8c7673ef78
--- /dev/null
+++ b/lib/byte-to-hex-table/BB
@@ -0,0 +1 @@
+ª
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/BC b/lib/byte-to-hex-table/BC
new file mode 100644
index 000000000000..9fc8861321f1
--- /dev/null
+++ b/lib/byte-to-hex-table/BC
@@ -0,0 +1 @@
+º
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/BD b/lib/byte-to-hex-table/BD
new file mode 100644
index 000000000000..9c95a6ba6af7
--- /dev/null
+++ b/lib/byte-to-hex-table/BD
@@ -0,0 +1 @@
+Ω
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/BE b/lib/byte-to-hex-table/BE
new file mode 100644
index 000000000000..eec1a4233f3f
--- /dev/null
+++ b/lib/byte-to-hex-table/BE
@@ -0,0 +1 @@
+æ
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/BF b/lib/byte-to-hex-table/BF
new file mode 100644
index 000000000000..08e5b85ed7d8
--- /dev/null
+++ b/lib/byte-to-hex-table/BF
@@ -0,0 +1 @@
+ø
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/C0 b/lib/byte-to-hex-table/C0
new file mode 100644
index 000000000000..e7754cae5ade
--- /dev/null
+++ b/lib/byte-to-hex-table/C0
@@ -0,0 +1 @@
+¿
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/C1 b/lib/byte-to-hex-table/C1
new file mode 100644
index 000000000000..825026bf2f91
--- /dev/null
+++ b/lib/byte-to-hex-table/C1
@@ -0,0 +1 @@
+¡
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/C2 b/lib/byte-to-hex-table/C2
new file mode 100644
index 000000000000..52771883833a
--- /dev/null
+++ b/lib/byte-to-hex-table/C2
@@ -0,0 +1 @@
+¬
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/C3 b/lib/byte-to-hex-table/C3
new file mode 100644
index 000000000000..6b10f9584314
--- /dev/null
+++ b/lib/byte-to-hex-table/C3
@@ -0,0 +1 @@
+√
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/C4 b/lib/byte-to-hex-table/C4
new file mode 100644
index 000000000000..ef6080906700
--- /dev/null
+++ b/lib/byte-to-hex-table/C4
@@ -0,0 +1 @@
+ƒ
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/C5 b/lib/byte-to-hex-table/C5
new file mode 100644
index 000000000000..27f1d22a655c
--- /dev/null
+++ b/lib/byte-to-hex-table/C5
@@ -0,0 +1 @@
+≈
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/C6 b/lib/byte-to-hex-table/C6
new file mode 100644
index 000000000000..566d900abb9a
--- /dev/null
+++ b/lib/byte-to-hex-table/C6
@@ -0,0 +1 @@
+∆
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/C7 b/lib/byte-to-hex-table/C7
new file mode 100644
index 000000000000..6cc8370785d2
--- /dev/null
+++ b/lib/byte-to-hex-table/C7
@@ -0,0 +1 @@
+«
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/C8 b/lib/byte-to-hex-table/C8
new file mode 100644
index 000000000000..195ee38114e6
--- /dev/null
+++ b/lib/byte-to-hex-table/C8
@@ -0,0 +1 @@
+»
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/C9 b/lib/byte-to-hex-table/C9
new file mode 100644
index 000000000000..f7cb26f07be1
--- /dev/null
+++ b/lib/byte-to-hex-table/C9
@@ -0,0 +1 @@
+…
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/CA b/lib/byte-to-hex-table/CA
new file mode 100644
index 000000000000..cd571f464ed4
--- /dev/null
+++ b/lib/byte-to-hex-table/CA
@@ -0,0 +1 @@
+ 
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/CB b/lib/byte-to-hex-table/CB
new file mode 100644
index 000000000000..9de294132dec
--- /dev/null
+++ b/lib/byte-to-hex-table/CB
@@ -0,0 +1 @@
+À
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/CC b/lib/byte-to-hex-table/CC
new file mode 100644
index 000000000000..d50394efdf1c
--- /dev/null
+++ b/lib/byte-to-hex-table/CC
@@ -0,0 +1 @@
+Ã
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/CD b/lib/byte-to-hex-table/CD
new file mode 100644
index 000000000000..301792a3a0f4
--- /dev/null
+++ b/lib/byte-to-hex-table/CD
@@ -0,0 +1 @@
+Õ
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/CE b/lib/byte-to-hex-table/CE
new file mode 100644
index 000000000000..680fc5115355
--- /dev/null
+++ b/lib/byte-to-hex-table/CE
@@ -0,0 +1 @@
+Œ
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/CF b/lib/byte-to-hex-table/CF
new file mode 100644
index 000000000000..50c8be35f778
--- /dev/null
+++ b/lib/byte-to-hex-table/CF
@@ -0,0 +1 @@
+œ
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/D0 b/lib/byte-to-hex-table/D0
new file mode 100644
index 000000000000..ea9ed43d2b24
--- /dev/null
+++ b/lib/byte-to-hex-table/D0
@@ -0,0 +1 @@
+–
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/D1 b/lib/byte-to-hex-table/D1
new file mode 100644
index 000000000000..2b8e128b91d3
--- /dev/null
+++ b/lib/byte-to-hex-table/D1
@@ -0,0 +1 @@
+—
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/D2 b/lib/byte-to-hex-table/D2
new file mode 100644
index 000000000000..080c324fec6a
--- /dev/null
+++ b/lib/byte-to-hex-table/D2
@@ -0,0 +1 @@
+“
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/D3 b/lib/byte-to-hex-table/D3
new file mode 100644
index 000000000000..e5db411da00f
--- /dev/null
+++ b/lib/byte-to-hex-table/D3
@@ -0,0 +1 @@
+”
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/D4 b/lib/byte-to-hex-table/D4
new file mode 100644
index 000000000000..4be246088981
--- /dev/null
+++ b/lib/byte-to-hex-table/D4
@@ -0,0 +1 @@
+‘
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/D5 b/lib/byte-to-hex-table/D5
new file mode 100644
index 000000000000..9beacf8e6f5c
--- /dev/null
+++ b/lib/byte-to-hex-table/D5
@@ -0,0 +1 @@
+’
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/D6 b/lib/byte-to-hex-table/D6
new file mode 100644
index 000000000000..afb09b4e6d0e
--- /dev/null
+++ b/lib/byte-to-hex-table/D6
@@ -0,0 +1 @@
+÷
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/D7 b/lib/byte-to-hex-table/D7
new file mode 100644
index 000000000000..34164076ecce
--- /dev/null
+++ b/lib/byte-to-hex-table/D7
@@ -0,0 +1 @@
+◊
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/D8 b/lib/byte-to-hex-table/D8
new file mode 100644
index 000000000000..07e2dac48ff6
--- /dev/null
+++ b/lib/byte-to-hex-table/D8
@@ -0,0 +1 @@
+ÿ
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/D9 b/lib/byte-to-hex-table/D9
new file mode 100644
index 000000000000..265ee26ceb27
--- /dev/null
+++ b/lib/byte-to-hex-table/D9
@@ -0,0 +1 @@
+Ÿ
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/DA b/lib/byte-to-hex-table/DA
new file mode 100644
index 000000000000..b9798c2427e7
--- /dev/null
+++ b/lib/byte-to-hex-table/DA
@@ -0,0 +1 @@
+⁄
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/DB b/lib/byte-to-hex-table/DB
new file mode 100644
index 000000000000..05de4782e137
--- /dev/null
+++ b/lib/byte-to-hex-table/DB
@@ -0,0 +1 @@
+€
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/DC b/lib/byte-to-hex-table/DC
new file mode 100644
index 000000000000..4238428a9eac
--- /dev/null
+++ b/lib/byte-to-hex-table/DC
@@ -0,0 +1 @@
+‹
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/DD b/lib/byte-to-hex-table/DD
new file mode 100644
index 000000000000..4e3bc519eef7
--- /dev/null
+++ b/lib/byte-to-hex-table/DD
@@ -0,0 +1 @@
+›
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/DE b/lib/byte-to-hex-table/DE
new file mode 100644
index 000000000000..b54b8e79bb8d
--- /dev/null
+++ b/lib/byte-to-hex-table/DE
@@ -0,0 +1 @@
+ﬁ
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/DF b/lib/byte-to-hex-table/DF
new file mode 100644
index 000000000000..7136b4c89bbc
--- /dev/null
+++ b/lib/byte-to-hex-table/DF
@@ -0,0 +1 @@
+ﬂ
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/E0 b/lib/byte-to-hex-table/E0
new file mode 100644
index 000000000000..eda5949cbef3
--- /dev/null
+++ b/lib/byte-to-hex-table/E0
@@ -0,0 +1 @@
+‡
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/E1 b/lib/byte-to-hex-table/E1
new file mode 100644
index 000000000000..6d7ce64fb8c0
--- /dev/null
+++ b/lib/byte-to-hex-table/E1
@@ -0,0 +1 @@
+·
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/E2 b/lib/byte-to-hex-table/E2
new file mode 100644
index 000000000000..8a908eccd273
--- /dev/null
+++ b/lib/byte-to-hex-table/E2
@@ -0,0 +1 @@
+‚
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/E3 b/lib/byte-to-hex-table/E3
new file mode 100644
index 000000000000..2105af1f86eb
--- /dev/null
+++ b/lib/byte-to-hex-table/E3
@@ -0,0 +1 @@
+„
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/E4 b/lib/byte-to-hex-table/E4
new file mode 100644
index 000000000000..1bbf238cfb85
--- /dev/null
+++ b/lib/byte-to-hex-table/E4
@@ -0,0 +1 @@
+‰
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/E5 b/lib/byte-to-hex-table/E5
new file mode 100644
index 000000000000..8b1296cad20a
--- /dev/null
+++ b/lib/byte-to-hex-table/E5
@@ -0,0 +1 @@
+Â
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/E6 b/lib/byte-to-hex-table/E6
new file mode 100644
index 000000000000..e2cd95fdbf76
--- /dev/null
+++ b/lib/byte-to-hex-table/E6
@@ -0,0 +1 @@
+Ê
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/E7 b/lib/byte-to-hex-table/E7
new file mode 100644
index 000000000000..148a7b00c194
--- /dev/null
+++ b/lib/byte-to-hex-table/E7
@@ -0,0 +1 @@
+Á
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/E8 b/lib/byte-to-hex-table/E8
new file mode 100644
index 000000000000..7c4234569027
--- /dev/null
+++ b/lib/byte-to-hex-table/E8
@@ -0,0 +1 @@
+Ë
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/E9 b/lib/byte-to-hex-table/E9
new file mode 100644
index 000000000000..92a39f398b80
--- /dev/null
+++ b/lib/byte-to-hex-table/E9
@@ -0,0 +1 @@
+È
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/EA b/lib/byte-to-hex-table/EA
new file mode 100644
index 000000000000..40a2dbb37b14
--- /dev/null
+++ b/lib/byte-to-hex-table/EA
@@ -0,0 +1 @@
+Í
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/EB b/lib/byte-to-hex-table/EB
new file mode 100644
index 000000000000..b8635bcf0d86
--- /dev/null
+++ b/lib/byte-to-hex-table/EB
@@ -0,0 +1 @@
+Î
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/EC b/lib/byte-to-hex-table/EC
new file mode 100644
index 000000000000..0901ffdd0da4
--- /dev/null
+++ b/lib/byte-to-hex-table/EC
@@ -0,0 +1 @@
+Ï
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/ED b/lib/byte-to-hex-table/ED
new file mode 100644
index 000000000000..6d0b7ebde95e
--- /dev/null
+++ b/lib/byte-to-hex-table/ED
@@ -0,0 +1 @@
+Ì
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/EE b/lib/byte-to-hex-table/EE
new file mode 100644
index 000000000000..835a58163545
--- /dev/null
+++ b/lib/byte-to-hex-table/EE
@@ -0,0 +1 @@
+Ó
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/EF b/lib/byte-to-hex-table/EF
new file mode 100644
index 000000000000..a4a063a15732
--- /dev/null
+++ b/lib/byte-to-hex-table/EF
@@ -0,0 +1 @@
+Ô
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/F0 b/lib/byte-to-hex-table/F0
new file mode 100644
index 000000000000..04f7b5be6987
--- /dev/null
+++ b/lib/byte-to-hex-table/F0
@@ -0,0 +1 @@
+
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/F1 b/lib/byte-to-hex-table/F1
new file mode 100644
index 000000000000..7de85f863158
--- /dev/null
+++ b/lib/byte-to-hex-table/F1
@@ -0,0 +1 @@
+Ò
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/F2 b/lib/byte-to-hex-table/F2
new file mode 100644
index 000000000000..ddf3b06abfe0
--- /dev/null
+++ b/lib/byte-to-hex-table/F2
@@ -0,0 +1 @@
+Ú
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/F3 b/lib/byte-to-hex-table/F3
new file mode 100644
index 000000000000..f1b38290cdf3
--- /dev/null
+++ b/lib/byte-to-hex-table/F3
@@ -0,0 +1 @@
+Û
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/F4 b/lib/byte-to-hex-table/F4
new file mode 100644
index 000000000000..3a6e607aa5ab
--- /dev/null
+++ b/lib/byte-to-hex-table/F4
@@ -0,0 +1 @@
+Ù
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/F5 b/lib/byte-to-hex-table/F5
new file mode 100644
index 000000000000..bb7d13c5e9ac
--- /dev/null
+++ b/lib/byte-to-hex-table/F5
@@ -0,0 +1 @@
+ı
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/F6 b/lib/byte-to-hex-table/F6
new file mode 100644
index 000000000000..f7a8cadeb57c
--- /dev/null
+++ b/lib/byte-to-hex-table/F6
@@ -0,0 +1 @@
+ˆ
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/F7 b/lib/byte-to-hex-table/F7
new file mode 100644
index 000000000000..009080e8e0bf
--- /dev/null
+++ b/lib/byte-to-hex-table/F7
@@ -0,0 +1 @@
+˜
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/F8 b/lib/byte-to-hex-table/F8
new file mode 100644
index 000000000000..0022a3ee843f
--- /dev/null
+++ b/lib/byte-to-hex-table/F8
@@ -0,0 +1 @@
+¯
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/F9 b/lib/byte-to-hex-table/F9
new file mode 100644
index 000000000000..395831125cab
--- /dev/null
+++ b/lib/byte-to-hex-table/F9
@@ -0,0 +1 @@
+˘
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/FA b/lib/byte-to-hex-table/FA
new file mode 100644
index 000000000000..e0074173a81d
--- /dev/null
+++ b/lib/byte-to-hex-table/FA
@@ -0,0 +1 @@
+˙
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/FB b/lib/byte-to-hex-table/FB
new file mode 100644
index 000000000000..5639b6ddcf62
--- /dev/null
+++ b/lib/byte-to-hex-table/FB
@@ -0,0 +1 @@
+˚
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/FC b/lib/byte-to-hex-table/FC
new file mode 100644
index 000000000000..0f0f3e3b1ff2
--- /dev/null
+++ b/lib/byte-to-hex-table/FC
@@ -0,0 +1 @@
+¸
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/FD b/lib/byte-to-hex-table/FD
new file mode 100644
index 000000000000..39e8d6602517
--- /dev/null
+++ b/lib/byte-to-hex-table/FD
@@ -0,0 +1 @@
+˝
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/FE b/lib/byte-to-hex-table/FE
new file mode 100644
index 000000000000..050ac90ecbd9
--- /dev/null
+++ b/lib/byte-to-hex-table/FE
@@ -0,0 +1 @@
+˛
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/FF b/lib/byte-to-hex-table/FF
new file mode 100644
index 000000000000..ce542efaa512
--- /dev/null
+++ b/lib/byte-to-hex-table/FF
@@ -0,0 +1 @@
+ˇ
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/default.nix b/lib/byte-to-hex-table/default.nix
new file mode 100644
index 000000000000..111fff3e45c7
--- /dev/null
+++ b/lib/byte-to-hex-table/default.nix
@@ -0,0 +1,18 @@
+lib:
+let
+  dir = ./.;
+  dirListing = builtins.readDir dir;
+  getFileContents = name: value: builtins.readFile "${dir}/${name}";
+  filenameToContents = builtins.mapAttrs getFileContents dirListing;
+
+  filenameToContentsAsList = lib.attrsets.attrsToList filenameToContents;
+  swapNameAndValue =
+    { name, value }:
+    {
+      name = value;
+      value = name;
+    };
+  contentsToFilenameAsList = builtins.map swapNameAndValue filenameToContentsAsList;
+  contentsToFilename = builtins.listToAttrs contentsToFilenameAsList;
+in
+contentsToFilename
diff --git a/lib/default.nix b/lib/default.nix
index 661f76bed0ef..20a5d178dff6 100644
--- a/lib/default.nix
+++ b/lib/default.nix
@@ -337,6 +337,7 @@ let
         escapeRegex
         escapeURL
         escapeXML
+        escapePythonBytes
         lowerChars
         upperChars
         toLower
diff --git a/lib/strings.nix b/lib/strings.nix
index b2808b6693f4..65aa2d800aa3 100644
--- a/lib/strings.nix
+++ b/lib/strings.nix
@@ -1485,6 +1485,73 @@ rec {
       [ "\"" "'" "<" ">" "&" ]
       [ "&quot;" "&apos;" "&lt;" "&gt;" "&amp;" ];
 
+  /**
+    Quotes a string `s` so that it can be embedded in a Python script as a [bytes
+    literal](https://docs.python.org/3/reference/lexical_analysis.html#bytes-literals).
+
+    This function allows you to turn a Nix string value into a Python bytes value rather than a
+    Python string value. This is because the Nix expression language and the Python programming
+    language use the term ‚Äústring‚Äù to refer to different things. In the Nix expression language,
+    [strings are sequences of
+    bytes](https://nix.dev/manual/nix/latest/language/types.html#type-string). In the Python
+    programming language, [strings are sequences of Unicode code
+    points](https://docs.python.org/3/reference/datamodel.html#immutable-sequences).
+
+    When using this function, you may want to convert the resulting Python bytes object into a
+    different type of Python object. For example, if you know that `s` contains a path, then it‚Äôs
+    probably a good idea to convert it into a
+    [`pathlib.Path`](https://docs.python.org/3/library/pathlib.html#pathlib.Path) object like this:
+
+    ```nix
+    pkgs.writers.writePython3 "escapePythonBytes-to-pathlib.Path-example" { } ''
+      import os
+      import pathlib
+
+      hello_out_path = pathlib.Path(os.fsdecode(${pkgs.lib.strings.escapePythonBytes "${pkgs.hello}"}))  # noqa: E501
+
+      print(f"Contents of {hello_out_path}:")
+      for subpath in hello_out_path.iterdir():
+          print(f"\t{subpath}")
+    ''
+    ```
+
+    # Type
+
+    ```
+    escapePythonBytes :: string -> string
+    ```
+
+    # Inputs
+
+    `s`
+    : The Nix string to convert.
+
+    # Returns
+
+    A Nix string value that contains an ASCII-encoded Python bytes literal.
+
+    # Examples
+    :::{.example}
+    ## `lib.strings.escapePythonBytes` usage example
+
+    ```nix
+    escapePythonBytes "Hello, world!"
+    => "b'\\x48\\x65\\x6C\\x6C\\x6F\\x2C\\x20\\x77\\x6F\\x72\\x6C\\x64\\x21'"
+    ```
+
+    :::
+  */
+  escapePythonBytes =
+    s:
+    let
+      byteToHexTable = import ./byte-to-hex-table lib;
+      byteToEscapedHex = byte: "\\x${builtins.getAttr byte byteToHexTable}";
+
+      argumentWithoutContext = unsafeDiscardStringContext s;
+      returnValueWithoutContext = "b'${stringAsChars byteToEscapedHex argumentWithoutContext}'";
+    in
+    addContextFrom s returnValueWithoutContext;
+
   # Case conversion utilities.
   lowerChars = stringToCharacters "abcdefghijklmnopqrstuvwxyz";
   upperChars = stringToCharacters "ABCDEFGHIJKLMNOPQRSTUVWXYZ";
diff --git a/lib/tests/python/all-bytes-except-null.bin b/lib/tests/python/all-bytes-except-null.bin
new file mode 100644
index 000000000000..017b909e8e8e
--- /dev/null
+++ b/lib/tests/python/all-bytes-except-null.bin
@@ -0,0 +1,2 @@
+	
+ !"#$%&'()*+,-./0123456789:;<=>?@ABCDEFGHIJKLMNOPQRSTUVWXYZ[\]^_`abcdefghijklmnopqrstuvwxyz{|}~ÄÅÇÉÑÖÜáàâäãåçéèêëíìîïñóòôöõúùûü†°¢£§•¶ß®©™´¨≠ÆØ∞±≤≥¥µ∂∑∏π∫ªºΩæø¿¡¬√ƒ≈∆«»… ÀÃÕŒœ–—“”‘’÷◊ÿŸ⁄€‹›ﬁﬂ‡·‚„‰ÂÊÁËÈÍÎÏÌÓÔÒÚÛÙıˆ˜¯˘˙˚¸˝˛ˇ
\ No newline at end of file
diff --git a/lib/tests/python/default.nix b/lib/tests/python/default.nix
new file mode 100644
index 000000000000..e0591adc4a8f
--- /dev/null
+++ b/lib/tests/python/default.nix
@@ -0,0 +1,66 @@
+/**
+  Tests that depend on a Python interpreter.
+
+  To run these tests:
+
+    [nixpkgs]$ nix-build lib/tests/python
+
+  If the build finishes successfully, all tests passed.
+  Alternatively, to run all `lib` tests:
+
+    [nixpkgs]$ nix-build lib/tests/release.nix
+*/
+{
+  pkgs ? import ../../.. { },
+  lib ? pkgs.lib,
+}:
+let
+  allBytesExceptNullPath = ./all-bytes-except-null.bin;
+  allBytesExceptNullData = lib.strings.readFile allBytesExceptNullPath;
+  emptyFilePath = ./empty-file.bin;
+  emptyFileData = lib.strings.readFile emptyFilePath;
+  textFilePath = ./default.nix;
+  textFileData = lib.strings.readFile textFilePath;
+
+  pythonTestScript = pkgs.writers.writePython3Bin "reproduce-test-data-using-escapePythonBytes" { } ''
+    import pathlib
+
+    pathlib.Path("all-bytes-except-null-reproduction.bin").write_bytes(
+        ${lib.strings.escapePythonBytes allBytesExceptNullData}  # noqa: E501
+    )
+    pathlib.Path("empty-file-reproduction.bin").write_bytes(
+        ${lib.strings.escapePythonBytes emptyFileData}
+    )
+    pathlib.Path("default-reproduction.nix").write_bytes(
+        ${lib.strings.escapePythonBytes textFileData}  # noqa: E501
+    )
+  '';
+in
+pkgs.runCommandWith
+  {
+    name = "test-escapePythonBytes";
+    derivationArgs = {
+      inherit allBytesExceptNullPath emptyFilePath textFilePath;
+      nativeBuildInputs = [ pythonTestScript ];
+    };
+  }
+  ''
+    function compare_original_and_reproduction {
+      if ! diff "$1" "$2"
+      then
+        printf 'Test failed. %q does not match %q.\n' "$1" "$2"
+        exit 1
+      fi
+    }
+
+    reproduce-test-data-using-escapePythonBytes
+    compare_original_and_reproduction "$allBytesExceptNullPath" all-bytes-except-null-reproduction.bin
+    compare_original_and_reproduction "$emptyFilePath" empty-file-reproduction.bin
+    compare_original_and_reproduction "$textFilePath" default-reproduction.nix
+
+    # Normally, I wouldn‚Äôt bother creating a directory (I would make "$out" a
+    # file), but I have to create a directory or else the call to symlinkJoin
+    # in ../release.nix will fail.
+    mkdir "$out"
+    echo Test finished successfully! | tee "$out/README.txt"
+  ''
diff --git a/lib/tests/python/empty-file.bin b/lib/tests/python/empty-file.bin
new file mode 100644
index 000000000000..e69de29bb2d1
diff --git a/lib/tests/release.nix b/lib/tests/release.nix
index 54d62f87b3d5..fb427b036ad6 100644
--- a/lib/tests/release.nix
+++ b/lib/tests/release.nix
@@ -40,5 +40,8 @@ pkgsBB.symlinkJoin {
       inherit pkgs;
       lib = import ../.;
     })
+    (import ./python {
+      inherit pkgs lib;
+    })
   ];
 }
